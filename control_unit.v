module control_unit(
    input wire [6:0] opcode,

    output reg RegWrite,
    output reg ALUSrc,
    output reg MemRead,
    output reg MemWrite,
    output reg MemToReg,
    output reg Branch,
    output reg Jump,
    output reg [2:0] ImmSrc,
    output reg [1:0] ALUOp
);

always @(*) begin

    // Default values
    RegWrite = 0;
    ALUSrc   = 0;
    MemRead  = 0;
    MemWrite = 0;
    MemToReg = 0;
    Branch   = 0;
    Jump     = 0;
    ImmSrc   = 3'b000;
    ALUOp    = 2'b00;

    case(opcode)

        // R-type instructions
        7'b0110011: begin
            RegWrite = 1;
            ALUSrc   = 0;
            MemToReg = 0;
            ALUOp    = 2'b10;
        end

        // I-type arithmetic instructions
        7'b0010011: begin
            RegWrite = 1;
            ALUSrc   = 1;
            ImmSrc   = 3'b000;
            ALUOp    = 2'b11;
        end

        // Load instructions (LW)
        7'b0000011: begin
            RegWrite = 1;
            ALUSrc   = 1;
            MemRead  = 1;
            MemToReg = 1;
            ImmSrc   = 3'b000;
            ALUOp    = 2'b00;
        end

        // Store instructions (SW)
        7'b0100011: begin
            ALUSrc   = 1;
            MemWrite = 1;
            ImmSrc   = 3'b001;
            ALUOp    = 2'b00;
        end

        // Branch instructions
        7'b1100011: begin
            Branch = 1;
            ImmSrc = 3'b010;
            ALUOp  = 2'b01;
        end

        // LUI
        7'b0110111: begin
            RegWrite = 1;
            ALUSrc   = 1;
            ImmSrc   = 3'b011;
        end

        // AUIPC
        7'b0010111: begin
            RegWrite = 1;
            ALUSrc   = 1;
            ImmSrc   = 3'b011;
        end

        // JAL
        7'b1101111: begin
            RegWrite = 1;
            Jump     = 1;
            ImmSrc   = 3'b100;
        end

        // JALR
        7'b1100111: begin
            RegWrite = 1;
            ALUSrc   = 1;
            Jump     = 1;
            ImmSrc   = 3'b000;
        end

        default: begin
            // All control signals remain at default values
        end

    endcase
end

endmodule