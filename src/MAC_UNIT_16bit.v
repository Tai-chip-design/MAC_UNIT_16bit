module MAC_UNIT_16bit (
    input clk, rst,
    input [15:0] a, b,
    input valid_in,
    input clear, 
    output reg valid_out,
    output [31:0] z
);
    wire [31:0] w, znew;
    vedic_16x16 U1(.clk(clk), .rst(rst), .a(a), .b(b), .result(w));
    reg valid_P1, clear_P1, valid_P2, clear_P2;
    always @(posedge clk) begin
        if(!rst) begin
            valid_P1 <= 0;
            clear_P1 <= 0;
            valid_P2 <= 0;
            clear_P2 <= 0;
        end
        else begin
            valid_P1 <= valid_in;
            clear_P1 <= clear;
            valid_P2 <= valid_P1;
            clear_P2 <= clear_P1;
        end
    end
    reg [31:0] w_reg;
    reg valid_reg, clear_reg;
    always @(posedge clk) begin
        if(!rst) begin
            w_reg <= 0;
            valid_reg <= 0;
            clear_reg <= 0;
        end
        else begin
            w_reg <= w;
            valid_reg <= valid_P2;
            clear_reg <= clear_P2;
        end
    end
    wire [31:0] y;
    assign y = clear_reg ? 32'b0 : z;
    wire co;
    adder_look_ahead_32bit U2(.a(w_reg), .b(y), .cin(1'b0), .cout(co), .sum(znew));
    flipflop U3(.clk(clk), .rst(rst), .d(znew), .q(z), .en(valid_reg | clear_reg));
    always @(posedge clk) begin
        if(!rst) valid_out <= 0;
        else valid_out <= valid_reg;
    end
endmodule