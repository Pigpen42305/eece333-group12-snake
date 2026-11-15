`include "types.sv"

import coord::Tile;
import TileCode::TileCode;

// IMPORTANT: Deprecated module
module tile_rom (
        input Tile tile,
        output TileCode code
    );

    localparam Tile T0 = '{ x: 5'd15, y: 4'd3 };
    localparam Tile T1 = '{ x: 5'd13, y: 4'd10 };
    localparam Tile T2 = '{ x: 5'd4, y: 4'd12 };

    // ---------------------------------------------------------------
    // WALLS - edit the 20-bit pattern on each line (1 = wall)
    //
    // Each line is one row of tiles. The LEFTMOST bit is tx = 0 and the
    // RIGHTMOST bit is tx = 19, so the bits look like the screen.
    // Underscores split the 20 bits into groups of 4 to help you count:
    //
    //                       tx = 0000 0000 0011 1111 1111   (tens digit)
    //                            0123 4567 8901 2345 6789   (ones digit)
    //
    // Example: the letters "A B" from Figure 3 (tx 2-8, ty 2-6):
    //   ty = 2:  20'b0011_1011_0000_0000_0000
    //   ty = 3:  20'b0010_1010_1000_0000_0000
    //   ty = 4:  20'b0011_1011_0000_0000_0000
    //   ty = 5:  20'b0010_1010_1000_0000_0000
    //   ty = 6:  20'b0010_1011_0000_0000_0000
    // ---------------------------------------------------------------
    logic [19:0] row_bits;

    always_comb begin
        case (tile.y)
            4'd0:    row_bits = 20'b0000_0000_0000_0000_0000;
            4'd1:    row_bits = 20'b0000_0000_0000_0000_0000;
            4'd2:    row_bits = 20'b0011_1011_0000_0000_0000;
            4'd3:    row_bits = 20'b0010_1010_1000_0000_0000;
            4'd4:    row_bits = 20'b0011_1011_0000_0000_0000;
            4'd5:    row_bits = 20'b0010_1010_1000_0000_0000;
            4'd6:    row_bits = 20'b0010_1011_0000_0000_0000;
            4'd7:    row_bits = 20'b0000_0000_0000_0000_0000;  // keep tx = 10 a 0
            4'd8:    row_bits = 20'b0000_0000_0000_0000_0000;
            4'd9:    row_bits = 20'b0000_0000_0000_0000_0000;
            4'd10:   row_bits = 20'b0000_0000_0000_0000_0000;
            4'd11:   row_bits = 20'b0000_0000_0000_0000_0000;
            4'd12:   row_bits = 20'b0000_0000_0000_0000_0000;
            4'd13:   row_bits = 20'b0000_0000_0000_0000_0000;
            4'd14:   row_bits = 20'b0000_0000_0000_0000_0000;
            default: row_bits = 20'b1111_1111_1111_1111_1111;  // off the grid
        endcase
    end

    // ---------------------------------------------------------------
    // Lookup (do not edit)
    // ---------------------------------------------------------------
    logic on_grid;
    assign on_grid = (tile.x <= 5'd19) && (tile.y <= 4'd14);
    logic is_wall;
    assign is_wall = row_bits[5'd19 - tile.x];   // leftmost bit (19) is tx = 0
    logic is_target;
    assign is_target = (tile == T0) || (tile == T1) || (tile == T2);

    always_comb begin
        if (!on_grid)       code = TileCode::WALL;     // outside the 20 x 15 grid
        else if (is_wall)   code = TileCode::WALL;
        else if (is_target) code = TileCode::TARGET;
        else                code = TileCode::EMPTY;
    end

endmodule
