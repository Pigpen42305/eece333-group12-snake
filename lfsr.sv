`include "types.sv"

`ifndef _LFSR_SV_
`define _LFSR_SV_

// 16-bit LFSR that makes a new pseudorandom number every clock tick.
// Taps at bits 16, 14, 13 and 11 (counting from 1), so it goes through all
// 65,535 nonzero values before it repeats.
// The bottom 9 bits go to the FSM to pick an apple spot: [8:4] is x and [3:0] is y.
module lfsr (
        input Seq seq,
        output logic [8:0] rand_bits
    );
    logic [15:0] value;

    // XOR of the tap bits, shifted in at the bottom
    logic feedback;
    assign feedback = value[15] ^ value[13] ^ value[12] ^ value[10];
    // This sequence taken from the LSFR wiki page: https://en.wikipedia.org/wiki/Linear-feedback_shift_register

    // shift every clock tick. reset must load a nonzero value,
    // because an all-zero LFSR would stay zero forever
    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            value <= 16'd1;
        end
        else begin
            value <= {value[14:0], feedback};
        end
    end

    assign rand_bits = value[8:0];
endmodule

`endif
