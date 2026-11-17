`include "types.sv"

`ifndef _VALIDATE_TILE_SV_
`define _VALIDATE_TILE_SV_

/*
    DOCS: Check the validity of a `coord::Tile`.

    NOTE: This module is combinational.
*/
module validate_tile(input coord::Tile tile, output logic valid);
    logic vx, vy;
    assign vx = tile.x < 20;
    assign vy = tile.y < 15;
    assign valid = vx && vy;
endmodule

`endif
