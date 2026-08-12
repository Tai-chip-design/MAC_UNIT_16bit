module flipflop (
    input clk, rst,
    input [31:0] d,
    input en,
    output reg [31:0] q
);
    always @(posedge clk) begin
        if(!rst) q <= 0;
        else begin
            if(en) q <= d;
            else q <= q;
        end
    end
endmodule