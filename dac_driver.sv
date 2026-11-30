`ifndef _DAC_DRIVER_SV_
`define _DAC_DRIVER_SV_
// =============================================================================
// dac_driver.sv
// Driver for the NAU88C22 audio codec.
//
// Two jobs:
//   1. Audio interface: shift 24-bit left/right samples out on DACIN in I2S
//      format, timed by the codec's FS (LRCLK) and BCLK. The codec is the
//      clock master (R6 CLKIOEN = 1), so FS and BCLK are inputs here.
//   2. Codec setup: after reset, walk a fixed table of 16 register writes and
//      send each one through the I2C master (2-wire write, datasheet 9.4).
//
// Clock plan programmed below (16 MHz board clock):
//   16 MHz --PLL x6.144--> 98.304 MHz --fixed /4--> 24.576 MHz
//          --MCLKSEL /2--> IMCLK 12.288 MHz = 256 x 48 kHz
//   BCLK = IMCLK / 4 = 3.072 MHz = 64 x FS (32 BCLKs per channel)
// =============================================================================

module dac_driver #(
    parameter int unsigned CLK_HZ = 16_000_000   // frequency of CLK_16MHz
) (
    input  logic        CLK_16MHz,
    input  logic        nRST,          // active-low asynchronous reset
    // DAC sample input (samples are taken on fs transitions)
    input logic [23:0] data_left,
    input logic [23:0] data_right,
    // Codec physical interface
    input  logic        fs,            // frame sync / LRCLK from codec (low = left)
    input  logic        bclk,          // bit clock from codec
    output logic        dacin,         // serial data to codec DAC
    // I2C interface (master)
    output logic        scl,
    inout  wire         sda            // open-drain, shared with the codec:
                                       // multiple drivers + 'z' need a wire
);

    // =========================================================================
    // Declarations
    // =========================================================================

    // ---- Constants ----------------------------------------------------------
    localparam int unsigned NUM_OPS    = 16;                    // table entries
    localparam int unsigned WAIT_250MS = CLK_HZ / 1000 * 250;   // 4,000,000 clocks
    localparam int unsigned WAIT_W     = 22;                    // delay counter width

    // ---- Types ----------------------------------------------------------------
    // One table entry: write 'value' to 'register', then wait 'wait_duration'
    // clocks before the next write.
    typedef struct packed {
        logic [6:0]        register;
        logic [8:0]        value;
        logic [WAIT_W-1:0] wait_duration;
    } operation_t;

    // ---- Codec command table ------------------------------------------------
    // Sequence of commands to get CODEC to desired state
    localparam operation_t OPERATIONS [NUM_OPS] = '{
        // --- Startup ---
        '{register: 7'd0,  value: 9'h000, wait_duration: '0},  // R0:  software reset (any value)
        '{register: 7'd49, value: 9'h006, wait_duration: '0},  // R49: 1.5x boost on speaker outputs for 5 V operation
        '{register: 7'd1,  value: 9'h10D, wait_duration: WAIT_W'(WAIT_250MS)},
                                                               // R1:  enable tie-off buffers, start charging
                                                               //      capacitors, then wait 250 ms
        // --- Power up DACs, output drivers and mixers ---
        '{register: 7'd2,  value: 9'h180, wait_duration: '0},  // R2
        '{register: 7'd3,  value: 9'h06F, wait_duration: '0},  // R3
        // --- PLL: 16 MHz x 6.144 = 98.304 MHz; fixed /4 then R6 /2 -> IMCLK 12.288 MHz ---
        '{register: 7'd36, value: 9'h006, wait_duration: '0},  // R36: PLLN = 6, PLLMCLK = 0 (no prescale)
        '{register: 7'd37, value: 9'h009, wait_duration: '0},  // R37: PLLK[23:18]  (K = 0.144 * 2^24 = 0x24DD2F)
        '{register: 7'd38, value: 9'h06E, wait_duration: '0},  // R38: PLLK[17:9]
        '{register: 7'd39, value: 9'h12F, wait_duration: '0},  // R39: PLLK[8:0]
        '{register: 7'd1,  value: 9'h12D, wait_duration: '0},  // R1:  same as before + PLL enable
        '{register: 7'd6,  value: 9'h149, wait_duration: '0},  // R6:  CLKM = PLL, MCLKSEL = /2, BCLKSEL = /4
                                                               //      (BCLK = 64 x FS), CLKIOEN = 1 (FS, BCLK outputs)
        // --- Invert right speaker output for BTL configuration ---
        '{register: 7'd43, value: 9'h010, wait_duration: '0},  // R43
        // --- Speaker volume -5 dB: gain 0x34 = 52 -> 52 - 57 = -5 dB ---
        // (bit 8 = volume-update; set on the right write so both change together)
        '{register: 7'd54, value: 9'h034, wait_duration: '0},  // R54: left speaker
        '{register: 7'd55, value: 9'h134, wait_duration: '0},  // R55: right speaker + update
        // --- Headphone volume ---
        // Original comment said -15 dB, but gain 0x25 = 37 -> 37 - 57 = -20 dB
        // (0x39 = 0 dB, 1 dB steps). Use 9'h02A / 9'h12A for -15 dB.
        '{register: 7'd52, value: 9'h025, wait_duration: '0},  // R52: left headphone, -20 dB
        '{register: 7'd53, value: 9'h125, wait_duration: '0}   // R53: right headphone, -20 dB + update
    };

    // ---- Audio interface signals (BCLK domain) ------------------------------
    logic [23:0] data_copy;       // shift register, MSB first
    logic        fs_buf;          // fs sampled on BCLK rising edge
    logic        fs_transition;   // 1 for one BCLK after fs changes

    // ---- Codec setup signals (16 MHz domain) --------------------------------
    logic [8:0]                 i2c_data;           // 9-bit register value to write
    logic [6:0]                 codec_register;     // 7-bit register address
    logic                       i2c_start;          // 1-clock pulse: start one write
    logic                       i2c_ready;          // I2C master idle, can accept a write
    logic                       i2c_acked;          // codec acknowledged (not used here)
    logic [WAIT_W-1:0]          counter;            // delay countdown
    logic [$clog2(NUM_OPS):0]   operation_counter;  // next entry, 0..NUM_OPS (5 bits)

    // =========================================================================
    // 1. Audio interface controller (runs in the BCLK domain)
    // =========================================================================
    // I2S timing: the codec changes FS on a BCLK falling edge. We see the
    // change on the next rising edge, load the new word on the following
    // falling edge, and the codec samples its MSB on the second rising edge
    // after the FS edge: the one-BCLK delay that I2S requires.
    //
    // data_left / data_right come from the 16 MHz domain. Each one is only
    // loaded at the FS edge opposite to the one where top.sv updates it, so it
    // is stable when sampled here.

    assign dacin = data_copy[23]; // always present the current MSB

    // Detect FS edges on the rising edge of BCLK
    always_ff @(posedge bclk) begin
        fs_buf        <= fs;
        fs_transition <= (fs_buf != fs);
    end

    // Load or shift on the falling edge of BCLK, so DACIN is stable half a
    // BCLK before the codec samples it on the rising edge.
    always_ff @(negedge bclk) begin
        if (fs_transition) begin
            // New channel starts. fs_buf holds the new FS level:
            // FS high = right channel, FS low = left channel.
            if (fs_buf) data_copy <= data_right;
            else        data_copy <= data_left;
        end else begin
            // Next bit. After 24 bits, zeros shift out for the remaining
            // 8 BCLKs of the 32-BCLK channel slot.
            data_copy <= data_copy << 1;
        end
    end

    // =========================================================================
    // 2. CODEC setup over I2C (runs in the 16 MHz domain)
    // =========================================================================
    i2c_master i2c (
        .clk      (CLK_16MHz),
        .nRST     (nRST),
        .data     (i2c_data),
        .register (codec_register),
        .start    (i2c_start),
        .ready    (i2c_ready),
        .acked    (i2c_acked),
        .scl      (scl),
        .sda      (sda)
    );

    // Sequencer: sends the table entries one by one. For each entry: wait
    // until the I2C master is ready, pulse i2c_start for one clock with the
    // register/value, then count down that entry's wait_duration before the
    // next one.
    always_ff @(posedge CLK_16MHz, negedge nRST) begin
        if (!nRST) begin
            counter           <= '0;
            operation_counter <= '0;
            i2c_data          <= '0;
            codec_register    <= '0;
            i2c_start         <= 1'b0;
        end else if (counter != 0) begin
            // Waiting after a write (e.g. the 250 ms capacitor charge)
            counter   <= counter - 1'b1;
            i2c_start <= 1'b0;
        end else if (i2c_ready && !i2c_start && operation_counter < NUM_OPS) begin
            // I2C master is idle and entries remain: launch the next write.
            // '!i2c_start' leaves one clock for the master to drop 'ready'.
            i2c_start         <= 1'b1;
            i2c_data          <= OPERATIONS[operation_counter].value;
            codec_register    <= OPERATIONS[operation_counter].register;
            counter           <= OPERATIONS[operation_counter].wait_duration;
            operation_counter <= operation_counter + 1'b1;
        end else begin
            // Idle (busy master, or all 16 writes done): no start pulse
            i2c_start <= 1'b0;
        end
    end

endmodule

`endif
