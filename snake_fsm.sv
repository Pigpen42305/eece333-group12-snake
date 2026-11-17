`include "types.sv"
`include "tile_ram.sv" /* Forces Lattice to compile `tile_ram.sv` first */

`ifndef _SNAKE_FSM_SV_
`define _SNAKE_FSM_SV_

// Must have started defining _SNAKE_FSM_WRAPPER_SV_!
`_SNAKE_FSM_WRAPPER_SV_
// Key macro must be defined!
`_SNAKE_FSM_SV_KEY_
`undef _SNAKE_FSM_SV_KEY_

// lets us write TileCode as a type instead of TileCode::TileCode
// import TileCode::TileCode; /* Now included in `types.sv` */

module snake_fsm_v3 (
        input Seq seq,
        input Joystick joystick,
        input logic step,
        input tile_ram_p::Output map_out,
        input ring_buffer_p::Output ring_out,

        output logic ring_clear, in_ready, in_play, in_win, in_lose,
        output coord::Tile head,
        output tile_ram_p::Input map_in,
        output ring_buffer_p::Input ring_in
    );
    // every state the game can be in
    typedef enum logic [3:0] {
        READY = 4'd0,
        PLAY = 4'd1,
        WIN = 4'd2,
        LOSE = 4'd3,

        CLEAR_MAP = 4'd4,
        DRAW_START_SNAKE = 4'd5,

        LOOK_AHEAD = 4'd6,
        CHECK_MOVE = 4'd7,
        ERASE_TAIL = 4'd8,
        OLD_HEAD_TO_BODY = 4'd9,
        DRAW_NEW_HEAD = 4'd10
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

    coord::Tile new_head;
    coord::Tile old_tail;

    coord::Tile clear_pos;
    logic [1:0] segment;
    logic center_was_down;

    // high for one clock cycle when center is first pressed, not the whole time it's held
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
        case (wanted) /* WARNING: 'case' missing 'default' label */
            RIGHT: step_tile.x = head.x + 5'd1;
            LEFT: step_tile.x = head.x - 5'd1;
            UP: step_tile.y = head.y - 4'd1;
            DOWN: step_tile.y = head.y + 4'd1;
        endcase
    end

    // checks that the tile is inside the 20 x 15 grid
    logic new_head_on_grid;
    validate_tile check_grid (.tile(new_head), .valid(new_head_on_grid));

    // what the snake runs into this step.
    // moving onto the tail's tile is fine because the tail moves away on the same step
    logic hits_wall, hits_body;
    assign hits_wall = !new_head_on_grid;
    assign hits_body = (tile_ahead == TileCode::WALL) && !((new_head.x == old_tail.x) && (new_head.y == old_tail.y));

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
                if (segment == 2'd2) next_state = READY;

            READY:
                if (center_pressed) next_state = PLAY;

            PLAY:
                if (step) next_state = LOOK_AHEAD;

            LOOK_AHEAD: next_state = CHECK_MOVE;

            CHECK_MOVE:
                if (hits_wall || hits_body) next_state = LOSE;
                else next_state = ERASE_TAIL;

            ERASE_TAIL: next_state = OLD_HEAD_TO_BODY;
            OLD_HEAD_TO_BODY: next_state = DRAW_NEW_HEAD;
            DRAW_NEW_HEAD: next_state = PLAY;

            WIN, LOSE:
                if (center_pressed) next_state = CLEAR_MAP;

            default: next_state = CLEAR_MAP;
        endcase
    end

    // state register: move to next_state every clock edge, start over on reset
    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            state <= CLEAR_MAP;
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
            new_head <= '{ x: 5'd10, y: 4'd7 };
            old_tail <= '{ x: 5'd8, y: 4'd7 };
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

            case (state) /* WARNING: enumeration values 'READY', 'WIN', 'LOSE' (and 4 others) not explicitly handled in case statement */
                CLEAR_MAP: begin
                    if (clear_pos.x == 5'd19) begin
                        clear_pos.x <= 5'd0;
                        clear_pos.y <= map_cleared ? 4'd0 : clear_pos.y + 4'd1;
                    end
                    else clear_pos.x <= clear_pos.x + 5'd1;

                    heading <= RIGHT;
                    wanted <= RIGHT;
                    segment <= 2'd0;
                end

                DRAW_START_SNAKE: begin
                    segment <= segment + 2'd1;
                    head <= '{ x: 5'd10, y: 4'd7 };
                end

                PLAY:
                    if (step) begin
                        heading <= wanted;
                        new_head <= step_tile;
                        old_tail <= tail;
                    end

                DRAW_NEW_HEAD:
                    head <= new_head;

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

        case (state) /* WARNING: enumeration values 'READY', 'PLAY', 'WIN' (and 1 other) not explicitly handled in case statement */
            CLEAR_MAP: begin
                ring_clear = 1'b1;
                map_in.wtile = clear_pos;
                map_in.in = TileCode::EMPTY;
                map_in.write_enable = 1'b1;
            end

            DRAW_START_SNAKE: begin
                map_in.wtile = '{ x: 5'd8 + segment, y: 4'd7 }; /* FIXME: arithmetic between operands of different types ('bit[4:0]' and 'logic[1:0]') */
                map_in.in = (segment == 2'd2) ? TileCode::HEAD : TileCode::WALL;
                map_in.write_enable = 1'b1;
                ring_in.op = RingBufferOp::EXTEND;
                ring_in.wtile = '{ x: 5'd8 + segment, y: 4'd7 }; /* FIXME: arithmetic between operands of different types ('bit[4:0]' and 'logic[1:0]') */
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
                ring_in.op = RingBufferOp::PUSH;
            end

            default: ;
        endcase
    end

    // tells the rest of the system which main state we're in
    assign in_ready = (state == READY);
    assign in_play = (state == PLAY);
    assign in_win = (state == WIN);
    assign in_lose = (state == LOSE);
endmodule

`endif
