`timescale 1ns/1ps

module alu_shifter (
    input  wire [31:0] A,
    input  wire [4:0]  SHAMT,
    input  wire [1:0]  SHIFT_SEL,
    output reg  [31:0] RESULT
);

    always @(*) begin

        case (SHIFT_SEL)

            2'b00: RESULT = A << SHAMT;

            2'b01: RESULT = A >> SHAMT;

            2'b10: RESULT = $signed(A) >>> SHAMT;

            default: RESULT = 32'b0;

        endcase

    end

endmodule
