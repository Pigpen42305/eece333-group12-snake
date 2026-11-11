`ifndef _TYPES_SV_
`define _TYPES_SV_
/*
DOCS:
    This file is a header. It defines the types that
    are shared between module files. To organize the
    types of busses organized and reduce repetition
    and please use the types here, or add new ones.
    The invariants of these types should be honored.
*/

/*
DOCS: The joystick's pins.

SAFETY:
- These signals are active `HIGH`.
- Excluding `center`, all values are expected to be pulses

IMPORTANT:
- `TOP` expects active `LOW`.
- Invert and debounce before passing to submodules.
*/
typedef struct packed {
    logic unsigned right;
    logic unsigned up;
    logic unsigned left;
    logic unsigned down;
    logic unsigned center;
} Joystick;

/*
DOCS: The clock and reset for sequential modules.

SAFETY:
- `Seq` is only intended for the `CLK_16MHz` and `nRST`
  signals. Define a type alias if another `clk` or `nrst`
  is used.
- `nrst` must be active `LOW`!
*/
typedef struct packed {
    // INFO: Clock signal.
    logic unsigned clk;
    // INFO: Active low reset signal.
    logic unsigned nrst;
} Seq;

/*
DOCS: The volume controls.

SAFETY: These signals are active `HIGH`.

IMPORTANT:
- `TOP` expects active `LOW`.
- Invert and debounce before passing to submodules.
*/
typedef struct packed {
    /*
    INFO: Volume selection.

    NOTE: `vol[0]` is the MSB.
    */
    logic unsigned [1:0] vol;
    // INFO: Mute enabled.
    logic unsigned mute;
} Volume;

package Color;
    typedef logic [5:0] ColorComponent;
    typedef logic [17:0] ColorBits;
    typedef union packed {
        ColorBits raw;
        struct packed {
            ColorComponent red;
            ColorComponent green;
            ColorComponent blue;
        } rgb;
    } Color;

    function Color color_from_raw(ColorBits raw);
        color_from_raw.raw = raw;
    endfunction

    function Color color_from_rgb(ColorComponent r, g, b);
    color_from_rgb.rgb = '{ red: r, green: g, blue: b };
endfunction
endpackage

package coord;
    typedef logic [8:4] TileX;
    typedef logic [7:4] TileY;
    typedef logic [3:0] Pixel;

    typedef struct packed {
        TileX tile;
        Pixel pixel;
    } CoordX;

    typedef struct packed {
        TileY tile;
        Pixel pixel;
    } CoordY;

    typedef union packed {
        logic [8:0] raw;
        CoordX x;
        struct packed {
            logic \::padding:: ;
            CoordY coord;
        } y;
    } Coord;

    function Coord new_y(TileY tile, Pixel pixel);
        new_y.y = '{ 1'bx, '{ tile, pixel } };
    endfunction

    function Coord new_x(TileX tile, Pixel pixel);
        new_x.x = '{ tile, pixel };
    endfunction

    function Coord new_y_raw(logic [7:0] raw);
        new_y_raw.raw = { 1'bx, raw };
    endfunction

    function Coord new_x_raw(logic [8:0] raw);
        new_x_raw.raw = raw;
    endfunction

    function CoordX coord_x(Coord value);
        coord_x = value.x;
    endfunction

    function CoordY coord_y(Coord value);
        coord_y = value.y.coord;
    endfunction

    function TileX tile_x(Coord value);
        tile_x = value.x.tile;
    endfunction

    function TileY tile_y(Coord value);
        tile_y = value.y.coord.tile;
    endfunction

    function Pixel pixel(Coord value);
        pixel = value.x.pixel;
    endfunction

    typedef struct {
        // INFO: Tile x, 0-19 (col[8:4])
        coord::TileX x;
        // INFO: Tile y, 0-14 (row[7:4])
        coord::TileY y;
    } Tile;
endpackage

package TileCode;
    typedef enum logic [1:0] {
        \TileCode::EMPTY = 2'b00,
        \TileCode::WALL = 2'b10,
        \TileCode::TARGET = 2'b11,
        \TileCode::UNDEFINED = 2'b01
    } TileCode;
    static TileCode EMPTY = \TileCode::EMPTY ;
    static TileCode WALL = \TileCode::WALL ;
    static TileCode TARGET = \TileCode::TARGET ;
    static TileCode UNDEFINED = \TileCode::UNDEFINED ;
endpackage

// col = 0b_00000_0000
//          tcol  pxcol
package display_driver_types;
    // TODO: Add DOCS
    typedef logic unsigned [8:0] Coord;

    // TODO: Add DOCS
    typedef struct {
        Coord row;
        Coord col;
    } Position;

    // TODO: Add DOCS
    typedef struct {
        Position start;
        Position end_;
    } Region;

    // TODO: Add DOCS
    typedef struct {
        logic [7:0] data_bus;
        logic wrx;
        logic dcx;
        logic csx;
        logic resx;
        logic backlight;
    } DisplayInterface;
endpackage

`endif
