// 4-bit Arithmetic Logic Unit (ALU)
// Demonstrates RTL (Register Transfer Level) design
module alu(
    input [3:0] A, B,      // 4-bit data inputs
    input [1:0] OpCode,    // Operation selector
    output reg [3:0] Result,
    output reg CarryOut
);

always @(*) begin
    case(OpCode)
        2'b00: {CarryOut, Result} = A + B; // Addition with Carry
        2'b01: Result = A - B;             // Subtraction
        2'b10: Result = A & B;             // Bitwise AND
        2'b11: Result = A | B;             // Bitwise OR
        default: Result = 4'b0000;
    endcase
end

endmodule