// Top module

module async_fifo #(parameter DATA_WIDTH = 8,
                    parameter ADDR_WIDTH = 3)
                    ( input write_clk,
                      input read_clk,
                      input reset,
                      
                      input write_en,
                      input read_en,
                      
                      input [DATA_WIDTH-1:0] write_data,
                      
                      output reg [DATA_WIDTH-1:0] read_data,
                      
                      output full,
                      output empty);
                      
   localparam DEPTH = (1 << ADDR_WIDTH);
   localparam PTR_WIDTH = ADDR_WIDTH + 1;
   
   reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];
   
   wire [PTR_WIDTH-1:0] wbin;
   wire [PTR_WIDTH-1:0] wgray;
   
   wire [PTR_WIDTH-1:0] rbin;
   wire [PTR_WIDTH-1:0]rgray;
   
   wire [PTR_WIDTH-1:0] rgray_sync;
   wire [PTR_WIDTH-1:0] wgray_sync;
   
   wire full_reg;
   wire empty_reg;
   
   assign full = full_reg;
   assign empty = empty_reg;
   
   
   // Write pointer controller
   
   write_pointer #(.ADDR_WIDTH(ADDR_WIDTH))
                   WP(.write_clk(write_clk),
                    .reset(reset),
                    .write_en(write_en),
                    .rgray_sync(rgray_sync),
                    .wbin(wbin),
                    .wgray(wgray),
                    .full_reg(full_reg));
                    
                    
    // Read pointer controller
    
    read_pointer #(.ADDR_WIDTH(ADDR_WIDTH))
                   RP (.read_clk(read_clk),
                   .reset(reset),
                   .read_en(read_en),
                   .wgray_sync(wgray_sync),
                   .rbin(rbin),
                   .rgray(rgray),
                   .empty_reg(empty_reg));
                   
                   
                   
                   
      // Read pointer synchronization
      // Write clock domain
      
      synchronizer #(.WIDTH(PTR_WIDTH))
                     SYNC_R2W( .clk(write_clk),
                     .reset(reset),
                     .async_in(rgray),
                     .sync_out(rgray_sync));
                     
                     
       //Write pointer synchronization
       // Read clock domain
       
        synchronizer #(.WIDTH(PTR_WIDTH))
                     SYNC_W2R( .clk(read_clk),
                     .reset(reset),
                     .async_in(wgray),
                     .sync_out(wgray_sync));
                     
                     
         // FIFO write operation
         
         always@(posedge write_clk) begin
            if(!reset && write_en && !full_reg) begin
                mem[wbin[ADDR_WIDTH-1:0]] <= write_data;            
            end
         end
         
         // FIFO read operation
         
         always@(posedge read_clk or posedge reset) begin
            if(reset) begin
                read_data <= 0;
            end
            
            else if(read_en && !empty_reg) begin
                read_data <= mem[rbin[ADDR_WIDTH-1:0]];
            end
         end
endmodule



