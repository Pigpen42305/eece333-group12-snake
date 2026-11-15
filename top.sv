`include "types.sv"

module TOP(
        input logic CLK_16MHz,
        input logic nRST,
        input logic [4:0] DIRSW,
        input logic [2:0] SW
    );

    Seq seq;
    assign seq.clk = CLK_16MHz;

    synchronize sync_nRST (
        .clk(seq.clk),
        .in (nRST),
        .out(seq.nrst)
    );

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





endmodule
