`include "types.sv"

`ifndef _VOICE_PLAYER_SV_
`define _VOICE_PLAYER_SV_

// One 8-bit PCM sample is presented for six 48 kHz frame enables.
module voice_player #(
    parameter int unsigned WIN_LENGTH = 7983,
    parameter int unsigned LOSE_LENGTH = 8912
)(
    input Seq seq,
    input logic win_start, lose_start,
    input logic frame_tick,
    output logic signed [15:0] sample
);
    localparam int unsigned MAX_LENGTH =
        (WIN_LENGTH > LOSE_LENGTH) ? WIN_LENGTH : LOSE_LENGTH;

    localparam int unsigned ADDR_W =
        (MAX_LENGTH > 1) ? $clog2(MAX_LENGTH) : 1;

    typedef logic [ADDR_W-1:0] Address;

    localparam Address WIN_LAST = Address'(WIN_LENGTH - 1);
    localparam Address LOSE_LAST = Address'(LOSE_LENGTH - 1);

    logic [7:0] win_mem [0:WIN_LENGTH-1];
    logic [7:0] lose_mem [0:LOSE_LENGTH-1];

    initial $readmemh("win.hex", win_mem);
    initial $readmemh("lose.hex", lose_mem);

    Address addr;

    logic [2:0] repeat_count;
    logic selected_lose, primed, busy;

    logic [7:0] win_sample, lose_sample;

    // Registered ROM outputs; no reset on the memory read registers.
    // Clamp the inactive ROM's address when the other clip is longer.
    always_ff @(posedge seq.clk) begin
        win_sample <= win_mem[(addr <= WIN_LAST) ? addr : '0];
        lose_sample <= lose_mem[(addr <= LOSE_LAST) ? addr : '0];
    end

    assign sample = (busy && primed)
        ? $signed({selected_lose ? lose_sample : win_sample, 8'h00})
        : 16'sd0;

    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            addr <= '0;
            repeat_count <= '0;
            selected_lose <= 1'b0;
            primed <= 1'b0;
            busy <= 1'b0;
        end else if (win_start || lose_start) begin
            addr <= '0;
            repeat_count <= '0;
            selected_lose <= lose_start;
            primed <= 1'b0;
            busy <= 1'b1;
        end else if (busy) begin
            if (!primed) begin
                // Allow one clock for the synchronous ROM read.
                primed <= 1'b1;
            end else if (frame_tick) begin
                if (repeat_count == 3'd5) begin
                    repeat_count <= '0;

                    if ((!selected_lose && addr == WIN_LAST) ||
                        (selected_lose && addr == LOSE_LAST)) begin
                        busy <= 1'b0;
                        primed <= 1'b0;
                    end else begin
                        addr <= addr + 1'b1;
                        primed <= 1'b0;
                    end
                end else begin
                    repeat_count <= repeat_count + 1'b1;
                end
            end
        end
    end
endmodule

`endif
