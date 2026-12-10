module alu_arithmetic (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire        SUB,
    output wire [31:0] RESULT
);

    assign RESULT = SUB ? (A - B) : (A + B);

endmodule

