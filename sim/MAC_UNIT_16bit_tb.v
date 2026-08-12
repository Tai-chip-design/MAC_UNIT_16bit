`timescale 1ns/1ps
module MAC_UNIT_16bit_tb;
    reg clk, rst;
    reg [15:0] a, b;
    reg valid_in;
    reg clear;
    wire valid_out;
    wire [31:0] z;
    MAC_UNIT_16bit dut(
        .rst(rst),
        .clk(clk),
        .a(a),
        .b(b),
        .valid_in(valid_in),
        .clear(clear),
        .valid_out(valid_out),
        .z(z)
    );
    initial begin
        clk = 0;
        forever begin
            #5 clk = ~clk;
        end
    end
    initial begin
        valid_in = 0;
        rst = 0;
        a = 0;
        b = 0;
        clear = 0;
        #20;
        rst = 0; #20;
        rst = 1;
        // test 1
        clear = 1; #20;
        valid_in = 1;
        a = 16'd3;
        b = 16'd5;
        #20;
        clear = 0;
        valid_in = 1;
        // test 2
        a = 16'd10;
        b = 16'd20;
        // test 3
        #20;
        valid_in = 0;
        a = 16'd15;
        b = 16'd5;
        // test 4
        #20;
        valid_in = 1;
        a = 16'd6;
        b = 16'd9;
        #20;
        //test 5
        valid_in = 1;
        clear = 1;
        a = 16'd15;
        b = 16'd10;
        #20;
        $stop;
    end
endmodule