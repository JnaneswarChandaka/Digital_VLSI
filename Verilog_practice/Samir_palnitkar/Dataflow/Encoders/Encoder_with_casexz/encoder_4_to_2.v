module encoder_4_2_priority(i, y);
  input [3:0] i;
  output [1:0] y;

  always@(*) begin
    casex(i):
      4'b0001: y = 2'b00;
      4'b001x: y = 2'b01;  // i = 4'b0010 or 4'b0011
      4'b01xx: y = 2'b10;
      4'b1xxx: y = 2'b11;
      default: y = 2'b00;
  end
endmodule
