`include "types.sv"

import coord::Coord;

module tile_renderer (
        input  Coord    row,
        input  Coord    col,         // pixel the display driver is sending
        input  TileCodeT code,        // tile code at (col[8:4], row[7:4])
        input  logic    cursor_here, // 1 when this pixel is in the cursor's tile
        output ColorT    color
    );

    localparam ColorT C_HEAD = Color::color_from_rgb(6'd63, 6'd63, 6'd0);    // yellow
    localparam ColorT C_GRID   = Color::color_from_rgb(6'd0,  6'd24, 6'd0);    // dark green
    localparam ColorT C_WALL   = Color::color_from_rgb(6'd32, 6'd32, 6'd32);   // gray
    localparam ColorT C_TARGET = Color::color_from_rgb(6'd63, 6'd0,  6'd0);    // red
    localparam ColorT C_EMPTY  = Color::color_from_rgb(6'd0,  6'd43, 6'd0);    // green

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
            color = C_HEAD;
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
