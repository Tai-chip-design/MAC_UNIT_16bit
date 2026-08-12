module vedic_4x4 (
    input [3:0] a, b,
    output [7:0] result
);
    wire [3:0] P0, P1, P2, P3;
    wire [7:0] temp1, temp2, temp3, temp4;
    wire [7:0] mid1, mid2;
    wire c1, c2, c3;
    vedic_2x2 x1(.a(a[1:0]), .b(b[1:0]), .result(P0));
    vedic_2x2 x2(.a(a[3:2]), .b(b[1:0]), .result(P1));
    vedic_2x2 x3(.a(a[1:0]), .b(b[3:2]), .result(P2));
    vedic_2x2 x4(.a(a[3:2]), .b(b[3:2]), .result(P3));
    assign temp1 = {4'b0, P0};
    assign temp2 = {4'b0, P1} << 2;
    assign temp3 = {4'b0, P2} << 2;
    assign temp4 = {4'b0, P3} << 4; 
    adder_look_ahead_8bit y1(.a(temp1), .b(temp2), .cin(1'b0), .cout(c1), .sum(mid1));
    adder_look_ahead_8bit y2(.a(temp4), .b(temp3), .cin(1'b0), .cout(c2), .sum(mid2));
    adder_look_ahead_8bit y3(.a(mid2), .b(mid1), .cin(1'b0), .cout(c3), .sum(result));
endmodule