`include "types.sv"
`include "validate_tile.sv"

`ifndef _TILE_RAM_SV_
`define _TILE_RAM_SV_

package tile_ram_p;
    typedef struct {
        coord::Tile rtile;
        coord::Tile render_tile;
        coord::Tile wtile;
        TileCode::TileCodeT in;
        logic write_enable;
    } Input;

    typedef struct {
        TileCode::TileCodeT out;
        TileCode::TileCodeT now;
        TileCode::TileCodeT render;
        logic fault;
    } Output;
endpackage

/*
    DOCS: The tile RAM module.

    NOTE: This is a sequential module.

    INFO(rtile): The tile to read from.

    INFO(render_tile): The tile the tile_renderer is reading.

    INFO(wtile): The tile to write to.

    INFO(in): Input data to write into `wtile`, if `wtile` is valid.

    INFO(write_enable): When asserted, a write is attempted.

    INFO(out): Output data read from `rtile`, if `rtile` is valid.

    INFO(now): Output data read from `rtile`, if `rtile` is valid.

    INFO(render): Output data read from `render_tile`, if `render_tile` is valid.

    INFO(fault):
    - Asserted when:
      - `rtile` is invalid.
      - `wtile` is invalid while `write_enable` is asserted.
    - If `rtile` is invalid, `out` is set to `TileCode::EMPTY`.
    - When `wtile` is invalid, no write occurs.

    IMPORTANT(out, now):
    - `out` is a flop
    - `now` is a combinational output
    - If `rtile == wtile`, then:
      - `out` gets the old value.
      - `now` gets the new value.
    - Prefer using `out`, as it is synchronized.
*/
module tile_ram(
        input Seq seq,
        input tile_ram_p::Input in,
        output tile_ram_p::Output out
    );
    TileCodeT [14:0] [19:0] ram;

    logic rv, wv, render_valid;

    validate_tile validate_read (.tile(in.rtile), .valid(rv));
    validate_tile validate_write (.tile(in.wtile), .valid(wv));
    validate_tile validate_render ( .tile (in.render_tile), .valid(render_valid) );

    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            ram <= '0;
            out.out <= TileCode::EMPTY;
        end
        else begin
            if (in.write_enable && wv) ram[in.wtile.y][in.wtile.x] <= in.in;
            else ram <= ram;

            if (rv) out.out <= ram[in.rtile.y][in.rtile.x];
            else out.out <= TileCode::EMPTY;

            if (render_valid) out.render <= ram[in.render_tile.y][in.render_tile.x];
            else out.render <= TileCode::EMPTY;
        end
    end

    always_comb begin
        out.fault = (in.write_enable && !wv) || !rv;
        if (in.write_enable && wv && in.rtile === in.wtile) out.now = in.in;
        else if (rv) out.now = ram[in.rtile.y][in.rtile.x];
        else out.now = TileCode::EMPTY;
    end
endmodule

`endif
