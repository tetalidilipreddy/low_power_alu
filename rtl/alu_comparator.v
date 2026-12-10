`timescale 1ns/1ps

module alu_comparator (
    input  wire [31:0] A,
    input  wire [31:0] B,
    output wire        RESULT
);

    assign RESULT = ($signed(A) < $signed(B));

endmodule

