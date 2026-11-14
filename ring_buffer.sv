`include "types.sv"

`include "spade-ring_buffer.sv"
`default_nettype wire

package ring_buffer;
    typedef logic [4:0] Address;

    typedef struct packed {
        coord::TileX x;
        coord::TileY y;
    } Tile;

    typedef struct packed {
        logic [1:0] op;
        Tile wtile;
        Address index;
        Tile rtile;
    } Input;

    typedef struct packed {
        logic rvalid;
        Tile ltile;
        logic lvalid;
        Address head;
        Address tail;
        Address len;
        logic full;
    } Output;
endpackage

/*
    DOCS:
        Wrapper for `spade-ring_buffer.sv`.
        Wraps the Spade's compiler output.

    IMPORTANT:
        Source code can be found in `ring_buffer.spade`.

*/
module ring_buffer(
        input Seq seq,
        input ring_buffer::Input inputs,
        output ring_buffer::Output outputs
    );
    \ring::ring_buffer ring(
        .seq,
        .inputs,
        .outputs
    );
endmodule
