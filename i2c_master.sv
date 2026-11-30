`ifndef _I2C_MASTER_SV_
`define _I2C_MASTER_SV_
// =============================================================================
// i2c_master.sv
// I2C Master module, meant for working with the NAU88C22
// Does 9-bit writes as defined in https://www.lcsc.com/datasheet/C914209.pdf section 9.4
// Does not handle reads
//
// One write = START, 3 bytes, STOP:
//   byte 0: {CODEC_ADDR, 0}      device address 0x34, R/W = 0 (write)
//   byte 1: {register, data[8]}  7-bit register address + data MSB
//   byte 2: data[7:0]            remaining 8 data bits
// Each byte is followed by an ACK clock. A missing ACK (NACK) ends the
// write early with a STOP.
//
// Timing: every bus "slot" (START, one data bit, ACK, STOP) lasts one bit
// period = CYCLES clocks (160 at 16 MHz / 100 kHz), split into quarters:
//
//   quarter:       1st      2nd      3rd      4th
//   SCL (bit/ACK): low  |  high  |  high  |  low
//   SDA (bit):     set at the start of the slot (SCL is low), held all slot
//
//   START: SDA falls at 1/2 while SCL is high, SCL falls at 3/4
//   STOP:  SCL rises at 1/4 while SDA is low,  SDA rises at 1/2
// =============================================================================

module i2c_master #(
	parameter int unsigned CLOCK_FREQ = 16_000_000,   // clk frequency in Hz
	parameter int unsigned BITRATE    = 100_000,      // SCL frequency in Hz
	parameter logic [6:0]  CODEC_ADDR = 7'b0011010    // NAU88C22 fixed address
) (
	input  logic       clk,
	input  logic       nRST,        // active-low asynchronous reset
	// Control interface
	input  logic [8:0] data,        // 9-bit register value
	input  logic [6:0] register,    // 7-bit register address
	input  logic       start,       // start a write (taken only while ready = 1)
	output logic       ready,       // 1 = idle, can accept a new write
	output logic       acked,       // ACK result of the most recent ACK slot
	// I2C physical interface
	output logic       scl,
	inout  wire        sda          // bidirectional: multiple drivers + 'z' need a wire
);

