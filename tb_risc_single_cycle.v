`timescale 1ns/1ps

module tb_riscv_results;

    reg clk = 0;
    reg reset = 1;

    wire [31:0] debug_result;
    wire [4:0]  debug_rd;
    wire        debug_regwrite;

    // Signals to view in GTKWave
    reg [4:0]  instruction_no = 0;
    reg [31:0] instruction_result = 0;

    integer i;

    riscv_single_cycle uut (
        .clk(clk),
        .reset(reset),
        .debug_result(debug_result),
        .debug_rd(debug_rd),
        .debug_regwrite(debug_regwrite)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("riscv_results.vcd");
        $dumpvars(0, tb_riscv_results);

        // Reset
        repeat (2) @(posedge clk);
        @(negedge clk);
        reset = 0;
        #1;

        // Capture the actual result for each instruction
        for (i = 1; i <= 20; i = i + 1) begin
            instruction_no     = i;
            instruction_result = debug_result;

            @(posedge clk);
            #1;

            if (i < 20)
                @(negedge clk);
        end

        #10;
        $finish;
    end

endmodule