`include "types.sv"
`include "tile_ram.sv"
`include "ring_buffer.sv"

`ifndef _SNAKE_FSM_WRAPPER_SV_
`define _SNAKE_FSM_WRAPPER_SV_

`define _SNAKE_FSM_SV_KEY_
`include "snake_fsm.sv"

package snake_fsm_wrapper_p;
    typedef struct {
        types_p::Joystick joystick;
        logic step;
        logic [8:0] rand_bits;
        tile_ram_p::Output map_out;
        ring_buffer_p::Output ring_out;
    } Input;

    typedef struct {
        struct {
            logic ring_clear;
            logic in_ready;
            logic in_play;
            logic in_win;
            logic in_lose;
            logic win_start;
            logic lose_start;
        } state;
        logic [7:0] score;
        coord::Tile head;
        tile_ram_p::Input map_in;
        ring_buffer_p::Input ring_in;
    } Output;
endpackage

module snake_fsm_wrapper(
        input Seq seq,
        input snake_fsm_wrapper_p::Input in,
        output snake_fsm_wrapper_p::Output out
    );
    snake_fsm snake_fsm (
        .seq       (seq),
        .joystick  (in.joystick),
        .step      (in.step),
        .rand_bits (in.rand_bits),
        .map_out   (in.map_out),
        .ring_out  (in.ring_out),
        .ring_clear(out.state.ring_clear),
        .in_ready  (out.state.in_ready),
        .in_play   (out.state.in_play),
        .in_win    (out.state.in_win),
        .in_lose   (out.state.in_lose),
        .win_start (out.state.win_start),
        .lose_start(out.state.lose_start),
        .score     (out.score),
        .head      (out.head),
        .map_in    (out.map_in),
        .ring_in   (out.ring_in)
    );
endmodule

`endif
