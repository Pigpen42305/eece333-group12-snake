`ifndef _SYNCHRONIZE_SV_
`define _SYNCHRONIZE_SV_

/*
    DOCS: Lab 3 `synchronize` module.

    SAFETY(NSYNC): Must be >= 2.

    INFO(NSYNC):
    - Number of sync flops.
    - Defaults to 2.
*/
module synchronize #(
        parameter NSYNC = 2 //   must be >= 2
    ) (
        input logic clk,
        input logic in,
        output logic out
    );

    logic [NSYNC-2:0] sync;

    always_ff @ (posedge clk) begin
        {out, sync} <= {sync[NSYNC - 2:0], in};
    end

endmodule

`endif
