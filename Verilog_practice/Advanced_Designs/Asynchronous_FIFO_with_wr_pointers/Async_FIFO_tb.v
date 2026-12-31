// Testbench module

module async_fifo_tb;

    parameter DATA_WIDTH = 8;
    parameter ADDR_WIDTH = 3;
    
    reg write_clk;
    reg read_clk;
    reg reset;
    
    reg write_en;
    reg read_en;
    
    reg [DATA_WIDTH-1:0] write_data;
    
    wire [DATA_WIDTH-1:0] read_data;
    
    wire full;
    wire empty;
    
    integer i;
    integer pass_count;
    integer fail_count;
    
    reg [DATA_WIDTH-1:0] expected_data [0:7];

async_fifo #(.DATA_WIDTH(DATA_WIDTH),
              .ADDR_WIDTH(ADDR_WIDTH))
              DUT ( .write_clk(write_clk),
              .read_clk(read_clk),
              .reset(reset),
              
              .write_en(write_en),
              .read_en(read_en),
              
              .write_data(write_data),
              .read_data(read_data),
              
              .full(full),
              .empty(empty));
              
              
     // Write clock: 10 ns period
     
     initial begin
        write_clk = 0;
        forever #5 write_clk = ~write_clk;
     end    
     
     
     // Read clock: 14 ns period
     
     initial begin
        read_clk = 0;
        forever #7 read_clk = ~read_clk;
     end
     
     initial begin
        reset = 1'b1;
        
        write_en = 1'b0;
        read_en = 1'b0;
        
        write_data = 8'h00;
        
        pass_count = 0;
        fail_count = 0;
        
        expected_data[0] = 8'h11;
        expected_data[1] = 8'h22;
        expected_data[2] = 8'h33;
        expected_data[3] = 8'h44;
        expected_data[4] = 8'h55;
        expected_data[5] = 8'h66;
        expected_data[6] = 8'h77;
        expected_data[7] = 8'h88;
        
        
        // Reset
        
        repeat(3) @(posedge write_clk);
        
        @(negedge write_clk);
        
        reset = 1'b0;
        
        repeat(2) @(posedge write_clk);
        
        // Write eight data words
        
        for(i = 0; i < 8; i = i + 1) begin
            @(negedge write_clk);
            
            write_en = 1'b1;
            write_data = expected_data[i];
            
            @(posedge write_clk);
        end
        
        @(negedge write_clk);
        
        write_en = 1'b0;
        write_data = 8'h00;
        
        repeat(2) @(posedge write_clk);
        
        #1;
        
        // Check full flag
        
        if(full === 1'b1) begin
            $display("PASS: FIFO FULL");
            pass_count = pass_count + 1;
        end
        
        else begin
            $display("FAIL: FIFO FULL");
            fail_count = fail_count + 1;
        end
        
        // Wait for synchronization
        
        repeat(4) @(posedge read_clk);
        
        // Read eight data words
        
        for(i = 0; i < 8; i = i + 1) begin
            @(negedge read_clk);
            
            read_en = 1'b1;
            
            @(posedge read_clk);
            
            #1;
            
            if(read_data === expected_data[i]) begin
                $display("PASS: Expected = %02h Received = %02h", expected_data[i], read_data);
                
                pass_count = pass_count + 1;
            end
        
            else begin
                $display("FAIL: Expected = %02h Received = %02h", expected_data[i], read_data);
                
                fail_count = fail_count + 1;            
            end
        end
        
        @(negedge read_clk);
        
        read_en = 1'b0;
        
        repeat(4) @(posedge read_clk);
        
        #1;
        
        // Check empty flag
        
        if(empty === 1'b1) begin
            $display("PASS: FIFO EMPTY");
            
            pass_count = pass_count + 1;
        end
        
        else begin
            $display("FAIL: FIFO EMPTY");
            
            fail_count = fail_count + 1;
        end
        
        $display("----------------------------------");
        
        $display("PASS COUNT = %0d", pass_count);
        
        $display("FAIL COUNT = %0d", fail_count);
        
        $display("-----------------------------------");
        
        #20;
        
        $finish;
     end
     
     
     initial begin
        #5000;
        
        $display("ERROR: SIMULATION TIMEOUT");
        
        $finish;
     end
endmodule
