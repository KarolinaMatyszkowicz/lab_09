module vga_timing 
import vga_pkg::*;
(
    input  logic clk,
    input  logic rst_n,
    output logic [10:0] vcount,
    output logic vsync,
    output logic vblnk,
    output logic [10:0] hcount,
    output logic hsync,
    output logic hblnk
);

/* Local variables and signals */

logic [10:0] vcount_nxt, hcount_nxt;
logic vsync_nxt, vblnk_nxt, hsync_nxt, hblnk_nxt;
/* Internal logic */


always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        vcount <= 'b0;
        hcount <= 'b0;
    end else begin
        vcount <= vcount_nxt;
        hcount <= hcount_nxt;
    end
end



always_comb begin
    vcount_nxt = vcount;
    hcount_nxt = hcount;
    begin
        hcount_nxt = hcount + 1;
        if (hcount == HOR_TOTAL_TIME - 1) begin
            
            hcount_nxt = 'b0;
            vcount_nxt = vcount + 1;
            if (vcount == VER_TOTAL_TIME -1)
                vcount_nxt = 'b0;
        end
    end
end

endmodule
