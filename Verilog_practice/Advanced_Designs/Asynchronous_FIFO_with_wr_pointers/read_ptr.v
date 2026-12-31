// Read Pointer module


module read_pointer #(parameter ADDR_WIDTH = 3)
                      (input read_clk,
                        input reset,
                        input read_en,
                        input [ADDR_WIDTH:0] wgray_sync,
                        
                        output reg [ADDR_WIDTH:0] rbin,
                        output reg [ADDR_WIDTH:0] rgray,
                        output reg empty_reg);
                        
     wire [ADDR_WIDTH:0] rbin_next;
     wire [ADDR_WIDTH:0] rgray_next;
     wire empty_next;
     
     assign rbin_next = rbin + ((read_en && !empty_reg)? 1'b1 : 1'b0);
     
     assign rgray_next = (rbin_next >> 1) ^ rbin_next;
     
     empty_logic #( .ADDR_WIDTH(ADDR_WIDTH)) 
                 EL ( .rgray_next(rgray_next),
                    .wgray_sync(wgray_sync),
                    .empty_next(empty_next));
                    
      always@(posedge read_clk or posedge reset) begin
        if(reset) begin
            rbin <= 0;
            rgray <= 0;
            empty_reg <= 1'b1;
        end
        
        else begin
            rbin <= rbin_next;
            rgray <= rgray_next;
            empty_reg <= empty_next;
        end
      end
