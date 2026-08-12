module vedic_8x8 (
    input clk, rst,
    input [7:0] a, b,
    output [15:0] result
);
    wire [7:0] P0, P1, P2, P3;
    wire [15:0] mid1, mid2;
    wire [15:0] temp1, temp2, temp3, temp4;
    wire c1, c2, c3;
    vedic_4x4 x1(.a(a[3:0]), .b(b[3:0]), .result(P0));
    vedic_4x4 x2(.a(a[7:4]), .b(b[3:0]), .result(P1));
    vedic_4x4 x3(.a(a[3:0]), .b(b[7:4]), .result(P2));
    vedic_4x4 x4(.a(a[7:4]), .b(b[7:4]), .result(P3));
    reg [7:0] P0_r, P1_r, P2_r, P3_r;
    always @(posedge clk) begin
        if(!rst) begin
            P0_r <= 0;
            P1_r <= 0;
            P2_r <= 0;
            P3_r <= 0;
        end
        else begin
            P0_r <= P0;
            P1_r <= P1;
            P2_r <= P2;
            P3_r <= P3;
        end
    end
    assign temp1 = {8'b0, P0_r};
    assign temp2 = {8'b0, P1_r} << 4;
    assign temp3 = {8'b0, P2_r} << 4;
    assign temp4 = {8'b0, P3_r} << 8;
    adder_look_ahead_16bit y1(.a(temp1), .b(temp2), .cin(1'b0), .cout(c1), .sum(mid1));
    adder_look_ahead_16bit y2(.a(temp4), .b(temp3), .cin(1'b0), .cout(c2), .sum(mid2));
    adder_look_ahead_16bit y3(.a(mid2), .b(mid1), .cin(1'b0), .cout(c3), .sum(result));
endmodule