`include "types.sv"

/*
    DOCS: Check the validity of a `coord::TileX`.

    NOTE: This module is combinational.
*/
module validate_tile_x(input coord::TileX x, output logic valid);
    always_comb
        if (x > 19) valid = 0;
        else valid = 1;
endmodule
