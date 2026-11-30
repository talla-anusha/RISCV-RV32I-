module clkdiv(
    input wire clk,
    input wire reset,
    output reg slow_clk
);

    reg [25:0] counter;

    initial begin
        counter = 0;
        slow_clk = 0;
    end

    always @(posedge clk) begin

        if (reset) begin
            counter <= 0;
            slow_clk <= 0;
        end

        else if (counter == 26'd49999999) begin
            counter <= 0;
            slow_clk <= ~slow_clk;
        end

        else begin
            counter <= counter + 1;
        end

    end

endmodule