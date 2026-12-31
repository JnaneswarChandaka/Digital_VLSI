// Write pointer module

module write_pointer #(parameter ADDR_WIDTH = 3)
                       (input write_clk,
                        input reset,
                        input write_en,
                        input [ADDR_WIDTH:0] rgray_sync,
                        
                        output reg [ADDR_WIDTH:0] wbin,
                        output reg [ADDR_WIDTH:0] wgray,
                        output reg full_reg );
       wire [ADDR_WIDTH:0] wbin_next;
       wire [ADDR_WIDTH:0] wgray_next;
       wire full_next;
       
       
       assign wbin_next = wbin + ((write_en && !full_reg) ? 1'b1 : 1'b0);
       
       assign wgray_next = (wbin_next >> 1) ^ wbin_next;
       
       full_logic #(.ADDR_WIDTH(ADDR_WIDTH)
                    ) FL(
                        .wgray_next(wgray_next),
                        .rgray_sync(rgray_sync),
                        .full_next(full_next));
                        
         always@(posedge write_clk or posedge reset) begin
            if(reset) begin
                wbin <= 0;
                wgray <= 0;
                full_reg <= 1'b0;
            end
            
            else begin
                wbin <= wbin_next;
                wgray <= wgray_next;
                full_reg <= full_next;
            end
         end
endmodule
