`include "types.sv"

`ifndef _STEP_TIMER_SV_
`define _STEP_TIMER_SV_

module step_timer (
        input Seq seq,
        input logic [1:0] speed,
        output logic step
    );
    localparam logic [21:0] DEFAULT = 22'd2_400_000;
    // Need 22 bits (2^22 = 4194304) to count to 2400000
    logic [21:0] count;

    logic [21:0] limit;

    // Count to 2400000 (24MHz / 10Hz = 2400000)
    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            count <= '0;
            step <= 1'b0;
            limit <= 22'd2_400_000;
        end
        else begin
            case (speed)
                0: limit <= DEFAULT;
                1: limit <= (DEFAULT >> 2) + (DEFAULT >> 1);
                2: limit <= DEFAULT >> 1;
                3: limit <= DEFAULT >> 2;
                default limit <= DEFAULT;
            endcase

            if (count >= (limit - 1)) begin
                count <= '0;
                step <= 1'b1;
            end
            // Count to 2400000 and then reset
            else begin
                count <= count + 1'b1;
                step <= 1'b0;
            end
        end
    end
endmodule

`endif
