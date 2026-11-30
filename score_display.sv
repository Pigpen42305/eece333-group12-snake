`include "types.sv"
`include "binary_to_7seg.sv"

`ifndef _SCORE_DISPLAY_SV_
`define _SCORE_DISPLAY_SV_

// FORMAT FOR SCORE: message then score on the right, i.e. "YAY 20" or "END 15"

module score_display (
        input Seq seq,
        input logic [7:0] score,
        input logic in_ready, in_win, in_lose, // Not using in_play for now
        output logic [7:0] segment,
        output logic [7:0] digit
    );

    // code: the digit being lit: 0 to 9 are numbers, 10 and up are letters
    logic [4:0] code;
    logic [4:0] tens, ones;
    logic [6:0] seven;
    binary_to_7seg decoder (.binary(code), .seven(seven));

    // refresh the digits 2000 times per second
    logic [10:0] scan_count;
    logic [2:0] position;
    always_ff @(posedge seq.clk) begin
        if (!seq.nrst) begin
            scan_count <= '0;
            position <= '0;
        end
        else if (scan_count == 11'd1999) begin
            scan_count <= '0;
            position <= position + 3'd1;
        end
        else scan_count <= scan_count + 11'd1;
    end

    // decimal point off
    assign segment = {1'b0, seven};
    // one digit at a time
    assign digit = 8'b00000001 << position;

    always_comb begin
        code = 5'd31;
        if (in_ready) begin
            case (position)
                3'd7: code = 5'd10; // P
                3'd6: code = 5'd11; // L
                3'd5: code = 5'd12; // A
                3'd4: code = 5'd13; // Y
                default: ;
            endcase
        end
        else begin
            case (position)
                3'd0: code = ones;
                3'd1: code = (tens == 5'd0) ? 5'd31 : tens; // no leading zero
                3'd7: if (in_lose)
                    code = 5'd14; // E
                else if (in_win)
                    code = 5'd13; // Y
                3'd6: if (in_lose)
                    code = 5'd15; // n
                else if (in_win)
                    code = 5'd12; // A
                3'd5: if (in_lose)
                    code = 5'd16; // d
                else if (in_win)
                    code = 5'd13; // Y
                default: ;
            endcase
        end
    end

    always_comb begin
        if (score >= 8'd20) begin
            tens = 5'd2;
            ones = score[4:0] - 5'd20;
        end
        else if (score >= 8'd10) begin
            tens = 5'd1;
            ones = score[4:0] - 5'd10;
        end
        else begin
            tens = 5'd0;
            ones = score[4:0];
        end
    end
endmodule

`endif