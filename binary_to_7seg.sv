`include "types.sv"

`ifndef _BINARY_TO_7SEG_SV_
`define _BINARY_TO_7SEG_SV_

// Code your design here
module binary_to_7seg (
  input logic [4:0] binary,
  output SegmentValueT seven
);
  always_comb begin
    case (binary)
        // numbers
        5'd0:    seven = SegmentValue::ZERO;
        5'd1:    seven = SegmentValue::ONE;
        5'd2:    seven = SegmentValue::TWO;
        5'd3:    seven = SegmentValue::THREE;
        5'd4:    seven = SegmentValue::FOUR;
        5'd5:    seven = SegmentValue::FIVE;
        5'd6:    seven = SegmentValue::SIX;
        5'd7:    seven = SegmentValue::SEVEN;
        5'd8:    seven = SegmentValue::EIGHT;
        5'd9:    seven = SegmentValue::NINE;
        // letters
        5'd10: seven = SegmentValue::LETTER_P; // P
        5'd11: seven = SegmentValue::LETTER_L; // L
        5'd12: seven = SegmentValue::LETTER_A; // A
        5'd13: seven = SegmentValue::LETTER_Y; // Y
        5'd14: seven = SegmentValue::LETTER_E; // E
        5'd15: seven = SegmentValue::LETTER_n; // n
        5'd16: seven = SegmentValue::LETTER_d; // d
        default: seven = SegmentValue::SPACE;
    endcase
  end
endmodule

`endif
