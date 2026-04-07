module ledcounter(
	input clk, rst, //active low
	input logic sw,
	output logic [3:0] out
	);
logic [31:0] counter = 0;

always_ff @(posedge clk) begin
	if(!rst)
		counter <= '0;
	else
		counter <= sw ? (counter + 32'd1) : (counter - 32'd1);
end

assign out = ~counter[31:28];

endmodule
	