`include "types.sv"

`ifndef _STEP_TIMER_SV_
`define _STEP_TIMER_SV_

module step_timer (
        input Seq seq,
        output logic step
    );
    // Need 22 bits (2^22 = 4194304) to count to 2400000
    logic [21:0] count;

    // Count to 2400000 (24MHz / 10Hz = 2400000)
    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            count <= '0;
            step <= 1'b0;
        end
        else if (count == 22'd2_399_999) begin
            count <= '0;
            step <= 1'b1;
        end
        // Count to 2400000 and then reset
        else begin
            count <= count + 1'b1;
            step <= 1'b0;
        end
    end
endmodule

`endif
