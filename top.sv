`include "types.sv"
`include "tile_ram.sv"
`include "ring_buffer.sv"
`include "display_driver.sv"
`include "snake_fsm_wrapper.sv"
`include "tile_renderer.sv"
`include "synchronize.sv"
`include "debounce.sv"
`include "lfsr.sv"
`include "step_timer.sv"
`include "score_display.sv"
`include "message_rom.sv"
`include "audio_driver.sv"

module TOP(
        input logic CLK_16MHz,
        input logic nRST,

        input logic [5:0] SW,
        input logic [5:1] DIRSW,

        output logic [7:0] SEGMENT,
        output logic [7:0] DIGIT,

        output logic [7:0] DISPLAY_DB,
        output logic DISPLAY_WRX,
        output logic DISPLAY_DCX,
        output logic DISPLAY_CSX,
        output logic DISPLAY_RESX,
        output logic DISPLAY_BACKLIGHT,

        input logic CODEC_FS,
        output logic CODEC_DACIN,
        // inout wire logic CODEC_ADCOUT, /* Not sure about this one */
        input logic CODEC_BCLK,

        output logic I2C_SCL,
        inout wire logic I2C_SDA
    );

    function cursor_here(coord::Point query, coord::Tile head);
        cursor_here = (coord::tile_x(query.x) == head.x)
            && (coord::tile_y(query.y) == head.y);
    endfunction

    // clock and reset
    Seq seq;
    assign seq.clk = CLK_16MHz;
    synchronize sync_nRST (
        .clk(seq.clk),
        .in (nRST),
        .out(seq.nrst)
    );

    // input
    Joystick joystick_noisy, joystick;
    assign joystick_noisy = ~{DIRSW[1], DIRSW[2], DIRSW[3], DIRSW[4], DIRSW[5]};
    debounce #( .BIT_WIDTH(5) ) debounce_joystick (
        .seq  (seq),
        .noisy(joystick_noisy),
        .clean(joystick)
    );

    Volume volume_noisy, volume;
    assign volume_noisy = ~{SW[0], SW[1], SW[2]};
    debounce #( .BIT_WIDTH(3) ) debounce_volume (
        .seq  (seq),
        .noisy(volume_noisy),
        .clean(volume)
    );

    Audio::Input audio_input;
    assign audio_input.codec.frame_sync = CODEC_FS;
    assign audio_input.codec.bit_clk = CODEC_BCLK;

    // output
    SevenSeg score_display;
    assign SEGMENT = score_display.segments;
    assign DIGIT = score_display.select;

    Display::Output display_output;
    assign DISPLAY_DB = display_output.data_bus;
    assign DISPLAY_WRX = display_output.wrx;
    assign DISPLAY_DCX = display_output.dcx;
    assign DISPLAY_CSX = display_output.csx;
    assign DISPLAY_RESX = display_output.resx;
    assign DISPLAY_BACKLIGHT = display_output.backlight;

    Audio::Output audio_output;
    assign I2C_SCL = audio_output.i2c.scl;
    assign CODEC_DACIN = audio_output.codec.dac_in;

    // implementation:




    // NOTE: Done
    struct {
        struct {
            logic [1:0] speed;
        } in;
        struct {
            logic step;
        } out;
    } step_timer_ports;

    debounce #( .BIT_WIDTH(2) ) debounce_speed (
        .seq  (seq),
        .noisy(~{SW[3], SW[4]}),
        .clean(step_timer_ports.in.speed)
    );

    step_timer step_timer_unit (
        .seq (seq),
        .speed(step_timer_ports.in.speed),
        .step(step_timer_ports.out.step)
    );

    // NOTE: Done
    struct {
        struct {
            logic [8:0] rand_bits;
        } out;
    } lfsr_ports;

    lfsr lfsr_unit (
        .seq(seq),
        .rand_bits(lfsr_ports.out.rand_bits)
    );

    // NOTE: Done
    struct {
        tile_ram_p::Input in;
        tile_ram_p::Output out;
    } tile_ram_ports;

    tile_ram tile_ram_unit (
        .seq(seq),
        .in (tile_ram_ports.in),
        .out(tile_ram_ports.out)
    );

    // NOTE: Done
    Seq ring_seq;
    assign ring_seq.clk = seq.clk;
    struct {
        ring_buffer_p::Input in;
        ring_buffer_p::Output out;
    } ring_buffer_ports;

    ring_buffer ring_buffer_unit (
        .seq    (ring_seq),
        .inputs (ring_buffer_ports.in),
        .outputs(ring_buffer_ports.out)
    );

    // NOTE: DONE
    struct {
        snake_fsm_wrapper_p::Input in;
        snake_fsm_wrapper_p::Output out;
    } snake_fsm_ports;

    debounce #( .BIT_WIDTH(1) ) debounce_baby (
        .seq  (seq),
        .noisy(~SW[5]),
        .clean(snake_fsm_ports.in.baby_mode)
    );
    assign snake_fsm_ports.in.joystick = joystick;
    assign snake_fsm_ports.in.map_out = tile_ram_ports.out;
    assign snake_fsm_ports.in.ring_out = ring_buffer_ports.out;
    assign snake_fsm_ports.in.rand_bits = lfsr_ports.out.rand_bits;
    assign snake_fsm_ports.in.step = step_timer_ports.out.step;
    assign tile_ram_ports.in.in = snake_fsm_ports.out.map_in.in;
    assign tile_ram_ports.in.rtile = snake_fsm_ports.out.map_in.rtile;
    assign tile_ram_ports.in.write_enable = snake_fsm_ports.out.map_in.write_enable;
    assign tile_ram_ports.in.wtile = snake_fsm_ports.out.map_in.wtile;
    assign ring_buffer_ports.in = snake_fsm_ports.out.ring_in;
    assign ring_seq.nrst = seq.nrst && !(
        (
            snake_fsm_ports.out.state.in_win
            || snake_fsm_ports.out.state.in_lose
        )
        && joystick.center
    );

    snake_fsm_wrapper snake_fsm_unit (
        .seq(seq),
        .in (snake_fsm_ports.in),
        .out(snake_fsm_ports.out)
    );

    struct {
        audio_driver_p::Input in;
        audio_driver_p::Output out;
    } audio_driver_ports;
    assign audio_driver_ports.in.volume = volume;
    assign audio_driver_ports.in.audio_input = audio_input;
    assign audio_driver_ports.in.win_start = snake_fsm_ports.out.state.win_start;
    assign audio_driver_ports.in.lose_start = snake_fsm_ports.out.state.lose_start;
    assign audio_output = audio_driver_ports.out;

    audio_driver audio_driver_unit (
        .seq(seq),
        .in(audio_driver_ports.in),
        .sda(I2C_SDA),
        .out(audio_driver_ports.out)
    );

    struct {
        struct {
            coord::Tile tile;
            TileCodeT board_code;
            logic in_win;
            logic in_lose;
        } in;
        struct {
            TileCodeT code;
        } out;
    } message_rom_ports;
    assign message_rom_ports.in.board_code = tile_ram_ports.out.render;
    assign message_rom_ports.in.in_win = snake_fsm_ports.out.state.in_win;
    assign message_rom_ports.in.in_lose = snake_fsm_ports.out.state.in_lose;


    message_rom message_rom_unit (
        .tile      (message_rom_ports.in.tile),
        .board_code(message_rom_ports.in.board_code),
        .in_win    (message_rom_ports.in.in_win),
        .in_lose   (message_rom_ports.in.in_lose),
        .code      (message_rom_ports.out.code)
    );

    // NOTE: DONE
    struct {
        struct {
            logic [7:0] score;
            logic in_ready;
            logic in_win;
            logic in_lose;
        } in;
        struct {
            SegmentValueT segment;
            DigitSelectT digit;
        } out;
    } score_display_ports;
    assign score_display_ports.in.score = snake_fsm_ports.out.score;
    assign score_display_ports.in.in_ready = snake_fsm_ports.out.state.in_ready;
    assign score_display_ports.in.in_win = snake_fsm_ports.out.state.in_win;
    assign score_display_ports.in.in_lose = snake_fsm_ports.out.state.in_lose;
    assign score_display.segments.raw = score_display_ports.out.segment;
    assign score_display.select = score_display_ports.out.digit;

    score_display score_display_unit (
        .seq     (seq),
        .score   (score_display_ports.in.score),
        .in_ready(score_display_ports.in.in_ready),
        .in_win  (score_display_ports.in.in_win),
        .in_lose (score_display_ports.in.in_lose),
        .segment (score_display_ports.out.segment),
        .digit   (score_display_ports.out.digit)
    );

    // NOTE: DONE
    struct {
        tile_renderer_p::Input in;
        tile_renderer_p::Output out;
    } tile_renderer_ports;
    assign tile_renderer_ports.in.code = message_rom_ports.out.code;

    tile_renderer tile_renderer_unit (
        .in(tile_renderer_ports.in),
        .out(tile_renderer_ports.out)
    );

    // NOTE: DONE
    struct {
        display_driver_p::Input in;
        display_driver_p::Output out;
    } display_driver_ports;
    assign display_driver_ports.in.color = tile_renderer_ports.out.color;
    assign display_output = display_driver_ports.out.display;
    assign tile_renderer_ports.in.point = display_driver_ports.out.point;
    assign display_driver_ports.in.region.start = coord::Point'{
        x: coord::new_x_raw(0),
        y: coord::new_y_raw(0)
    };
    assign display_driver_ports.in.region.stop = coord::Point'{
        x: coord::new_x_raw(319),
        y: coord::new_y_raw(239)
    };
    assign display_driver_ports.in.color_valid = 1;
    assign display_driver_ports.in.start_write = display_driver_ports.out.ready;
    assign tile_ram_ports.in.render_tile = coord::point_to_tile(display_driver_ports.out.point);
    assign tile_renderer_ports.in.cursor_here = cursor_here(display_driver_ports.out.point, snake_fsm_ports.out.head);
    assign message_rom_ports.in.tile = coord::point_to_tile(display_driver_ports.out.point);

    display_driver display_driver_unit (
        .seq(seq),
        .in (display_driver_ports.in),
        .out(display_driver_ports.out)
    );

endmodule
