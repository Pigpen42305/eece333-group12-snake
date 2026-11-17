`include "types.sv"

`ifndef _RING_BUFFER_SV_
`define _RING_BUFFER_SV_

`define _SPADE_RING_RING_BUFFER_V_KEY_
`include "spade-ring_buffer.sv"

`default_nettype wire

// DOCS: The `RingBufferOp` enumeration.
package RingBufferOp;
    // DOCS: An enumeration of `ring_buffer` opcodes.
    typedef enum logic [1:0] {
        // DOCS: No-op.
        HOLD = 2'b00,
        // DOCS: Push a tile onto the buffer.
        PUSH = 2'b01,
        /*
            DOCS:
                Push a tile onto the buffer, without
                popping the last tile.
        */
        EXTEND = 2'b10,
        // WARNING: Do not use!
        UNDEFINED = 2'b11
    } RingBufferOpT;
endpackage

// DOCS: Types for the `ring_buffer` module.
package ring_buffer_p;
    /*
        DOCS: A ring buffer pointer.

        SAFETY: Must be < 20.
    */
    typedef logic [4:0] Address;

    // DOCS: A length reported by `ring_buffer`.
    typedef logic [4:0] Length;

    /*
        DOCS: A packed version of `coord::Tile`.

        SAFETY:
            See `coord::TileX`, `coord::TileY`,
            and `coord::Tile`.
    */
    typedef struct packed {
        coord::TileX x;
        coord::TileY y;
    } Tile;

    // DOCS: Input structure for `ring_buffer`.
    typedef struct packed {
        // DOCS: A `ring_buffer` operation code.
        RingBufferOp::RingBufferOpT op;
        // DOCS: A tile to push onto the ring buffer.
        Tile wtile;
        // DOCS: An index to read from the ring buffer.
        Address index;
    } Input;

    // DOCS: Output structure for `ring_buffer`.
    typedef struct packed {
        /*
            DOCS: The tile that was read.

            SAFETY: Only valid when `rvalid` is asserted.
        */
        Tile rtile;
        // DOCS: When asserted, `rtile` is valid.
        logic rvalid;
        /*
            DOCS: The tile that was just removed.

            SAFETY: Only valid when `lvalid` is asserted.
        */
        Tile ltile;
        // DOCS: When asserted, `ltile` is valid.
        logic lvalid;
        // DOCS: The address of the newest tile.
        Address head;
        // DOCS: The address of the oldest tile.
        Address tail;
        // DOCS: The number of tiles in the buffer.
        Length len;
        // DOCS: When asserted, the buffer is full.
        logic full;
    } Output;
endpackage

/*
    DOCS: A sequential ring buffer for the snake.

    INFO:
    - Stores tiles in insertion order.
    - Index 0 is the newest tile.

    NOTE:
    - This is a wrapper for `spade-ring_buffer.sv`.
    - Wraps the Spade's compiler output.

    IMPORTANT:
        Source code can be found in `ring_buffer.spade`.

    INFO(inputs.op):
    - `RingBufferOp::HOLD`: Hold the current state.
    - `RingBufferOp::PUSH`: Push a tile, and advance head and
      tail.
    - `RingBufferOp::EXTEND`: Same as above, but len is
      advanced, not tail.
    - `RingBufferOp::UNDEFINED`: Same as `RingBufferOp::HOLD`.

    INFO(inputs): See `ring_buffer::Input`.

    INFO(outputs): See `ring_buffer::Output`.
*/
module ring_buffer(
        input Seq seq,
        input ring_buffer_p::Input inputs,
        output ring_buffer_p::Output outputs
    );
    \ring::ring_buffer ring(
        .seq,
        .inputs,
        .outputs
    );
endmodule

`endif
