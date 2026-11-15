`include "types.sv"

module TOP(
        input logic CLK_16MHz,
        input logic nRST,

        input logic [2:0] SW,
        input logic [4:0] DIRSW,

        output logic [7:0] SEGMENT,
        output logic [7:0] DIGIT,

        output logic [7:0] DISPLAY_DB,
        output logic DISPLAY_WRX,
        output logic DISPLAY_DCX,
        output logic DISPLAY_CSX,
        input logic DISPLAY_TE,
        output logic DISPLAY_RESX,
        output logic DISPLAY_BACKLIGHT,

        input logic CODEC_FS,
        output logic CODEC_DACIN,
        // inout wire logic CODEC_ADCOUT, /* Not sure about this one */
        input logic CODEC_BCLK,

        output logic I2C_SCL,
        inout wire logic I2C_SDA
    );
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
    assign joystick_noisy = ~DIRSW;
    debounce #( .BIT_WIDTH(5) ) debounce_joystick (
        .seq  (seq),
        .noisy(joystick_noisy),
        .clean(joystick)
    );

    Volume volume_noisy, volume;
    assign volume_noisy = ~SW;
    debounce #( .BIT_WIDTH(3) ) debounce_volume (
        .seq  (seq),
        .noisy(volume_noisy),
        .clean(volume)
    );

    Display::Input display_input;
    debounce #( .BIT_WIDTH(1) ) debounce_display_input (
        .seq  (seq),
        .noisy(DISPLAY_TE),
        .clean(display_input.tearing_effect)
    );

    Audio::Input audio_input;
    debounce #( .BIT_WIDTH(2) ) debounce_audio_input (
        .seq  (seq),
        .noisy({CODEC_FS, CODEC_BCLK}),
        .clean(audio_input.codec)
    );

    // inout
    wire Audio::Inout audio_io;
    assign I2C_SDA = audio_io.i2c.sda;
    assign audio_io.i2c.sda = I2C_SDA;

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
<<<<<<< HEAD

    // implementation:
=======
>>>>>>> 422f51a204e87516f2331fffe05e79c0fe9fd9f5

endmodule
