module alu(
    input wire [31:0] A,
    input wire [31:0] B,
    input wire [3:0] ALU_Control,

    output reg [31:0] Result,
    output reg Zero
);
always @(*)
begin
    case(ALU_Control)

        4'b0000: Result = A + B;    // ADD

        4'b0001: Result = A - B;    //SUB

        4'b0010: Result = A & B;    // AND

        4'b0011: Result = A | B;    //OR

        4'b0100: Result = A ^ B;    //XOR

        4'b0101: Result = A << B[4:0];      //SLL logical left shift
        4'b0110: Result = A >> B[4:0];      //SRL logical right shift
        4'b0111: Result = $signed(A) >>> B[4:0];    //SRA Arthemetic Right Shift
        4'b1000: Result = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0;    //SLT  Signed Comparision
        4'b1001: Result = (A < B) ? 32'd1 : 32'd0;  //SLTU Unsigned Comparision
        default: Result = 32'b0;
    endcase
    Zero = (Result == 32'b0);
end
endmodule


