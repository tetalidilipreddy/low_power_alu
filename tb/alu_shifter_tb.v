`timescale 1ns/1ps

module alu_shifter_tb;

    reg  [31:0] A;
    reg  [4:0]  SHAMT;
    reg  [1:0]  SHIFT_SEL;
    wire [31:0] RESULT;

    alu_shifter DUT (
        .A(A),
        .SHAMT(SHAMT),
        .SHIFT_SEL(SHIFT_SEL),
        .RESULT(RESULT)
    );

    initial begin

        $dumpfile("sim/alu_shifter.vcd");
        $dumpvars(0, alu_shifter_tb);

        A = 32'h0000000F;
        SHAMT = 2;

        SHIFT_SEL = 2'b00;
        #10;
        $display("SLL: %h", RESULT);

        A = 32'h0000000F;
        SHIFT_SEL = 2'b01;
        #10;
        $display("SRL: %h", RESULT);

        A = 32'h80000000;
        SHIFT_SEL = 2'b10;
        #10;
        $display("SRA: %h", RESULT);

        $finish;

    end

endmodule

