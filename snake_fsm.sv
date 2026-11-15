`include "types.sv"

module snake_fsm_v1 (
        input Seq seq,
        input Joystick joystick,
        input logic collision, reached_win,

        output logic in_ready, in_play, in_win, in_lose
    );
    // every state the game can be in
    typedef enum logic [1:0] {
        READY = 2'd0,
        PLAY = 2'd1,
        WIN = 2'd2,
        LOSE = 2'd3
    } state_t;

    state_t state, next_state;

    // high for one clock cycle when center is first pressed, not the whole time it's held
    logic center_was_down;
    logic center_pressed;
    assign center_pressed = joystick.center && !center_was_down;

    // next state logic: where we go from each state
    always_comb begin
        next_state = state;

        case (state)
            READY:
                if (center_pressed) next_state = PLAY;

            PLAY:
                if (collision) next_state = LOSE;
                else if (reached_win) next_state = WIN;

            WIN, LOSE:
                if (center_pressed) next_state = READY;

            default: next_state = READY;
        endcase
    end

    // state register: move to next_state every clock edge, start over on reset
    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            state <= READY;
            center_was_down <= 1'b0;
        end
        else begin
            state <= next_state;
            center_was_down <= joystick.center;
        end
    end

    // tells the rest of the system which main state we're in
    assign in_ready = (state == READY);
    assign in_play = (state == PLAY);
    assign in_win = (state == WIN);
    assign in_lose = (state == LOSE);
endmodule
