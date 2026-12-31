// Synchronizer module
module synchronizer #(parameter WIDTH = 4)
                    (input clk,
                     input reset,
                     input [WIDTH-1:0] async_in,
                     output reg [WIDTH-1:0] sync_out
                        );
                        
               (* ASYNC_REG = "TRUE" *)
               reg [WIDTH-1:0] sync_stage1;
               
     always@(posedge clk or posedge reset) begin
        if(reset) begin
            sync_stage1 <= {WIDTH{1'b0}};
            sync_out <= {WIDTH{1'b0}};
        end
        
        else begin
            sync_stage1 <= async_in;
            sync_out <= sync_stage1;
        end
     end
endmodule
