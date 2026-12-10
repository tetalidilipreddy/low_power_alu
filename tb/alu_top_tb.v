`timescale 1ns/1ps

module alu_top_tb;

    reg  [31:0] A;
    reg  [31:0] B;
    reg  [3:0]  ALU_Sel;

    wire [31:0] ALU_Result;
    wire        Zero;

    alu_top DUT (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .ALU_Result(ALU_Result),
        .Zero(Zero)
    );

    initial begin

        $dumpfile("sim/alu_top.vcd");
        $dumpvars(0, alu_top_tb);

        A = 32'd10;
        B = 32'd5;

        ALU_Sel = 4'b0000;
        #10;
        $display("ADD: %h Zero=%b", ALU_Result, Zero);

        ALU_Sel = 4'b0001;
        #10;
        $display("SUB: %h Zero=%b", ALU_Result, Zero);

        ALU_Sel = 4'b0010;
        #10;
        $display("AND: %h Zero=%b", ALU_Result, Zero);

        ALU_Sel = 4'b0011;
        #10;
        $display("OR: %h Zero=%b", ALU_Result, Zero);

        ALU_Sel = 4'b0100;
        #10;
        $display("XOR: %h Zero=%b", ALU_Result, Zero);

        ALU_Sel = 4'b0101;
        #10;
        $display("NOT A: %h Zero=%b", ALU_Result, Zero);

        ALU_Sel = 4'b0110;
        #10;
        $display("SLL: %h Zero=%b", ALU_Result, Zero);

        ALU_Sel = 4'b0111;
        #10;
        $display("SRL: %h Zero=%b", ALU_Result, Zero);

        A = 32'h80000000;
        B = 32'd2;
        ALU_Sel = 4'b1000;
        #10;
        $display("SRA: %h Zero=%b", ALU_Result, Zero);

        A = 32'd10;
        B = 32'd20;
        ALU_Sel = 4'b1001;
        #10;
        $display("SLT: %h Zero=%b", ALU_Result, Zero);

        $finish;

    end

endmodule

