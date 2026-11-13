`include "types.sv"

/*
    DOCS: Check the validity of a `coord::TileY`.

    NOTE: This module is combinational.
*/
module validate_tile_y(input coord::TileY y, output logic valid);
    always_comb
        if (y > 14) valid = 0;
        else valid = 1;
endmodule
