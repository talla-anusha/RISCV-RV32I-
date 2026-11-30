module basys3_top(
    input wire CLK100MHZ,
    input wire btnC,

    output wire [15:0] led,
    output wire [6:0] seg,
    output wire [3:0] an,
    output wire dp
);

    // Clock divider
    wire slow_clk;
    wire cpu_clk;
    assign cpu_clk = slow_clk & ~halted;
    
    wire display_enable;
    assign disply_assign = ~halted;

    clkdiv CLK_DIV (
        .clk(CLK100MHZ),
        .reset(btnC),
        .slow_clk(slow_clk)
    );

    // Processor outputs
    wire [31:0] PC_out;
    wire [31:0] instruction_out;
    wire [31:0] debug_result;
    wire [4:0] debug_rd;
    wire debug_regwrite;

    // RV32I processor
    riscv_single_cycle CPU (
        .clk(cpu_clk),
        .reset(btnC),

        .PC_out(PC_out),
        .instruction_out(instruction_out),

        .debug_result(debug_result),
        .debug_rd(debug_rd),
        .debug_regwrite(debug_regwrite)
    );

  reg [31:0] displayed_result;
reg [15:0] instruction_number;
reg halted;

always @(posedge slow_clk or posedge btnC) begin

    if (btnC) begin
        displayed_result <= 32'b0;
        instruction_number <= 16'b0;
        halted <= 1'b0;
    end

    else if (!halted) begin

        instruction_number <= (PC_out >> 2) + 1;
        displayed_result <= debug_result;

        // Stop after instruction 20
       if (PC_out == 32'd76)
            halted <= 1'b1;

    end

end
    // LEDs display instruction number
    assign led = instruction_number;

    // Seven-segment displays result in hexadecimal
    seven_segment DISPLAY (
        .clk(CLK100MHZ),
        .value(displayed_result),
        .seg(seg),
        .an(an),
        .dp(dp)
    );

endmodule