module vedic_2x2 (
    input [1:0] a, b,
    output wire [3:0] result
);
    wire x1, x2, x3, c1;
    assign result[0] = a[0] & b[0];
    assign x1 = a[0] & b[1];
    assign x2 = a[1] & b[0];
    assign x3 = a[1] & b[1];
    half_adder ha1(.a(x1), .b(x2), .sum(result[1]), .cout(c1));
    half_adder ha2(.a(x3), .b(c1), .sum(result[2]), .cout(result[3]));
endmodule