module alu_control(
    input wire [1:0] ALUOp,
    input wire [2:0] funct3,
    input wire [6:0] funct7,

    output reg [3:0] ALU_Control
);
always @(*)
begin
    case(ALUOp)                                                                                                                                                                                                         
        // Load and Store: Address calculation
        2'b00:
            ALU_Control = 4'b0000;

        // Branch instructions
        2'b01:
        begin
            case(funct3)

                3'b000,
                3'b001: ALU_Control = 4'b0001; // SUB

                3'b100,
                3'b101: ALU_Control = 4'b1000; // SLT

                3'b110,
                3'b111: ALU_Control = 4'b1001; // SLTU

                default: ALU_Control = 4'b0000;

            endcase
        end

        // R-type instructions
        2'b10:
        begin
            case(funct3)

                3'b000:
                begin
                    if(funct7 == 7'b0100000)
                        ALU_Control = 4'b0001; // SUB
                    else
                        ALU_Control = 4'b0000; // ADD
                end

                3'b111: ALU_Control = 4'b0010; // AND
                3'b110: ALU_Control = 4'b0011; // OR
                3'b100: ALU_Control = 4'b0100; // XOR
                3'b001: ALU_Control = 4'b0101; // SLL

                3'b101:
                begin
                    if(funct7 == 7'b0100000)
                        ALU_Control = 4'b0111; // SRA
                    else
                        ALU_Control = 4'b0110; // SRL
                end

                3'b010: ALU_Control = 4'b1000; // SLT
                3'b011: ALU_Control = 4'b1001; // SLTU

                default: ALU_Control = 4'b0000;

            endcase
        end

        // I-type arithmetic instructions
        2'b11:
        begin
            case(funct3)

                3'b000: ALU_Control = 4'b0000; // ADDI
                3'b111: ALU_Control = 4'b0010; // ANDI
                3'b110: ALU_Control = 4'b0011; // ORI
                3'b100: ALU_Control = 4'b0100; // XORI
                3'b001: ALU_Control = 4'b0101; // SLLI

                3'b101:
                begin
                    if(funct7 == 7'b0100000)
                        ALU_Control = 4'b0111; // SRAI
                    else
                        ALU_Control = 4'b0110; // SRLI
                end

                3'b010: ALU_Control = 4'b1000; // SLTI
                3'b011: ALU_Control = 4'b1001; // SLTIU

                default: ALU_Control = 4'b0000;

            endcase
        end

        default:
            ALU_Control = 4'b0000;

    endcase

end

endmodule