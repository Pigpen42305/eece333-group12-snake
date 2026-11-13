`include "types.sv"

import TileCode::TileCode;

package tile_ram;
    typedef struct {
        coord::Tile rtile;
        coord::Tile wtile;
        TileCode in;
    } Input;

    typedef struct {
        TileCode out;
        TileCode now;
        logic fault;
    } Output;
endpackage

/*
    DOCS: The tile RAM module.

    NOTE: This is a sequential module.

    INFO(rtile): The tile to read from.

    INFO(wtile): The tile to write to.

    INFO(in): Input data to write into `wtile`, if `wtile` is valid.

    INFO(out): Output data read from `rtile`, if `rtile` is valid.

    INFO(now): Output data read from `rtile`, if `rtile` is valid.

    INFO(fault):
    - Asserted when:
      - `rtile` is invalid.
      - `wtile` is invalid while `in` is not `TileCode::UNDEFINED`.
    - If `rtile` is invalid, `out` is set to `TileCode::UNDEFINED`.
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
        input tile_ram::Input in,
        output tile_ram::Output out
    );
    TileCode [19:0] [14:0] ram;

    logic rv, wv, we;

    validate_tile validate_read (.tile(in.rtile), .valid(rv));
    validate_tile validate_write (.tile(in.wtile), .valid(wv));

    assign we = in.in !== TileCode::UNDEFINED;

    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            ram <= '0;
            out.out <= TileCode::UNDEFINED;
        end
        else begin
            if (we && wv) ram[in.wtile.y][in.wtile.x] <= in.in;
            else ram <= ram;

            if (rv) out.out <= ram[in.rtile.y][in.rtile.x];
            else out.out <= TileCode::UNDEFINED;
        end
    end

    always_comb begin
        out.fault = (we && !wv) || !rv;
        if (we && wv && in.rtile === in.wtile) out.now = in.in;
        else if (rv) out.now = ram[in.rtile.y][in.rtile.x];
        else out.now = TileCode::UNDEFINED;
    end
endmodule
