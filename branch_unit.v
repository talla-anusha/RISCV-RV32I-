module branch_unit(
    input wire Branch,
    input wire [2:0] funct3,
    input wire Zero,
    input wire [31:0] alu_result,

    output reg BranchTaken
);
always @(*) begin
    BranchTaken = 1'b0;
    if (Branch) begin
        case(funct3)

            3'b000: BranchTaken = Zero;           // BEQ    equal 
            3'b001: BranchTaken = ~Zero;          // BNE    not equal
            3'b100: BranchTaken = alu_result[0];  // BLT    signed less than
            3'b101: BranchTaken = ~alu_result[0];// BGE     signed greater than or equal to 
            3'b110: BranchTaken = alu_result[0];  // BLTU   unsigned less than 
            3'b111: BranchTaken = ~alu_result[0];// BGEU    unsigned greater than or equal

            default: BranchTaken = 1'b0;
        endcase
    end
end
endmodule

