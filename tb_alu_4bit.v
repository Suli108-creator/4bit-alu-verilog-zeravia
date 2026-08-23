`timescale 1ns / 1ps

module tb_alu_4bit;
    reg [3:0] A;
    reg [3:0] B;
    reg [2:0] ALU_Sel;

    wire [3:0] ALU_Out;
    wire       Carry_Out;

    alu_4bit uut (
        .A(A), 
        .B(B), 
        .ALU_Sel(ALU_Sel), 
        .ALU_Out(ALU_Out), 
        .Carry_Out(Carry_Out)
    );

    initial begin
        $display("Time\t A \t B \t Sel \t Result \t Carry");
        $monitor("%0d\t %b \t %b \t %b \t %b \t %b", $time, A, B, ALU_Sel, ALU_Out, Carry_Out);

        A = 4'b1010;
        B = 4'b0100;
        ALU_Sel = 3'b000;
        
        repeat(8) begin
            #10;
            ALU_Sel = ALU_Sel + 1'b1;
        end
        
        #10; A = 4'b1111; B = 4'b0001; ALU_Sel = 3'b000;
        #10; A = 4'b0101; B = 4'b0101; ALU_Sel = 3'b111;
        #10;
        $finish;
    end
endmodule