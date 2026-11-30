module riscv_single_cycle(
    input wire clk,
    input wire reset,

    output wire [31:0] PC_out,
    output wire [31:0] instruction_out,

    // Outputs for FPGA demonstration
    output wire [31:0] debug_result,
    output wire [4:0] debug_rd,
    output wire debug_regwrite
);
  
    // 1. PROGRAM COUNTER
  

    wire [31:0] current_PC;
    wire [31:0] next_PC;
    wire [31:0] PC_plus4;

    assign PC_plus4 = current_PC + 32'd4;

    PC PC (
        .clk(clk),
        .reset(reset),
        .next_PC(next_PC),
        .current_PC(current_PC)
    );

    // Branch target calculation
wire [31:0] branch_target;

assign branch_target = current_PC + immediate;

// Identify JALR
wire is_jalr;

assign is_jalr = (opcode == 7'b1100111);

// Jump target
wire [31:0] jump_target;

assign jump_target = is_jalr
                   ? {alu_result[31:1], 1'b0}
                   : branch_target;

// Branch decision
wire BranchTaken;

branch_unit BU (
    .Branch(Branch),
    .funct3(funct3),
    .Zero(Zero),
    .alu_result(alu_result),
    .BranchTaken(BranchTaken)
);


// Next PC selection
assign next_PC = Jump        ? jump_target :
                 BranchTaken ? branch_target :
                 PC_plus4;

    assign PC_out = current_PC;


   
    // 2. INSTRUCTION MEMORY
  

    wire [31:0] instruction;

    instruction_memory IM (
        .PC(current_PC),
        .instruction(instruction)
    );

    assign instruction_out = instruction;


  
    // 3. INSTRUCTION FIELDS
   

    wire [6:0] opcode;
    wire [4:0] rd, rs1, rs2;
    wire [2:0] funct3;
    wire [6:0] funct7;

    assign opcode = instruction[6:0];
    assign rd     = instruction[11:7];
    assign funct3 = instruction[14:12];
    assign rs1    = instruction[19:15];
    assign rs2    = instruction[24:20];
    assign funct7 = instruction[31:25];

    wire is_lui;
    wire is_auipc;

   assign is_lui   = (opcode == 7'b0110111);
   assign is_auipc = (opcode == 7'b0010111);

   
    // 4. MAIN CONTROL UNIT

    wire RegWrite, ALUSrc;
    wire MemRead, MemWrite, MemToReg;
    wire Branch, Jump;

    wire [2:0] ImmSrc;
    wire [1:0] ALUOp;

    control_unit CU (
        .opcode(opcode),
        .RegWrite(RegWrite),
        .ALUSrc(ALUSrc),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .MemToReg(MemToReg),
        .Branch(Branch),
        .Jump(Jump),
        .ImmSrc(ImmSrc),
        .ALUOp(ALUOp)
    );


    
    // 5. REGISTER FILE

    wire [31:0] read_data1;
    wire [31:0] read_data2;
    wire [31:0] write_data;

   register_file RF (
    .clk(clk),
    .reset(reset),
    .reg_write(RegWrite),

    .read_addr1(rs1),
    .read_addr2(rs2),

    .write_addr(rd),
    .write_data(write_data),

    .read_data1(read_data1),
    .read_data2(read_data2),

    .debug_addr(debug_reg_addr),
    .debug_data(debug_reg_data)
);

    // 6. IMMEDIATE GENERATOR
 

    wire [31:0] immediate;

    immediate_generator IG (
        .instruction(instruction),
        .imm_src(ImmSrc),
        .immediate(immediate)
    );

    // 7. ALU INPUT MUX
  

    wire [31:0] alu_input2;

    assign alu_input2 = ALUSrc ? immediate : read_data2;

    // 8. ALU CONTROL UNIT
   

    wire [3:0] ALU_Control;

    alu_control AC (
        .ALUOp(ALUOp),
        .funct3(funct3),
        .funct7(funct7),
        .ALU_Control(ALU_Control)
    );


    // 9. ALU
   
    wire [31:0] alu_result;
    wire Zero;
    wire [31:0] alu_input1;
    assign alu_input1 = is_lui   ? 32'b0 :
                    is_auipc ? current_PC :
                    read_data1;
    alu ALU (
        .A(alu_input1),
        .B(alu_input2),
        .ALU_Control(ALU_Control),
        .Result(alu_result),
        .Zero(Zero)
    );

    // 10. DATA MEMORY

    wire [31:0] memory_data;
   data_memory DM (
    .clk(clk),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .funct3(funct3),
    .address(alu_result),
    .write_data(read_data2),
    .read_data(memory_data)
);

    // 11. WRITE-BACK MUX
    
    assign write_data = Jump ? PC_plus4 :
                    MemToReg ? memory_data :
                    alu_result;
    // FPGA DEBUG OUTPUTS
    assign debug_result = RegWrite ? write_data : alu_result;
    assign debug_rd = rd;
    assign debug_regwrite = RegWrite;
endmodule