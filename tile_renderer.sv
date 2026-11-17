`include "types.sv"


`ifndef _TILE_RENDERER_SV_
`define _TILE_RENDERER_SV_

package tile_renderer_p;
    typedef struct {
        coord::Point point; // pixel the display driver is sending
        TileCode::TileCodeT code; // tile code at (col[8:4], row[7:4])
        logic cursor_here; // 1 when this pixel is in the cursor's tile
    } Input;

    typedef struct {
        Color::ColorT color;
    } Output;
endpackage

module tile_renderer (
        input tile_renderer_p::Input in,
        output tile_renderer_p::Output out
    );

    localparam ColorT C_HEAD   = Color::color_from_rgb(6'd63, 6'd63, 6'd0);    // yellow
    localparam ColorT C_GRID   = Color::color_from_rgb(6'd0,  6'd24, 6'd0);    // dark green
    localparam ColorT C_WALL   = Color::color_from_rgb(6'd32, 6'd32, 6'd32);   // gray
    localparam ColorT C_TARGET = Color::color_from_rgb(6'd63, 6'd0,  6'd0);    // red
    localparam ColorT C_EMPTY  = Color::color_from_rgb(6'd0,  6'd43, 6'd0);    // green

    coord::Pixel px;
    assign px = coord::pixel(in.point.x);
    coord::Pixel py;
    assign py = coord::pixel(in.point.y);

    // first one that is true wins, so the cursor covers everything below it.

    logic cx, cy;

    always_comb begin
        cx = px > 4'd4 && px <= 4'd11;
        cy = py > 4'd4 && py <= 4'd11;

        if (in.cursor_here)
            out.color = C_HEAD;
        else if (px == 4'b0 || py == 4'b0)
            out.color = C_GRID;
        else if (in.code == TileCode::WALL)
            out.color = C_WALL;
        else if (in.code == TileCode::TARGET && cx && cy)
            out.color = C_TARGET;
        else
            out.color = C_EMPTY;
    end

endmodule

`endif
