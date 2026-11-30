`include "types.sv"

`ifndef _AUDIO_CTRL_SV_
`define _AUDIO_CTRL_SV_

package audio_ctrl_p;
    typedef struct {
        logic signed [15:0] sample;
        types_p::Volume volume;
    } Input;
    typedef struct {
        logic signed [15:0] sample;
    } Output;
endpackage

module audio_ctrl (
    input audio_ctrl_p::Input in,
    output audio_ctrl_p::Output out
);
    always_comb begin
        if (in.volume.mute) begin
            out.sample = 16'sd0;
        end
        else begin
            case (in.volume.vol)
                0: out.sample = in.sample;
                1: out.sample = in.sample >>> 1;
                2: out.sample = in.sample >>> 2;
                3: out.sample = in.sample >>> 3;
                default: out.sample = in.sample;
            endcase
        end
    end
endmodule

`endif
