`timescale 1ns/1ps

module alu_logic (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire [1:0]  LOGIC_SEL,
    output reg  [31:0] RESULT
);

    always @(*) begin

        case (LOGIC_SEL)

            2'b00: RESULT = A & B;

            2'b01: RESULT = A | B;

            2'b10: RESULT = A ^ B;

            2'b11: RESULT = ~A;

            default: RESULT = 32'b0;

        endcase

    end

endmodule

