module divide_by_16 (
  input  logic clk,
  input  logic rst,        // active-high synchronous reset
  output logic out_clk     // clk / 16, 50% duty
);
  logic [3:0] cnt;

  always_ff @(posedge clk) begin
    if (rst) cnt <= '0;
    else     cnt <= cnt + 4'd1;
  end

  assign out_clk = cnt[3]; // MSB -> clean ÷16
endmodule