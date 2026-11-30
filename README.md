**RISC-V Single-Cycle Processor (RV32I) — Verilog**

RV32I processor is implemented using Verilog HDL and Demonstrated using Basys3 FPGA Board. 

The DataPath contains a program counter, control unit, instruction memory, register file,immediate generator, alu, data memory, branch logic and write-back logic. 

In FPGA the LED’s display the Instruction count, seven segment displays the lower 16 bits of the Processor results in Hexadecimal. 

**Overview** 

This project implements a modular single-cycle procedure according to RISCV (RV32I) Instruction formate. 

It performs instruction fetching, decoding, execution, memory access and register write-back, all within a single-cycle. 

Our Instruction memory contains 20 operation instruction.The Processor is built using Verilog TestBenches and demonstrated on the Basys3 FPGA board. 

**Features**

- 32-bit single-cycle processor datapath 

- 32 general-purpose registers, with x0 fixed at zero 

- Instruction memory containing the demonstration program 

- Main control unit and ALU control decoder 

- I, S, B, U, and J-type immediate generation 

- Arithmetic, logical, shift, and comparison operations 

- Load and store operations 

- Conditional branch and jump logic 

- LUI and AUIPC datapath support 

- Clock divider for slower FPGA execution 

- Four-digit hexadecimal seven-segment display 

- LEDs used to display the instruction count 

- Simulation testbench and GTKWave waveform analysis 

**Demonstration Program** 

This Processor executes 20 Instructions stored in Instruction memory. 

|**No.**|**Instruction**|**Result**|**7-segment display**|
|---|---|---|---|

|1|ADDI x1,x0,10|x1 = 10|000A|
|---|---|---|---|
|2|ADDI x2,x0,20|x2 = 20|0014|
|3|ADD x3,x1,x2|x3 = 30|001E|
|4|SUB x4,x1,x2|x4 = -10|FFF6|
|5|AND x5,x1,x2|x5 = 0|0000|
|6|OR x6,x1,x2|x6 = 30|001E|
|7|XOR x7,x1,x2|x7 = 30|001E|
|8|SLL x8,x1,x2|x8 = 0|0000|
|9|SRL x9,x1,x2|x9 = 0|0000|
|10|SRA x10,x1,x2|x10 = 0|0000|
|11|ADDI x11,x1,5|x11 = 15|000F|
|12|ANDI x12,x1,5|x12 = 0|0000|
|13|ORI x13,x1,5|x13 = 15|000F|
|14|SW x3,0(x0)|Memory[0]= 30|0000|
|15|LW x4,0(x0)|x4 = 30|001E|
|16|SLT x14,x1,x2|x14 = 1|0001|
|17|SLTU x15,x1,x2|x15 = 1|0001|
|18|BEQ x1,x2,+8|Branch not taken|FFF6|
|19|LUI x10,1|x10 = 4096|1000|
|20|JAL x0,+8|Jumpto PC + 8|0050|

The FPGA displays Instruction count on LED’s and lower 16-bit result on the seven-segment display. 

**Verification and Results** 
The Processor was verified using Verilog Simulation TestBenches and Waveforms. 
The GTKWave form shows the complete answer of 32 bits.
<img width="1600" height="115" alt="IMG-20261201-WA0001" src="https://github.com/user-attachments/assets/504e70fe-8edc-4eba-b0c7-cc014f01b624" />

**Simulation** 

iverilog -o risc_sim  riscv_single_cycle.v tb_risc_single_cycle.v  pc.v branch_unit.v instruction_memory.v control_unit.v register_file.v immediate_memory.v alu_control.v alu.v data_memory.v 

vvp risc_sim 

gtkwave riscv_results.vcd 

**Running On Basys3** 

1. Open Vivado. 

2. Create Project and upload all the Verilog processor files set basys3_top.v as top level module . 

3. Set basys3_top.v module as top module. 

4. Add basys3 xdc constraint files and fill in the necessary ports. 

5. Run Synthesis and Implementation, generate bitstream, connect through hardware manager and program the FPGA. 

**Repository Structure** 

1. basys3_top.v – Basys3 top level module. 

2. riscv_single_cycle.v – main processor datapath. 

3. pc.v – program counter. 

4. instruction_memory.v – instruction memory. 

5. control_unit.v – main control signal generation. 

6. register_file.v – register file. 

7. immediate_memory.v – immediate generator. 

8. alu.v – arithmetic and logic unit. 

9. alu_control.v – alu operation decoder. 

10. branch_unit.v – branch decision logic. 

11. data_memory.v – data memory. 

12. clk_divider.v – clock divider for FPGA. 

13. Seven_segment.v – seven segment display. 

14. tb_riscv_single_cycle.v – testbench for the final riscv single cycle processor. 

 **Tools Used** 
Verilog HDL
iverilog and gtkwave
VS-Code
Xilinx Vivado 2024.2 
Basys 3 FPGA board 

 **Authors** 

Saanika K N
Talla Anusha 

 **Reference** 

1. A. Waterman and K. Asanović, eds., _The RISC-V Instruction Set Manual, Volume I: Unprivileged ISA_ , RISC-V Foundation, Document Version 20191213, 2019. Available: https://riscv.org/specifications/ 

2. Maven Silicon Pvt. Ltd., “RISC-V Processor Design – Free VLSI Tutorial,” YouTube, 2023. [Online]. Available:  https://www.maven-silicon.com 

