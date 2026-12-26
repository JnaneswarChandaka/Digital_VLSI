// Top module design code

module minisoc_top(clk, rst, alu_sel, mux_sel, soc_out);

input clk;
input rst;
input alu_sel;
input mux_sel;
output [1:0] soc_out;

wire [3:0] count;
wire [3:0] alu_out;

// Instantiate IP blocks

counter_ip counter(.clk(clk), .rst(rst), .count(count));

ALU_ip alu(.a(count[3:2]), .b(count[1:0]), .sel(alu_sel), .result(alu_out));

Mux_ip mux(.in0(count[3:2]), .in1(alu_out), .sel(mux_sel), .out(soc_out));
endmodule
