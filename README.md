# 4-Bit ALU Architecture Implementation

## System Architecture

The ALU module takes two 4-bit data vectors (A and B) and executes an operation determined by a 3-bit control selection switch (ALU_Sel):

* 000 - Arithmetic Addition
* 001 - Arithmetic Subtraction
* 010 - Bitwise AND Logic
* 011 - Bitwise OR Logic
* 100 - Bitwise XOR Logic
* 101 - Bitwise NOR Logic
* 110 - Magnitude Comparator (Greater Than)
* 111 - Digital Equality Check

## Folder Organization

* alu_4bit.v - Contains the hardware description code
* tb_alu_4bit.v - Contains the testbench stimulus framework
* run.do - Contains the ModelSim compiler macro automation script