// Placed after the port list so the 'input logic' ports above keep their
// default net kind; everything below still errors on undeclared nets.

	// =========================================================================
	// Declarations
	// =========================================================================

	// ---- Constants ----------------------------------------------------------
	localparam int unsigned CYCLES     = CLOCK_FREQ / BITRATE;  // clocks per bit period (160)
	localparam int unsigned CYCLE_BITS = $clog2(CYCLES);        // width of cycle_counter

	// ---- Types ----------------------------------------------------------------
	// Kind of slot currently on the bus (one slot = one bit period)
	typedef enum logic [2:0] {
		IDLE,  // SCL and SDA remain high
		START, // Transition SDA low halfway through, transition SCL low three-quarters through
		HIGH,  // Send a 1: SDA high; SCL high from 1/4 to 3/4
		LOW,   // Send a 0: SDA low;  SCL high from 1/4 to 3/4
		ACK,   // Same SCL as HIGH/LOW, but release SDA and read the codec's ACK
		STOP   // Transition SCL high one-quarter through, SDA high halfway through
	} bit_type_t;

	// ---- State registers (current values) ---------------------------------------
	bit_type_t             bit_type;        // current slot
	logic [CYCLE_BITS-1:0] cycle_counter;   // position inside the slot, 0 .. CYCLES-1
	logic [3:0]            bit_counter;     // bit being sent, 7 down to 0 (F = byte done)
	logic [1:0]            byte_counter;    // byte being sent, 0..2 (3 = none)
	// (ready and acked, declared as output ports, are also state registers)

	// ---- Next-state values (from the next-state always_comb) ----------------
	bit_type_t             bit_type_next;
	logic [CYCLE_BITS-1:0] cycle_counter_next;
	logic [3:0]            bit_counter_next;
	logic [1:0]            byte_counter_next;
	logic                  ready_next;
	logic                  acked_next;

	// ---- Other signals ----------------------------------------------------------
	logic [7:0]            bytes [3];       // the three bytes of one write
	logic                  sda_out_enable;  // 1 = drive SDA, 0 = release (high-Z)
	logic                  sda_out;         // value driven when enabled

	// =========================================================================
	// SDA pad and byte assembly
	// =========================================================================
	// Note: SDA is driven high as well as low (push-pull), not open-drain.
	// It works because the master releases SDA during every ACK slot, but a
	// true open-drain pad would be: assign sda = sda_out_enable && !sda_out ? 1'b0 : 1'bz;
	assign sda = sda_out_enable ? sda_out : 1'bz;

	// Frame layout from datasheet Figure 19
	assign bytes = '{{CODEC_ADDR, 1'b0}, {register, data[8]}, data[7:0]};

	// =========================================================================
	// Process 1: state registers
	// Only flip-flops here: load the next-state values every clock.
	// =========================================================================
	always_ff @(posedge clk or negedge nRST) begin
		if (!nRST) begin
			bit_type      <= IDLE;
			cycle_counter <= CYCLE_BITS'(CYCLES - 1);  // park at end of slot
			bit_counter   <= 4'd7;
			byte_counter  <= 2'd3;
			ready         <= 1'b1;
			acked         <= 1'b0;
		end else begin
			bit_type      <= bit_type_next;
			cycle_counter <= cycle_counter_next;
			bit_counter   <= bit_counter_next;
			byte_counter  <= byte_counter_next;
			ready         <= ready_next;
			acked         <= acked_next;
		end
	end

	// =========================================================================
	// Process 2: next-state logic
	// Advances one slot every CYCLES clocks. Every '_next' value defaults to
	// "hold", so no latches are inferred.
	// =========================================================================
	always_comb begin
		// Defaults: keep the current state
		bit_type_next      = bit_type;
		cycle_counter_next = cycle_counter;
		bit_counter_next   = bit_counter;
		byte_counter_next  = byte_counter;
		ready_next         = ready;
		acked_next         = acked;

		if (cycle_counter == CYCLES - 1) begin
			// ---- End of a slot: choose the next one ----
			if (ready) begin
				// Idle: wait for a start request
				if (start) begin
					bit_counter_next   = 4'd7;
					byte_counter_next  = 2'd0;
					bit_type_next      = START;
					cycle_counter_next = '0;
					ready_next         = 1'b0;
				end
			end else begin
				case (bit_type)
					START, HIGH, LOW: begin
						cycle_counter_next = '0;
						if (bit_counter == 4'hF) begin
							// bit_counter wrapped 0 -> F after bit 0 was sent:
							// all 8 bits are out, so the next slot is ACK.
							bit_counter_next = 4'd7;
							bit_type_next    = ACK;
						end else begin
							// Send the next bit (MSB first) of the current byte.
							bit_type_next    = bytes[byte_counter][bit_counter[2:0]] ? HIGH : LOW;
							bit_counter_next = bit_counter - 1'b1;
						end
					end
					ACK: begin
						cycle_counter_next = '0;
						if (!acked || byte_counter == 2) begin
							// NACK, or the last byte was acknowledged: finish
							byte_counter_next = 2'd3;
							bit_type_next     = STOP;
						end else begin
							// ACK received: start the next byte right away by
							// sending its bit 7 now, so continue from bit 6.
							byte_counter_next = byte_counter + 1'b1;
							bit_counter_next  = 4'd6;
							bit_type_next     = bytes[byte_counter + 1][7] ? HIGH : LOW;
						end
					end
					STOP: begin
						// Write complete. cycle_counter stays at CYCLES-1,
						// so IDLE reacts to 'start' on the next clock.
						ready_next        = 1'b1;
						bit_counter_next  = 4'd7;
						byte_counter_next = 2'd3;
						bit_type_next     = IDLE;
					end
					IDLE: ;   // IDLE never reaches here (ready = 1)
					default: ;  // IDLE never reaches here (ready = 1)
				endcase
			end
		end else begin
			// ---- Inside a slot: count clocks ----
			cycle_counter_next = cycle_counter + 1'b1;
			// Read the codec's ACK (SDA pulled low = ACK).
			// Note: at CYCLES/4, SCL is still low (it rises just after),
			// and sda is not synchronized. Sampling at CYCLES/2 (middle
			// of SCL high) through a 2-flop synchronizer would be safer.
			if (bit_type == ACK && cycle_counter == CYCLES / 4) begin
				acked_next = !sda;
			end
		end
	end

	// =========================================================================
	// Process 3: Moore output logic
	// SCL and SDA depend only on the state (bit_type, cycle_counter), never
	// directly on an input.
	// =========================================================================
	always_comb begin
		case (bit_type)
			IDLE: begin
				scl            = 1'b1;
				sda_out_enable = 1'b1;
				sda_out        = 1'b1;
			end
			START: begin
				scl            = cycle_counter < 3 * CYCLES / 4;  // high, falls at 3/4
				sda_out_enable = 1'b1;
				sda_out        = cycle_counter < CYCLES / 2;      // high, falls at 1/2 (START)
			end
			HIGH: begin
				scl            = (cycle_counter > CYCLES / 4) && (cycle_counter < 3 * CYCLES / 4);
				sda_out_enable = 1'b1;
				sda_out        = 1'b1;
			end
			LOW: begin
				scl            = (cycle_counter > CYCLES / 4) && (cycle_counter < 3 * CYCLES / 4);
				sda_out_enable = 1'b1;
				sda_out        = 1'b0;
			end
			ACK: begin
				scl            = (cycle_counter > CYCLES / 4) && (cycle_counter < 3 * CYCLES / 4);
				sda_out_enable = 1'b0;                            // release SDA for the codec
				sda_out        = 1'b1;
			end
			STOP: begin
				scl            = cycle_counter > CYCLES / 4;      // low, rises at 1/4
				sda_out_enable = 1'b1;
				sda_out        = cycle_counter > CYCLES / 2;      // low, rises at 1/2 (STOP)
			end
			default: begin                                        // unused encodings: bus idle
				scl            = 1'b1;
				sda_out_enable = 1'b1;
				sda_out        = 1'b1;
			end
		endcase
	end

endmodule


`endif
