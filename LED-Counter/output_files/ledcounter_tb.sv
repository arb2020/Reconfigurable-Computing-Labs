`timescale 1ns/1ns


module ledcounter_tb;

logic clk, rst, sw;
logic out[3:0];

ledcounter dut(.*)


always
clk = ~clk;

initial
begin
rst = 1;
clk = 0;
count = 0; 
sw = 1;

#5 rst = 0;

#20 sw = 0;

#30 sw = 1

end

always @(posedge clk)
begin



end