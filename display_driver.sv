`include "types.sv"

`ifndef _DISPLAY_DRIVER_SV_
`define _DISPLAY_DRIVER_SV_

`define _DISPLAY_DRIVER_ORIGINAL_SV_KEY_
`include "display_driver_original.sv"

package display_driver_p;
    typedef struct {
        Color::ColorT color;
        logic color_valid;
        struct packed {
            coord::Point start;
            coord::Point stop;
        } region;
        logic start_write;
    } Input;

    typedef struct {
        coord::Point point;
        logic ready;
        Display::Output display;
    } Output;
endpackage

/*
    DOCS: Display Driver

    NOTE(ports, inputs):
    - `Seq seq`
    - `Color color`
    - `logic color_valid`
    - `Region region`
    - `logic start_write`

    NOTE(ports, outputs):
    - `Position location`
    - `logic ready`
    - `Display display`
*/
module display_driver (
        input Seq seq,
        input display_driver_p::Input in,
        output display_driver_p::Output out
    );

    Color::ColorComponent r, g, b;
    assign r = in.color.rgb.red;
    assign g = in.color.rgb.green;
    assign b = in.color.rgb.blue;

    display_driver_original display_driver_original (
        .clk              (seq.clk),
        .nRST             (seq.nrst),
        .color            ('{r, g, b}),
        .color_valid      (in.color_valid),
        .start_row        (in.region.start.y),
        .start_col        (in.region.start.x),
        .end_row          (in.region.stop.y),
        .end_col          (in.region.stop.x),
        .start_write      (in.start_write),
        .row              (out.point.y),
        .col              (out.point.x),
        .ready            (out.ready),
        .DISPLAY_DB       (out.display.data_bus),
        .DISPLAY_WRX      (out.display.wrx),
        .DISPLAY_DCX      (out.display.dcx),
        .DISPLAY_CSX      (out.display.csx),
        .DISPLAY_RESX     (out.display.resx),
        .DISPLAY_BACKLIGHT(out.display.backlight)
    );

endmodule

`endif
