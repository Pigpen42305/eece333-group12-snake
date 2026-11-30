`ifndef _TYPES_SV_
`define _TYPES_SV_

`define _export(pack) import pack::pack``T
/*
    DOCS:
        This file is a header. It defines the types that
        are shared between module files. To organize the
        types of busses organized and reduce repetition
        and please use the types here, or add new ones.
        The invariants of these types should be honored.
*/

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
    logic clk;
    // INFO: Active low reset signal.
    logic nrst;
} Seq;

package types_p;
    /*
        DOCS: The joystick's pins.

        NOTE: These signals are level signals.

        SAFETY: These signals are active `HIGH`.

        IMPORTANT:
        - `TOP` expects active `LOW`.
        - Invert and debounce before passing to submodules.
    */
    typedef struct packed {
        logic right;
        logic up;
        logic left;
        logic down;
        logic center;
    } Joystick;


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
        logic [1:0] vol;
        // INFO: Mute enabled.
        logic mute;
    } Volume;
endpackage

import types_p::Joystick;
import types_p::Volume;

/*
    DOCS: LCD display interface.

    TODO: Add field documentation.
*/
package Display;
    typedef struct {
        logic tearing_effect;
    } Input;

    typedef struct {
        logic [7:0] data_bus;
        // DOCS: write clock
        logic wrx;
        // DOCS: data/command select
        logic dcx;
        // DOCS: chip select
        logic csx;
        // DOCS: reset, active low
        logic resx;
        logic backlight;
    } Output;
endpackage

/*
    DOCS: Audio codec interface.

    TODO: Add field documentation.
*/
package Audio;
    // NOTE(usage): `input Audio::Input`
    typedef struct packed {
        struct packed {
            logic frame_sync;
            logic bit_clk;
        } codec;
    } Input;

    // NOTE(usage): `inout wire Audio::Inout`
    typedef struct packed {
        struct packed {
            logic sda;
        } i2c;
    } Inout;

    // NOTE(usage): `output Audio::Output`
    typedef struct packed {
        struct packed {
            logic scl;
        } i2c;
        struct packed {
            logic dac_in;
        } codec;
    } Output;
endpackage

package SegmentValue;
    typedef struct packed {
        logic top;
        logic upper_right;
        logic lower_right;
        logic bottom;
        logic lower_left;
        logic upper_left;
        logic middle;
        logic point;
    } SegmentBits;
    typedef struct packed {
        logic dp;
        logic g;
        logic f;
        logic e;
        logic d;
        logic c;
        logic b;
        logic a;
    } SegmentLetters;
    typedef union packed {
        SegmentBits segments;
        SegmentLetters letters;
        logic [7:0] raw;
    } Segments;

    localparam Segments PAT_0 = Segments'(
        SegmentLetters'{
            a: 1,
            b: 1,
            c: 1,
            d: 1,
            e: 1,
            f: 1,
            g: 0,
            dp: 0
        }
    );
    localparam Segments PAT_1 = Segments'(
        SegmentLetters'{
            a: 0,
            b: 1,
            c: 1,
            d: 0,
            e: 0,
            f: 0,
            g: 0,
            dp: 0
        }
    );
    localparam Segments PAT_2 = Segments'(
        SegmentLetters'{
            a: 1,
            b: 1,
            c: 0,
            d: 1,
            e: 1,
            f: 0,
            g: 1,
            dp: 0
        }
    );
    localparam Segments PAT_3 = Segments'(
        SegmentLetters'{
            a: 1,
            b: 1,
            c: 1,
            d: 1,
            e: 0,
            f: 0,
            g: 1,
            dp: 0
        }
    );
    localparam Segments PAT_4 = Segments'(
        SegmentLetters'{
            a: 0,
            b: 1,
            c: 1,
            d: 0,
            e: 0,
            f: 1,
            g: 1,
            dp: 0
        }
    );
    localparam Segments PAT_5 = Segments'(
        SegmentLetters'{
            a: 1,
            b: 0,
            c: 1,
            d: 1,
            e: 0,
            f: 1,
            g: 1,
            dp: 0
        }
    );
    localparam Segments PAT_6 = Segments'(
        SegmentLetters'{
            a: 1,
            b: 0,
            c: 1,
            d: 1,
            e: 1,
            f: 1,
            g: 1,
            dp: 0
        }
    );
    localparam Segments PAT_7 = Segments'(
        SegmentLetters'{
            a: 1,
            b: 1,
            c: 1,
            d: 0,
            e: 0,
            f: 0,
            g: 0,
            dp: 0
        }
    );
    localparam Segments PAT_8 = Segments'(
        SegmentLetters'{
            a: 1,
            b: 1,
            c: 1,
            d: 1,
            e: 1,
            f: 1,
            g: 1,
            dp: 0
        }
    );
    localparam Segments PAT_9 = Segments'(
        SegmentLetters'{
            a: 1,
            b: 1,
            c: 1,
            d: 0,
            e: 0,
            f: 1,
            g: 1,
            dp: 0
        }
    );
    localparam Segments PAT_A = Segments'(
        SegmentLetters'{
            a: 1,
            b: 1,
            c: 1,
            d: 0,
            e: 1,
            f: 1,
            g: 1,
            dp: 0
        }
    );
    localparam Segments PAT_B = Segments'(
        SegmentLetters'{
            a: 0,
            b: 0,
            c: 1,
            d: 1,
            e: 1,
            f: 1,
            g: 1,
            dp: 0
        }
    );
    localparam Segments PAT_C_LOWER = Segments'(
        SegmentLetters'{
            a: 0,
            b: 0,
            c: 0,
            d: 1,
            e: 1,
            f: 0,
            g: 1,
            dp: 0
        }
    );
    localparam Segments PAT_C_UPPER = Segments'(
        SegmentLetters'{
            a: 1,
            b: 0,
            c: 0,
            d: 1,
            e: 1,
            f: 1,
            g: 0,
            dp: 0
        }
    );
    localparam Segments PAT_D = Segments'(
        SegmentLetters'{
            a: 0,
            b: 1,
            c: 1,
            d: 1,
            e: 1,
            f: 0,
            g: 1,
            dp: 0
        }
    );
    localparam Segments PAT_E = Segments'(
        SegmentLetters'{
            a: 1,
            b: 0,
            c: 0,
            d: 1,
            e: 1,
            f: 1,
            g: 1,
            dp: 0
        }
    );
    localparam Segments PAT_F = Segments'(
        SegmentLetters'{
            a: 1,
            b: 0,
            c: 0,
            d: 0,
            e: 1,
            f: 1,
            g: 1,
            dp: 0
        }
    );

    function logic [7:0] as_raw(Segments seg);
        as_raw = seg.raw;
    endfunction

    typedef enum logic [7:0] {
        ZERO = PAT_0.raw,
        ONE = PAT_1.raw,
        TWO = PAT_2.raw,
        THREE = PAT_3.raw,
        FOUR = PAT_4.raw,
        FIVE = PAT_5.raw,
        SIX = PAT_6.raw,
        SEVEN = PAT_7.raw,
        EIGHT = PAT_8.raw,
        NINE = PAT_9.raw,
        LETTER_A = PAT_A.raw,
        LETTER_b = PAT_B.raw,
        LETTER_C = PAT_C_UPPER.raw,
        LETTER_d = PAT_D.raw,
        LETTER_E = PAT_E.raw,
        LETTER_F = PAT_F.raw,
        LETTER_P = 8'b01110011,
        LETTER_L = 8'b00111000,
        LETTER_Y = 8'b01101110,
        LETTER_n = 8'b01010100,
        SPACE = 8'b00000000
    } SegmentValueT;
endpackage

`_export(SegmentValue);

