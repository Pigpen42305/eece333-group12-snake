`include "types.sv"

/*
TODO: Wrap `cur_x` and `cur_y` in a more descriptive type.

MAYBE:
```systemverilog
// types.sv
typedef struct packed {
    logic unsigned [4:0] x;
    logic unsigned [3:0] y;
} GridPosition;
```
*/

/*
DOCS: Cursor state module. Sequential.

INFO:
- Inputs:
  - `Seq seq`
  - `Joystick joystick`
- Outputs:
  - `logic [4:0] cur_x // 0-19`
  - `logic [3:0] cur_y // 0-14`

WIP:
This module only moves a cursor. It is not a complete
controller yet.
*/
module cursor (
        input Seq seq,
        input Joystick joystick,
        output logic [4:0] cur_x, // 0-19
        output logic [3:0] cur_y  // 0-14
    );

    always_ff @(posedge seq.clk or negedge seq.nrst) begin
        if (!seq.nrst) begin
            cur_x <= 5'd10;                  // start in the middle of the screen
            cur_y <= 4'd7;
        end else if (joystick.center) begin
            cur_x <= 5'd10;                  // center button: go home
            cur_y <= 4'd7;
        end else begin
            case ({joystick.up, joystick.down, joystick.left, joystick.right})
                4'b1000: begin
                    if (cur_y > 4'd0) cur_y <= cur_y - 1;
                    else cur_y <= cur_y;
                end
                4'b0100: begin
                    if (cur_y < 4'd14) cur_y <= cur_y + 1;
                    else cur_y <= cur_y;
                end
                4'b0010: begin
                    if (cur_x > 5'd0) cur_x <= cur_x - 1;
                    else cur_x <= cur_x;
                end
                4'b0001: begin
                    if (cur_x < 5'd19) cur_x <= cur_x + 1;
                    else cur_x <= cur_x;
                end
                default: begin
                    cur_x <= cur_x;
                    cur_y <= cur_y;
                end
            endcase
        end
    end
endmodule
