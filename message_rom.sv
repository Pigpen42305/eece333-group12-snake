`include "types.sv"

`ifndef _MESSAGE_ROM_SV_
`define _MESSAGE_ROM_SV_

// during WIN or LOSE, replaces the board with the message
// otherwise passes the board tile straight through
module message_rom (
        input coord::Tile tile,
        input TileCodeT board_code,
        input logic in_win,
        input logic in_lose,
        output TileCodeT code
    );

    // one row of tiles, leftmost bit is tile x 0 (same as lab 5)
    logic [19:0] row_bits;

    always_comb begin
        row_bits = '0;
        if (in_win) begin
            case (tile.y)
                4'd5: row_bits = 20'b00010001011101000100;
                4'd6: row_bits = 20'b00010001001001100100;
                4'd7: row_bits = 20'b00010001001001010100;
                4'd8: row_bits = 20'b00010101001001001100;
                4'd9: row_bits = 20'b00001010011101000100;
                default: ;
            endcase
        end
        else if (in_lose) begin
            case (tile.y)
                4'd5: row_bits = 20'b00100011101110111000;
                4'd6: row_bits = 20'b00100010101000100000;
                4'd7: row_bits = 20'b00100010101110111000;
                4'd8: row_bits = 20'b00100010100010100000;
                4'd9: row_bits = 20'b00111011101110111000;
                default: ;
            endcase
        end

        // if in WIN or LOSE, replace the board with the message
        if (in_win || in_lose)
            // if the bit is 1, then the tile is a wall, otherwise it is empty
            code = row_bits[5'd19 - tile.x] ? TileCode::WALL : TileCode::EMPTY;
        else
            code = board_code;
    end
endmodule

`endif
