module adder_look_ahead_4bit (
    input [3:0] a, b,
    input cin,
    output cout,
    output [3:0] sum,
    output BG, BP
);
    wire [3:0] G, P;
    wire C1, C2, C3, C4;
    assign G = a & b;
    assign P = a ^ b;
    assign C1 = G[0] | (P[0] & cin);
    assign C2 = G[1] | (G[0] & P[1]) | (P[1] & P[0] & cin);
    assign C3 = G[2] | (G[1] & P[2]) | (G[0] & P[2] & P[1]) | (P[2] & P[1] & P[0] & cin);
    assign C4 = G[3] | (G[2] & P[3]) | (G[1] & P[2] & P[3]) | (G[0] & P[3] & P[2] & P[1]) | (P[3] & P[2] & P[1] & P[0] & cin);
    assign sum[0] = P[0] ^ cin;
    assign sum[1] = P[1] ^ C1;
    assign sum[2] = P[2] ^ C2;
    assign sum[3] = P[3] ^ C3;
    assign cout = C4;
    assign BG = G[3] | (G[2] & P[3]) | (G[1] & P[3] & P[2]) | (G[0] & P[3] & P[2] & P[1]);
    assign BP = P[0] & P[1] & P[2] & P[3];
endmodule