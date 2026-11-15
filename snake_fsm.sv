`include "types.sv"

module snake_fsm_v2 (
        input Seq seq,
        input Joystick joystick,
        input logic step, reached_win,

        output logic in_ready, in_play, in_win, in_lose,
        output coord::Tile head
    );
    // every state the game can be in
    typedef enum logic [1:0] {
        READY = 2'd0,
        PLAY = 2'd1,
        WIN = 2'd2,
        LOSE = 2'd3
    } state_t;

    // which way the snake is moving
    typedef enum logic [1:0] {
        RIGHT = 2'd0,
        UP = 2'd1,
        LEFT = 2'd2,
        DOWN = 2'd3
    } dir_t;

    state_t state, next_state;

    // registers that hold their value between clock cycles
    dir_t heading;
    dir_t wanted;

    // high for one clock cycle when center is first pressed, not the whole time it's held
    logic center_was_down;
    logic center_pressed;
    assign center_pressed = joystick.center && !center_was_down;

    // the tile one step ahead of the head, in the direction the player wants
    coord::Tile step_tile;
    always_comb begin
        step_tile = head;
        case (wanted)
            RIGHT: step_tile.x = head.x + 5'd1;
            LEFT: step_tile.x = head.x - 5'd1;
            UP: step_tile.y = head.y - 4'd1;
            DOWN: step_tile.y = head.y + 4'd1;
        endcase
    end

    // checks that the tile is inside the 20 x 15 grid
    logic step_on_grid;
    validate_tile check_grid (.tile(step_tile), .valid(step_on_grid));

    // next state logic: where we go from each state
    always_comb begin
        next_state = state;

        case (state)
            READY:
                if (center_pressed) next_state = PLAY;

            PLAY:
                if (step && !step_on_grid) next_state = LOSE;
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
        end
        else begin
            state <= next_state;
        end
    end

    // game data: what each state changes, like the direction and head
    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            heading <= RIGHT;
            wanted <= RIGHT;
            head <= '{ x: 5'd10, y: 4'd7 };
            center_was_down <= 1'b0;
        end
        else begin
            center_was_down <= joystick.center;

            // save the joystick direction, but ignore a press that would turn the snake back into itself
            if (joystick.right && heading != LEFT) wanted <= RIGHT;
            else if (joystick.up && heading != DOWN) wanted <= UP;
            else if (joystick.left && heading != RIGHT) wanted <= LEFT;
            else if (joystick.down && heading != UP) wanted <= DOWN;

            case (state)
                READY: begin
                    heading <= RIGHT;
                    wanted <= RIGHT;
                    head <= '{ x: 5'd10, y: 4'd7 };
                end

                PLAY:
                    if (step && step_on_grid) begin
                        heading <= wanted;
                        head <= step_tile;
                    end

                default: ;
            endcase
        end
    end

    // tells the rest of the system which main state we're in
    assign in_ready = (state == READY);
    assign in_play = (state == PLAY);
    assign in_win = (state == WIN);
    assign in_lose = (state == LOSE);
endmodule
