// Code your design here
module binary_to_7seg (
  input logic [4:0]binary,
  output logic [6:0] seven
);
  always_comb begin
    case (binary)
        // numbers
        5'd0:    seven = 7'b0111111;
        5'd1:    seven = 7'b0000110;
        5'd2:    seven = 7'b1011011;
        5'd3:    seven = 7'b1001111;
        5'd4:    seven = 7'b1100110;
        5'd5:    seven = 7'b1101101;
        5'd6:    seven = 7'b1111101;
        5'd7:    seven = 7'b0000111;
        5'd8:    seven = 7'b1111111;
        5'd9:    seven = 7'b1101111;
        // letters
        5'd10: seven = 7'b1110011; // P
        5'd11: seven = 7'b0111000; // L
        5'd12: seven = 7'b1110111; // A
        5'd13: seven = 7'b1101110; // Y
        5'd14: seven = 7'b1111001; // E
        5'd15: seven = 7'b1010100; // n
        5'd16: seven = 7'b1011110; // d
        default: seven = 7'b0000000;
    endcase
  end
endmodule