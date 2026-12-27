`timescale 1ns/1ps
module tb;
    reg clk = 0;
    reg reset = 1;
    wire [2:0] road_a, road_b;

    traffic_light dut (
        .clk(clk),
        .reset(reset),
        .road_a(road_a),
        .road_b(road_b)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        #12 reset = 0;
        #600 $finish;
    end
endmodule
