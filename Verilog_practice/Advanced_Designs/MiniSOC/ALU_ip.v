// ALU design code

module ALU_ip(a, b, sel, result);
input [1:0]a, b;
input sel;  // 0 : ADD, 1: SUB
output reg [1:0] result;

always@(*) begin
    case(sel)
        1'b0: result = a + b;
        1'b1: result = a - b;
    endcase
end
endmodule
