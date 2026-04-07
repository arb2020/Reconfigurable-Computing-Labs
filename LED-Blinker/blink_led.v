module blink_led (
    input wire CLOCK_50,
    output reg [9:0] LEDR
);
    reg [25:0] counter;

    always @(posedge CLOCK_50) begin
        counter <= counter + 1;
        if (counter == 25_000_000) begin
            LEDR <= ~LEDR;
            counter <= 0;
        end
    end
endmodule