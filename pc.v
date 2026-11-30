module PC(
    input wire clk,
    input wire reset,
    input wire [31:0] next_PC,
    output reg [31:0] current_PC
);

always @(posedge clk or posedge reset)
begin
    if(reset)
        current_PC <= 32'd0;
    else
        current_PC <= next_PC;      
end
endmodule 
