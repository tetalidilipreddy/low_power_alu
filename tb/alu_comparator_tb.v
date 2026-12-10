`timescale 1ns/1ps

module alu_comparator_tb;

    reg  [31:0] A;
    reg  [31:0] B;
    wire        RESULT;

    alu_comparator DUT (
        .A(A),
        .B(B),
        .RESULT(RESULT)
    );

    initial begin

        $dumpfile("sim/alu_comparator.vcd");
        $dumpvars(0, alu_comparator_tb);

        // Test 1: 10 < 20
        A = 32'd10;
        B = 32'd20;
        #10;
        $display("10 < 20: RESULT = %b", RESULT);

        // Test 2: 20 < 10
        A = 32'd20;
        B = 32'd10;
        #10;
        $display("20 < 10: RESULT = %b", RESULT);

        // Test 3: -5 < 3
        A = -32'sd5;
        B = 32'd3;
        #10;
        $display("-5 < 3: RESULT = %b", RESULT);

        // Test 4: -10 < -5
        A = -32'sd10;
        B = -32'sd5;
        #10;
        $display("-10 < -5: RESULT = %b", RESULT);

        // Test 5: Equal numbers
        A = 32'd15;
        B = 32'd15;
        #10;
        $display("15 < 15: RESULT = %b", RESULT);

        $finish;

    end

endmodule

