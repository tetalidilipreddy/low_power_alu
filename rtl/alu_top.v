`timescale 1ns/1ps

module alu_top (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire [3:0]  ALU_Sel,
    output reg  [31:0] ALU_Result,
    output wire        Zero
);

    // Operation enables
    wire arithmetic_en = (ALU_Sel == 4'b0000) ||
                         (ALU_Sel == 4'b0001);

    wire logic_en = (ALU_Sel >= 4'b0010) &&
                    (ALU_Sel <= 4'b0101);

    wire shift_en = (ALU_Sel >= 4'b0110) &&
                    (ALU_Sel <= 4'b1000);

    wire compare_en = (ALU_Sel == 4'b1001);

    // Operand isolation
    wire [31:0] A_arith = arithmetic_en ? A : 32'b0;
    wire [31:0] B_arith = arithmetic_en ? B : 32'b0;

    wire [31:0] A_logic = logic_en ? A : 32'b0;
    wire [31:0] B_logic = logic_en ? B : 32'b0;

    wire [31:0] A_shift = shift_en ? A : 32'b0;
    wire [4:0]  shift_amount = shift_en ? B[4:0] : 5'b0;

    wire [31:0] A_compare = compare_en ? A : 32'b0;
    wire [31:0] B_compare = compare_en ? B : 32'b0;

// Local operation selectors
reg [1:0] logic_sel;
reg [1:0] shift_sel;

always @(*) begin
    case (ALU_Sel)
        4'b0010: logic_sel = 2'b00; // AND
        4'b0011: logic_sel = 2'b01; // OR
        4'b0100: logic_sel = 2'b10; // XOR
        4'b0101: logic_sel = 2'b11; // NOT A
        default: logic_sel = 2'b00;
    endcase

    case (ALU_Sel)
        4'b0110: shift_sel = 2'b00; // SLL
        4'b0111: shift_sel = 2'b01; // SRL
        4'b1000: shift_sel = 2'b10; // SRA
        default: shift_sel = 2'b00;
    endcase
end
    // Functional unit outputs
    wire [31:0] arithmetic_result;
    wire [31:0] logic_result;
    wire [31:0] shift_result;
    wire compare_result;

    // Arithmetic unit
    alu_arithmetic U_ARITH (
        .A(A_arith),
        .B(B_arith),
        .SUB(ALU_Sel[0]),
        .RESULT(arithmetic_result)
    );

    // Logic unit
    alu_logic U_LOGIC (
        .A(A_logic),
        .B(B_logic),
        .LOGIC_SEL(logic_sel),
        .RESULT(logic_result)
    );

    // Shifter unit
    alu_shifter U_SHIFT (
        .A(A_shift),
        .SHAMT(shift_amount),
        .SHIFT_SEL(shift_sel),
        .RESULT(shift_result)
    );

    // Signed comparator
    alu_comparator U_COMPARE (
        .A(A_compare),
        .B(B_compare),
        .RESULT(compare_result)
    );

    // Main output selection
    always @(*) begin

        case (ALU_Sel)

            4'b0000: ALU_Result = arithmetic_result;
            4'b0001: ALU_Result = arithmetic_result;

            4'b0010: ALU_Result = logic_result;
            4'b0011: ALU_Result = logic_result;
            4'b0100: ALU_Result = logic_result;
            4'b0101: ALU_Result = logic_result;

            4'b0110: ALU_Result = shift_result;
            4'b0111: ALU_Result = shift_result;
            4'b1000: ALU_Result = shift_result;

            4'b1001: ALU_Result = {31'b0, compare_result};

            default: ALU_Result = 32'b0;

        endcase

    end

    assign Zero = (ALU_Result == 32'b0);

endmodule

