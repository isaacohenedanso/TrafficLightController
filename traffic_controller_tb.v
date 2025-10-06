`timescale 1ns / 1ps;
module traffic_controller_tb;

reg clk, rst;
wire [2: 0] light;

traffic_control uut(.clk(clk), .rst(rst), .light(light));

initial begin
    $dumpfile("traffic.vcd");
    $dumpvars(0, traffic_controller_tb);
    $monitor($time, " rst=%1b clk=%1b light=%3b",rst, clk, light);
    rst = 1;
    #12 rst = 0;
    #100;
    $finish;
end
initial clk = 0;
always #5 clk = ~clk;
endmodule
