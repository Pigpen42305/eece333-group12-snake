`include "types.sv"

/*
    DOCS: Check the validity of a `coord::Tile`.

    NOTE: This module is combinational.
*/
module validate_tile(input coord::Tile tile, output logic valid);
    logic vx, vy;
    validate_tile_x mx (
        .x(tile.x),
        .valid(vx)
    );
    validate_tile_y my (
        .y(tile.y),
        .valid(vy)
    );
    assign valid = vx && vy;
endmodule
