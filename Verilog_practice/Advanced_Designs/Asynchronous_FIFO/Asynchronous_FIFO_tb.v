// Asynchronous FIFO testbench module
`timescale 1ns / 1ps

module Async_FIFO_tb;
    reg wr_clk = 0, rd_clk = 0;
    reg wr_rst = 1, rd_rst = 1;
    reg wr_en = 0, rd_en = 0;
    reg [7:0] wr_data = 8'd0;
    wire [7:0] rd_data;
    wire wr_full, rd_empty;
    
    // clock generation
    
    always #5 wr_clk = ~wr_clk;
    always #7 rd_clk = ~rd_clk;
    
    Async_FIFO dut(.wr_clk(wr_clk), .rd_clk(rd_clk),
                    .wr_rst(wr_rst), .rd_rst(rd_rst),
                    .wr_en(wr_en), .rd_en(rd_en),
                    .wr_data(wr_data), .rd_data(rd_data),
                    .wr_full(wr_full), .rd_empty(rd_empty));
                    
         
      initial begin
      $monitor("wr_clk = %b, rd_clk = %b, wr_rst = %b, rd_rst = %b, wr_en = %b, rd_en = %b, wr_data = %d, rd_data = %d, wr_full = %b, rd_empty = %b",
                 wr_clk, rd_clk, wr_rst, rd_rst, wr_en, rd_en, wr_data, rd_data, wr_full, rd_empty);
        $dumpfile("dump.vcd");
        $dumpvars(0, Async_FIFO_tb);
        // Reset
        #10 wr_rst = 0;
        #10 rd_rst = 0;
        // Write 4 values
        repeat (9) begin
            @(posedge wr_clk);
            wr_en <= 1;
            wr_data <= wr_data + 1;
        end
        
        @(posedge wr_clk);
        wr_en <= 0;
        // Read 4 values
        #30;
        repeat(10) begin
            @(posedge rd_clk);
            rd_en <= 1;
        end
        
        @(posedge rd_clk);
        rd_en <= 0;
        #70 $finish;      
      end
endmodule


/*

initial begin

    $monitor("wr_clk=%b rd_clk=%b wr_en=%b rd_en=%b wr_data=%d rd_data=%d wr_full=%b rd_empty=%b",
             wr_clk, rd_clk, wr_en, rd_en, wr_data, rd_data, wr_full, rd_empty);

    $dumpfile("dump.vcd");
    $dumpvars(0, Async_FIFO_tb);

    // Reset
    #10 wr_rst = 0;
    #10 rd_rst = 0;

    // Write 4 values
    repeat (4) begin
        @(negedge wr_clk);
        wr_en = 1;
        wr_data = wr_data + 1;
    end

    @(negedge wr_clk);
    wr_en = 0;

    // Wait before reading
    #30;

    // Read 4 values
    repeat (4) begin
        @(negedge rd_clk);
        rd_en = 1;
    end

    @(negedge rd_clk);
    rd_en = 0;

    #70;
    $finish;

end
endmodule

*/
