// EECE 333 Lab 5 - tile_renderer (STARTER FILE: fill in the TODOs)
//
// The display driver asks for the color of one pixel at a time.
// This module answers, combinationally, from:
//   row, col     - the pixel being drawn
//   code         - what is in that pixel's tile (from tile_rom)
//   cursor_here  - 1 if the cursor is in that pixel's tile
//
// Keep the module name and ports exactly as given.

//
// col = 0b_00000_0000
//          tcol  pxcol
// row = 0b_X_0000_0000
//            trow pxrow
`include "types.sv"

import coord::Coord;
import TileCode::TileCode;
import Color::Color;

module tile_renderer (
        input  Coord    row,
        input  Coord    col,         // pixel the display driver is sending
        input  TileCode code,        // tile code at (col[8:4], row[7:4])
        input  logic    cursor_here, // 1 when this pixel is in the cursor's tile
        output Color    color
    );

    localparam Color C_CURSOR = Color::color_from_rgb(6'd63, 6'd63, 6'd0);    // yellow
    localparam Color C_GRID   = Color::color_from_rgb(6'd0,  6'd24, 6'd0);    // dark green
    localparam Color C_WALL   = Color::color_from_rgb(6'd32, 6'd32, 6'd32);   // gray
    localparam Color C_TARGET = Color::color_from_rgb(6'd63, 6'd0,  6'd0);    // red
    localparam Color C_EMPTY  = Color::color_from_rgb(6'd0,  6'd43, 6'd0);    // green

    coord::Pixel px;
    assign px = coord::pixel(col);
    coord::Pixel py;
    assign py = coord::pixel(row);

    // first one that is true wins, so the cursor covers everything below it.

    logic cx, cy;

    always_comb begin
        cx = px > 4'd4 && px <= 4'd11;
        cy = py > 4'd4 && py <= 4'd11;

        if (cursor_here)
            color = C_CURSOR;
        else if (px == 4'b0 || py == 4'b0)
            color = C_GRID;
        else if (code == TileCode::WALL)
            color = C_WALL;
        else if (code == TileCode::TARGET && cx && cy)
            color = C_TARGET;
        else
            color = C_EMPTY;
    end
endmodule
