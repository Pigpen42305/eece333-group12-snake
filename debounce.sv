`include "types.sv"

`ifndef _DEBOUNCE_SV_
`define _DEBOUNCE_SV_

/*
    DOCS:
    - Switch Debounce Module
    - Use your system clock for the clock input to produce a
      synchronous, debounced output

    INFO(parameters):
    - `logic [31:0] DELAY = 160_000 // .01 sec with a 16Mhz clock`
    - `logic [31:0] BIT_WIDTH = 2`

    INFO(ports):
    - Inputs:
      - `Seq seq`
      - `logic [BIT_WIDTH - 1:0] noisy`
    - Outputs:
      - `logic [BIT_WIDTH - 1:0] clean`
*/
module debounce #(
        parameter logic [31:0] DELAY = 160_000, // .01 sec with a 16Mhz clock
        parameter logic [31:0] BIT_WIDTH = 2
    )(
        input Seq seq,
        input logic [BIT_WIDTH - 1:0] noisy,
        output logic [BIT_WIDTH - 1:0] clean
    );

    logic [$clog2(DELAY + 1) - 1:0] count;
    logic [BIT_WIDTH-1:0] new_sig;

    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            count <= 0;
            new_sig <= noisy;
            clean <= noisy;
        end
        else if (noisy != new_sig) begin
            new_sig <= noisy;
            count <= 0;
        end
        else if (count == DELAY) begin
            clean <= new_sig;
        end
        else begin
            count <= count + 1;
        end
    end

endmodule

`endif
