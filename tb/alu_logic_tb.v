`timescale 1ns/1ps

module alu_logic_tb;

    reg  [31:0] A;
    reg  [31:0] B;
    reg  [1:0]  LOGIC_SEL;
    wire [31:0] RESULT;

    alu_logic DUT (
        .A(A),
        .B(B),
        .LOGIC_SEL(LOGIC_SEL),
        .RESULT(RESULT)
    );

    initial begin

        $dumpfile("sim/alu_logic.vcd");
        $dumpvars(0, alu_logic_tb);

        A = 32'hA5A500FF;
        B = 32'h0F0FF0F0;

        LOGIC_SEL = 2'b00;
        #10;
        $display("AND: %h", RESULT);

        LOGIC_SEL = 2'b01;
        #10;
        $display("OR:  %h", RESULT);

        LOGIC_SEL = 2'b10;
        #10;
        $display("XOR: %h", RESULT);

        LOGIC_SEL = 2'b11;
        #10;
        $display("NOT A: %h", RESULT);

        $finish;

    end

endmodule
