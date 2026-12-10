`timescale 1ns/1ps

module alu_power_compare_tb;

    reg [31:0] A;
    reg [31:0] B;
    reg [3:0] ALU_Sel;

    wire [31:0] baseline_result;
    wire [31:0] optimized_result;

    wire baseline_zero;
    wire optimized_zero;

    // Baseline ALU
    alu_top_baseline BASELINE (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .ALU_Result(baseline_result),
        .Zero(baseline_zero)
    );

    // Low-power ALU
    alu_top OPTIMIZED (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .ALU_Result(optimized_result),
        .Zero(optimized_zero)
    );

    initial begin

        $dumpfile("sim/alu_power_compare.vcd");
        $dumpvars(0, alu_power_compare_tb);

        // Test 1: Addition
        A = 32'h12345678;
        B = 32'h87654321;
        ALU_Sel = 4'b0000;
        #10;

        // Test 2: Logic
        A = 32'hAAAAAAAA;
        B = 32'h55555555;
        ALU_Sel = 4'b0010;
        #10;

        // Test 3: Subtraction
        A = 32'hFFFFFFFF;
        B = 32'h00000001;
        ALU_Sel = 4'b0001;
        #10;

        // Test 4: Shifting
        A = 32'h80000001;
        B = 32'd4;
        ALU_Sel = 4'b0110;
        #10;

        // Test 5: Comparison
        A = 32'd10;
        B = 32'd20;
        ALU_Sel = 4'b1001;
        #10;

        // Test 6: Another logic operation
        A = 32'hF0F0F0F0;
        B = 32'h0F0F0F0F;
        ALU_Sel = 4'b0100;
        #10;

        // Test 7: Invalid opcode
        A = 32'hFFFFFFFF;
        B = 32'hAAAAAAAA;
        ALU_Sel = 4'b1111;
        #10;

        // Compare final outputs
        if ((baseline_result === optimized_result) &&
            (baseline_zero === optimized_zero))
            $display("PASS: Baseline and optimized outputs match.");
        else
            $display("FAIL: ALU outputs do not match.");

        $finish;

    end

endmodule

