module adder_look_ahead_8bit (
    input [7:0] a, b,
    input cin,
    output cout,
    output [7:0] sum,
    output BP, BG
);
    wire BP0, BG0, BP1, BG1;
    wire c_mix;
    adder_look_ahead_4bit FLA1(.a(a[3:0]), .b(b[3:0]), .cin(cin), .cout(), .sum(sum[3:0]), .BG(BG0), .BP(BP0));
    assign c_mix = BG0 | (cin & BP0);
    adder_look_ahead_4bit FLA2(.a(a[7:4]), .b(b[7:4]), .cin(c_mix), .cout(), .sum(sum[7:4]), .BG(BG1), .BP(BP1));
    assign cout = BG1 | (BG0 & BP1) | (BP1 & BP0 & cin);
    assign BG = BG1 | (BG0 & BP1);
    assign BP = BP0 & BP1;
endmodule