package DigitSelect;
    typedef enum logic [7:0] {
        D0 = ~8'b0111_1111,
        D1 = ~8'b1011_1111,
        D2 = ~8'b1101_1111,
        D3 = ~8'b1110_1111,
        D4 = ~8'b1111_0111,
        D5 = ~8'b1111_1011,
        D6 = ~8'b1111_1101,
        D7 = ~8'b1111_1110,
        D_ = ~8'b1111_1111
    } DigitSelectT;

    function DigitSelectT nth(logic [2:0] n);
        case (n)
            3'd0: nth = D0;
            3'd1: nth = D1;
            3'd2: nth = D2;
            3'd3: nth = D3;
            3'd4: nth = D4;
            3'd5: nth = D5;
            3'd6: nth = D6;
            3'd7: nth = D7;
            default: nth = D_;
        endcase
    endfunction
endpackage

`_export(DigitSelect);

/*
    DOCS: The 8-digit 7-segment display interface.
*/
typedef struct packed {
    SegmentValue::Segments segments;
    DigitSelectT select;
} SevenSeg;

/*
    DOCS: A package for Color, the packed union.

    INFO: To use this package like a class with static methods: `import Color::Color;`
*/
package Color;
    // DOCS: A single color channel value for a pixel.
    typedef logic [5:0] ColorComponent;

    /*
        DOCS: A single pixel's full color value.

        NOTE: This is just the red + green + blue ColorComponents.
    */
    typedef logic [17:0] ColorBits;
    typedef logic [5:0] [0:2] DriverType;

    // DOCS: A packed union representing a pixel's full color value.
    typedef union packed {
        // DOCS: The full color as one 18-bit value.
        ColorBits raw;

        // DOCS: The full color as a packed structure of 3 6-bit values.
        struct packed {
            ColorComponent red;
            ColorComponent green;
            ColorComponent blue;
        } rgb;

        DriverType driver;
    } ColorT;

    // DOCS: A function for defining a Color with a 18-bit value.
    function ColorT color_from_raw(ColorBits raw);
        color_from_raw.raw = raw;
    endfunction

    // DOCS: A function for defining a Color with 3 6-bit values.
    function ColorT color_from_rgb(ColorComponent r, g, b);
        color_from_rgb.rgb = '{ red: r, green: g, blue: b };
    endfunction

    function DriverType color_into_driver(ColorT x);
        color_into_driver = x.driver;
    endfunction
endpackage

`_export(Color);

