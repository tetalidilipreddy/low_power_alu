`timescale 1ns/1ps

module alu_arithmetic_tb;

    reg  [31:0] A;
    reg  [31:0] B;
    reg         SUB;
    wire [31:0] RESULT;

    alu_arithmetic DUT (
        .A(A),
        .B(B),
        .SUB(SUB),
        .RESULT(RESULT)
    );

    initial begin

        $dumpfile("alu_arithmetic.vcd");
        $dumpvars(0, alu_arithmetic_tb);

        // Test 1: Addition
        A = 32'd10;
        B = 32'd5;
        SUB = 1'b0;
        #10;
        $display("ADD: A=%d B=%d RESULT=%d", A, B, RESULT);

        // Test 2: Subtraction
        A = 32'd10;
        B = 32'd5;
        SUB = 1'b1;
        #10;
        $display("SUB: A=%d B=%d RESULT=%d", A, B, RESULT);

        // Test 3: Addition with zero
        A = 32'd0;
        B = 32'd0;
        SUB = 1'b0;
        #10;
        $display("ADD ZERO: RESULT=%d", RESULT);

        // Test 4: Subtraction with zero
        A = 32'd10;
        B = 32'd0;
        SUB = 1'b1;
        #10;
        $display("SUB ZERO: RESULT=%d", RESULT);

        // Test 5: 32-bit overflow
        A = 32'hFFFFFFFF;
        B = 32'd1;
        SUB = 1'b0;
        #10;
        $display("OVERFLOW: RESULT=%h", RESULT);

        $finish;

    end

endmodule
