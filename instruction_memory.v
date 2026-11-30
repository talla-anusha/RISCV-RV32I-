module instruction_memory(
    input wire [31:0] PC,
    output wire [31:0] instruction
);

reg [31:0] memory [0:255];

integer i;

initial begin

    for(i = 0; i < 256; i = i + 1)
        memory[i] = 32'h00000013; // NOP

    // Arithmetic
    memory[0]  = 32'h00A00093; // ADDI x1,x0,10
    memory[1]  = 32'h01400113; // ADDI x2,x0,20
    memory[2]  = 32'h002081B3; // ADD  x3,x1,x2
    memory[3]  = 32'h40208233; // SUB  x4,x1,x2

    // Logical
    memory[4]  = 32'h0020F2B3; // AND  x5,x1,x2
    memory[5]  = 32'h0020E333; // OR   x6,x1,x2
    memory[6]  = 32'h0020C3B3; // XOR  x7,x1,x2

    // Shifts
    memory[7]  = 32'h00209433; // SLL  x8,x1,x2
    memory[8]  = 32'h0020D4B3; // SRL  x9,x1,x2
    memory[9]  = 32'h4020D533; // SRA  x10,x1,x2

    // Immediate arithmetic
    memory[10] = 32'h00508593; // ADDI x11,x1,5
    memory[11] = 32'h0050F613; // ANDI x12,x1,5
    memory[12] = 32'h0050E693; // ORI  x13,x1,5

    // Memory
    memory[13] = 32'h00302023; // SW x3,0(x0)
    memory[14] = 32'h00002203; // LW x4,0(x0)

    // Comparison
    memory[15] = 32'h0020A733; // SLT x14,x1,x2
    memory[16] = 32'h0020B7B3; // SLTU x15,x1,x2

    // Branch
    memory[17] = 32'h00208463; // BEQ x1,x2,+8

    // Upper immediate
    memory[18] = 32'h00001537; // LUI x10,1

    // Jump
    memory[19] = 32'h0080006F; // JAL x0,+8

end

assign instruction =
    (PC[1:0] == 2'b00 && PC[31:10] == 0)
    ? memory[PC[9:2]]
    : 32'h00000013;

endmodule