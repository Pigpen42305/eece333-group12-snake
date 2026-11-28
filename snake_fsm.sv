`include "types.sv"

// the tile map and body buffer, whose port types this FSM uses
`include "tile_ram.sv"
`include "ring_buffer.sv"

`ifndef _SNAKE_FSM_SV_
`define _SNAKE_FSM_SV_

// Must have started defining _SNAKE_FSM_WRAPPER_SV_!
`_SNAKE_FSM_WRAPPER_SV_
// Key macro must be defined!
`_SNAKE_FSM_SV_KEY_
`undef _SNAKE_FSM_SV_KEY_

module snake_fsm (
        input Seq seq,
        input Joystick joystick,
        input logic step,
        input logic [8:0] rand_bits,
        // used to check for collsions, apples, and free locations
        input tile_ram_p::Output map_out,
        // rtile is tail position, len is length is snake, full tells us if the body cant grow anympore
        input ring_buffer_p::Output ring_out,

        // ring_clear = high for CLEAR MAP so TOP can reset body buffer for a new game
        // in_etc. are all used for screen messages and 7 seg display
        // win/lose_start one tick pulse to play appropriate voice clip
        output logic ring_clear, in_ready, in_play, in_win, in_lose, win_start, lose_start,
        // score 0-20
        output logic [7:0] score,
        // head is the current head position, TOP compares with the pixel being drawn to set cursor_here (so renderer can draw head)
        output coord::Tile head,
        // commands for tile map, like what tile to read, what tile to write, and what to write
        output tile_ram_p::Input map_in,
        // body buffer commands, like what to do this tick (push, pop, extend, hold), what tile to write, and what index to read
        output ring_buffer_p::Input ring_in
    );
    // every state the game can be in
    typedef enum logic [3:0] {
        // Base 4 states
        READY = 4'd0,
        PLAY = 4'd1,
        WIN = 4'd2,
        LOSE = 4'd3,

        // Reset & setup states
        CLEAR_MAP = 4'd4,
        DRAW_START_SNAKE = 4'd5,

        // Apple states
        PICK_APPLE = 4'd6,
        READ_APPLE_TILE = 4'd7,
        PLACE_APPLE = 4'd8,

        // Progression states
        LOOK_AHEAD = 4'd9,
        CHECK_MOVE = 4'd10,
        ERASE_TAIL = 4'd11,
        OLD_HEAD_TO_BODY = 4'd12,
        DRAW_NEW_HEAD = 4'd13
    } state_t;

    // Used for the direction that the snake is moving
    typedef enum logic [1:0] {
        RIGHT = 2'd0,
        UP = 2'd1,
        LEFT = 2'd2,
        DOWN = 2'd3
    } dir_t;

    // the current state, and the state we will move to on the next clock edge
    state_t state, next_state;

    // registers that hold their value between clock cycles
    state_t last_state;
    state_t after_apple;

    // the snake's current head position, and the position it will move to on the next clock edge
    dir_t heading;
    // the direction the player wants to go
    dir_t wanted;

    coord::Tile new_head;
    coord::Tile old_tail;
    logic growing;

    coord::Tile apple_spot;
    coord::Tile clear_pos;
    logic [1:0] segment;
    logic center_was_down;

    // high for one clock cycle when center is first pressed, not the whole time it is held
    logic center_pressed;
    assign center_pressed = joystick.center && !center_was_down;

    // what the tile map says is on the tile we asked about last clock cycle
    TileCodeT tile_ahead;
    assign tile_ahead = map_out.out;

    // where the tail is right now, read from the body buffer
    coord::Tile tail;
    assign tail = '{ x: ring_out.rtile.x, y: ring_out.rtile.y };

    // the tile one step ahead of the head, in the direction the player wants
    coord::Tile step_tile;
    always_comb begin
        step_tile = head;
        case (wanted)
            RIGHT: step_tile.x = head.x + 5'd1;
            LEFT: step_tile.x = head.x - 5'd1;
            UP: step_tile.y = head.y - 4'd1;
            DOWN: step_tile.y = head.y + 4'd1;
            default: ;
        endcase
    end

    // checks that the tile is inside the 20 x 15 grid
    logic new_head_on_grid;
    validate_tile check_grid (.tile(new_head), .valid(new_head_on_grid));

    // the random apple spot can land off the grid, and off-grid tiles read back as EMPTY
    logic apple_on_grid;
    validate_tile check_apple (.tile(apple_spot), .valid(apple_on_grid));

    // what the snake runs into this step.
    // moving onto the tile the tail is on is fine because the tail moves away on the same step
    logic hits_wall, hits_body, finds_apple;
    assign hits_wall = !new_head_on_grid;
    assign hits_body = (tile_ahead == TileCode::WALL) && !((new_head.x == old_tail.x) && (new_head.y == old_tail.y));
    assign finds_apple = (tile_ahead == TileCode::TARGET);

    // the score after one more apple, and whether that wins the game
    logic [7:0] score_plus_one;
    logic that_wins;
    assign score_plus_one = score + 1'b1;
    assign that_wins = score_plus_one >= 8'd20;

    // true once CLEAR_MAP has reached the last tile
    logic map_cleared;
    assign map_cleared = (clear_pos.x == 5'd19) && (clear_pos.y == 4'd14);

    // next state logic: where we go from each state
    always_comb begin
        next_state = state;

        case (state)
            CLEAR_MAP:
                if (map_cleared) next_state = DRAW_START_SNAKE;

            DRAW_START_SNAKE:
                if (segment == 2'd2) next_state = PICK_APPLE;

            PICK_APPLE: next_state = READ_APPLE_TILE;
            READ_APPLE_TILE: next_state = PLACE_APPLE;

            PLACE_APPLE:
                if (apple_on_grid && tile_ahead == TileCode::EMPTY) next_state = after_apple;
                else next_state = PICK_APPLE;

            READY:
                if (center_pressed) next_state = PLAY;

            PLAY:
                if (step) next_state = LOOK_AHEAD;

            LOOK_AHEAD: next_state = CHECK_MOVE;

            // a full body buffer cannot hold a longer snake, so the tail still moves (the score still counts)
            CHECK_MOVE:
                if (hits_wall || hits_body) next_state = LOSE;
                else if (finds_apple && !ring_out.full) next_state = OLD_HEAD_TO_BODY;
                else next_state = ERASE_TAIL;

            ERASE_TAIL: next_state = OLD_HEAD_TO_BODY;
            OLD_HEAD_TO_BODY: next_state = DRAW_NEW_HEAD;

            DRAW_NEW_HEAD:
                if (!growing) next_state = PLAY;
                else if (that_wins) next_state = WIN;
                else next_state = PICK_APPLE;

            WIN, LOSE:
                if (center_pressed) next_state = CLEAR_MAP;

            default: next_state = CLEAR_MAP;
        endcase
    end

    // state register: move to next_state every clock edge, start over on reset
    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            state <= CLEAR_MAP;
            last_state <= CLEAR_MAP;
        end
        else begin
            state <= next_state;
            last_state <= state;
        end
    end

    // game data: what each state changes, like the direction, head and score
    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            heading <= RIGHT;
            wanted <= RIGHT;
            head <= '{ x: 5'd10, y: 4'd7 };
            new_head <= '{ x: 5'd10, y: 4'd7 };
            old_tail <= '{ x: 5'd8, y: 4'd7 };
            growing <= 1'b0;
            score <= '0;
            after_apple <= READY;
            apple_spot <= '{ x: 5'd0, y: 4'd0 };
            clear_pos <= '{ x: 5'd0, y: 4'd0 };
            segment <= 2'd0;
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
                CLEAR_MAP: begin
                    if (clear_pos.x == 5'd19) begin
                        clear_pos.x <= 5'd0;
                        clear_pos.y <= map_cleared ? 4'd0 : clear_pos.y + 4'd1;
                    end
                    else clear_pos.x <= clear_pos.x + 5'd1;

                    score <= '0;
                    heading <= RIGHT;
                    wanted <= RIGHT;
                    growing <= 1'b0;
                    segment <= 2'd0;
                    after_apple <= READY;
                end

                DRAW_START_SNAKE: begin
                    segment <= segment + 2'd1;
                    head <= '{ x: 5'd10, y: 4'd7 };
                end

                PICK_APPLE:
                    apple_spot <= '{ x: rand_bits[8:4], y: rand_bits[3:0] };

                PLAY:
                    if (step) begin
                        heading <= wanted;
                        new_head <= step_tile;
                        old_tail <= tail;
                    end

                CHECK_MOVE:
                    growing <= finds_apple;

                DRAW_NEW_HEAD: begin
                    head <= new_head;
                    if (growing) begin
                        score <= score_plus_one;
                        after_apple <= PLAY;
                    end
                end

                default: ;
            endcase
        end
    end

    // what to read from and write to the tile map and body buffer in each state.
    // by default nothing gets written
    always_comb begin
        map_in.rtile = new_head;
        map_in.wtile = new_head;
        map_in.in = TileCode::EMPTY;
        map_in.write_enable = 1'b0;

        ring_in.op = RingBufferOp::HOLD;
        ring_in.wtile = '{ x: new_head.x, y: new_head.y };
        ring_in.index = (ring_out.len == '0) ? '0 : ring_out.len - 1'b1;

        ring_clear = 1'b0;

        // memory control for the tile map and body buffer, depending on what state we are in
        case (state)
            // 
            CLEAR_MAP: begin
                ring_clear = 1'b1;
                map_in.wtile = clear_pos;
                map_in.in = TileCode::EMPTY;
                map_in.write_enable = 1'b1;
            end

            // self explanatory, builds 3 tiles for snake oh reset on predetermined tiles
            DRAW_START_SNAKE: begin
                map_in.wtile = '{ x: 5'd8 + {3'b000, segment}, y: 4'd7 };
                map_in.in = (segment == 2'd2) ? TileCode::HEAD : TileCode::WALL;
                map_in.write_enable = 1'b1;
                // the body buffer resets already holding 3 tiles, so PUSH replaces those.
                // if it ever starts empty instead, EXTEND fills it up to 3. (protective programming)
                ring_in.op = (ring_out.len < 5'd3) ? RingBufferOp::EXTEND : RingBufferOp::PUSH;
                ring_in.wtile = '{ x: 5'd8 + {3'b000, segment}, y: 4'd7 };
            end

            READ_APPLE_TILE:
                map_in.rtile = apple_spot;

            PLACE_APPLE: begin
                map_in.rtile = apple_spot;
                if (apple_on_grid && tile_ahead == TileCode::EMPTY) begin
                    map_in.wtile = apple_spot;
                    map_in.in = TileCode::TARGET;
                    map_in.write_enable = 1'b1;
                end
            end

            LOOK_AHEAD, CHECK_MOVE:
                map_in.rtile = new_head;

            ERASE_TAIL: begin
                map_in.wtile = old_tail;
                map_in.in = TileCode::EMPTY;
                map_in.write_enable = 1'b1;
            end

            OLD_HEAD_TO_BODY: begin
                map_in.wtile = head;
                map_in.in = TileCode::WALL;
                map_in.write_enable = 1'b1;
            end

            DRAW_NEW_HEAD: begin
                map_in.wtile = new_head;
                map_in.in = TileCode::HEAD;
                map_in.write_enable = 1'b1;
                ring_in.wtile = '{ x: new_head.x, y: new_head.y };

                // if the snake is growing, we want to add a new tile to the body buffer instead of replacing the tail
                if (growing && !ring_out.full) ring_in.op = RingBufferOp::EXTEND;
                else ring_in.op = RingBufferOp::PUSH;
            end

            default: ;
        endcase
    end

    // one clock cycle pulse when we first get to WIN or LOSE, used to start the voice clip
    assign win_start = (state == WIN) && (last_state != WIN);
    assign lose_start = (state == LOSE) && (last_state != LOSE);

    // tells the rest of the system which main state we are in
    assign in_ready = (state == READY);
    assign in_play = (state == PLAY);
    assign in_win = (state == WIN);
    assign in_lose = (state == LOSE);
endmodule

`endif