// DOCS: A package for types related to coordinates.
package coord;
    /*
        DOCS: A tile's column.

        SAFETY: Must be in the range `0..=19`.
    */
    typedef logic [8:4] TileX;

    /*
        DOCS: A tile's row.

        SAFETY: Must be in the range `0..=14`.
    */
    typedef logic [7:4] TileY;

    // DOCS: A pixel's row or column within a tile.
    typedef logic [3:0] Pixel;

    /*
        DOCS: A packed structure representing a pixel's
              horizontal position.

        SAFETY(tile): Must be a valid `coord::TileX`.
    */
    typedef struct packed {
        TileX tile;
        Pixel pixel;
    } CoordX;

    /*
        DOCS: A packed structure representing a pixel's
              vertical position.

        SAFETY(tile): Must be a valid `coord::TileY`.
    */
    typedef struct packed {
        TileY tile;
        Pixel pixel;
    } CoordY;

    /*
        DOCS: A packed union representing a pixel's
              horizontal/vertical position.

        SAFETY: See union fields.
    */
    typedef union packed {
        /*
            DOCS: A pixel's coordinate as the raw 9-bit value.

            IMPORTANT: Use `coord` functions to define `coord::Coord` values!

            SAFETY(raw): Varies by the view being used.

            SAFETY(x): `raw[8:4]` must be a valid `coord::TileX`.

            SAFETY(y):
            - `raw[8]` should be `1'bX`.
            - `raw[7:4]` must be a valid `coord::TileY`.
        */
        logic [8:0] raw;
        CoordX x;
        struct packed {
            logic \::padding:: ;
            CoordY coord;
        } y;
    } Coord;

    /*
        DOCS: Define a new `coord::Coord` for the row of a pixel.

        SAFETY(tile): Must be a valid `coord::TileY`.
    */
    function Coord new_y(TileY tile, Pixel pixel);
        new_y.y = '{ 1'bx, '{ tile, pixel } };
    endfunction

    /*
        DOCS: Define a new `coord::Coord` for the column of a pixel.

        SAFETY(tile): Must be a valid `coord::TileX`.
    */
    function Coord new_x(TileX tile, Pixel pixel);
        new_x.x = '{ tile, pixel };
    endfunction

    /*
        DOCS: Define a new `coord::Coord` for the row of a pixel, from a raw 8-bit value.

        SAFETY: `raw[7:4]` must be a valid `coord::TileY`.
    */
    function Coord new_y_raw(logic [7:0] raw);
        new_y_raw.raw = { 1'bx, raw };
    endfunction

    /*
        DOCS: Define a new `coord::Coord` for the column of a pixel, from a raw 9-bit value.

        SAFETY: `raw[8:4]` must be a valid `coord::TileX`.
    */
    function Coord new_x_raw(logic [8:0] raw);
        new_x_raw.raw = raw;
    endfunction

    /*
        DOCS: Use the `coord::CoordX` field of a `coord::Coord`.

        SAFETY: The input should represent the horizontal coordinate!
    */
    function CoordX coord_x(Coord value);
        coord_x = value.x;
    endfunction

    /*
        DOCS: Use the `coord::CoordY` subfield of a `coord::Coord`.

        SAFETY: The input should represent the vertical coordinate!
    */
    function CoordY coord_y(Coord value);
        coord_y = value.y.coord;
    endfunction

    /*
        DOCS: Use the `coord::TileX` subfield of a `coord::Coord`.

        SAFETY: The input should represent the horizontal coordinate!
    */
    function TileX tile_x(Coord value);
        tile_x = value.x.tile;
    endfunction

    /*
        DOCS: Use the `coord::TileY` subfield of a `coord::Coord`.

        SAFETY: The input should represent the vertical coordinate!
    */
    function TileY tile_y(Coord value);
        tile_y = value.y.coord.tile;
    endfunction

    // DOCS: Use the `coord::Pixel` subfield of a `coord::Coord`.
    function Pixel pixel(Coord value);
        pixel = value.x.pixel;
    endfunction

    /*
        DOCS: A structure representing a grid position.

        SAFETY(x): Must be a valid `coord::TileX`.

        SAFETY(y): Must be a valid `coord::TileY`.
    */
    typedef struct {
        TileX x;
        TileY y;
    } Tile;

    typedef struct packed {
        Coord x;
        Coord y;
    } Point;

    function Tile point_to_tile(Point in);
        point_to_tile.x = in.x.x.tile;
        point_to_tile.y = in.y.y.coord.tile;
    endfunction
endpackage

/*
    DOCS: A package for TileCode, the enumeration.

    Similar to Rust's syntax for enums:

    ```rust
    mod enum_module {
        pub enum TileCode {
            Empty = 0b00,
            Wall = 0b10,
            Target = 0b11,
            Undefined = 0b01,
        }
    }

    // USAGE
    fn main() {
        {
            use enum_module::TileCode;

            // Using the type and the variants by `Type::Variant`
            const EMPTY: TileCode = TileCode::Empty;
            const WALL: TileCode = TileCode::Wall;
            const TARGET: TileCode = TileCode::Target;
        }

        {
            use enum_module::TileCode;
            use TileCode::{Empty, Wall, Target};

            // Using the type, and importing the variants too
            const EMPTY: TileCode = Empty;
            const WALL: TileCode = Wall;
            const TARGET: TileCode = Target;
        }

        {
            use enum_module::TileCode;
            use TileCode::*;

            // Using the variants by name alone
            const EMPTY: TileCode = Empty;
            const WALL: TileCode = Wall;
            const TARGET: TileCode = Target;
        }
    }
    ```

    Here is the SystemVerilog version of the usage:

    ```systemverilog

    // `TileCode` in `TileCode::` is always the package.

    // This allows `TileCode` to refer to `TileCode::TileCode`, the enum.
    import TileCode::TileCode;

    module main;
        // Using the type and variants
        localparam TileCode EMPTY = TileCode::EMPTY;

        // You can also import the variants
        import TileCode::WALL;
        localparam TileCode WALL_ = WALL;

        // And you can even import it all
        import TileCode::*;
        localparam TileCode TARGET_ = TARGET;
    endmodule
    ```

    INFO: This package behaves like a Rust unit enum.
    - Use `import TileCode::TileCode;` for namespaced variants.
*/
package TileCode;
    // DOCS: The TileCode enumeration.
    typedef enum logic [1:0] {
        EMPTY = 2'b00,
        HEAD = 2'b01,
        TARGET = 2'b11,
        WALL = 2'b10
    } TileCodeT;
endpackage

`_export(TileCode);

// DOCS: The types used by the `display_driver` module.
package display_driver_types;
    // TODO: Add DOCS
    typedef logic unsigned [8:0] Coord;

    // TODO: Add DOCS
    typedef struct {
        coord::Coord row;
        coord::Coord col;
    } Position;

    // TODO: Add DOCS
    typedef struct {
         coord::Point start;
         coord::Point end_;
    } Region;
endpackage

`undef _export

`endif
