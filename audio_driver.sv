`include "types.sv"
`include "voice_player.sv"
`include "audio_ctrl.sv"
`include "i2c_master.sv"
`include "dac_driver.sv"

`ifndef _AUDIO_DRIVER_SV_
`define _AUDIO_DRIVER_SV_

package audio_driver_p;
    typedef struct {
        types_p::Volume volume;
        Audio::Input audio_input;
        logic win_start;
        logic lose_start;
    } Input;
    typedef Audio::Output Output;
endpackage

module audio_driver(
    input Seq seq,
    input audio_driver_p::Input in,
    inout wire logic sda,
    output audio_driver_p::Output out
);
    logic fs_meta, fs_sync, fs_prev;
    logic frame_tick, falling_tick;
    logic signed [15:0] sample, adjusted;
    logic signed [15:0] sample_left, sample_right;

    // Synchronize FS for frame timing only. The DAC receives raw FS/BCLK.
    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            fs_meta <= 0;
            fs_sync <= 0;
            fs_prev <= 0;
        end else begin
            fs_meta <= in.audio_input.codec.frame_sync;
            fs_sync <= fs_meta;
            fs_prev <= fs_sync;
        end
    end
    assign frame_tick = fs_sync && !fs_prev;
    assign falling_tick = !fs_sync && fs_prev;

    voice_player player (
        .seq(seq),
        .win_start(in.win_start),
        .lose_start(in.lose_start),
        .frame_tick(frame_tick),
        .sample(sample)
    );

    struct {
        audio_ctrl_p::Input in;
        audio_ctrl_p::Output out;
    } audio_ctrl_ports;

    assign audio_ctrl_ports.in.sample = sample;
    assign audio_ctrl_ports.in.volume = in.volume;
    assign adjusted = audio_ctrl_ports.out.sample;

    audio_ctrl control (
        .in(audio_ctrl_ports.in),
        .out(audio_ctrl_ports.out)
    );

    // Update each channel while the codec is transmitting the other.
    // Right copies the already-latched left sample for identical stereo.
    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            sample_left <= '0;
            sample_right <= '0;
        end else if (frame_tick) begin
            sample_left <= adjusted;
        end else if (falling_tick) begin
            sample_right <= sample_left;
        end
    end

    dac_driver dac (
        .CLK_16MHz(seq.clk),
        .nRST(seq.nrst),
        .data_left({sample_left, 8'h00}),
        .data_right({sample_right, 8'h00}),
        .fs(in.audio_input.codec.frame_sync),
        .bclk(in.audio_input.codec.bit_clk),
        .dacin(out.codec.dac_in),
        .scl(out.i2c.scl),
        .sda(sda)
    );
endmodule

`endif
