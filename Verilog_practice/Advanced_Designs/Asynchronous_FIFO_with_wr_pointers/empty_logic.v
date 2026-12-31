// Empty logic


module empty_logic #(parameter ADDR_WIDTH = 3)
                    (input [ADDR_WIDTH:0] rgray_next,
                    input [ADDR_WIDTH:0] wgray_sync,
                    output  empty_next);
                    
     assign empty_next = (rgray_next == wgray_sync);
endmodule
