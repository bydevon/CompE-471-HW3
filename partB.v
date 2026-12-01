`timescale 1ns / 1ps

module ComparativeTestBench();
reg A, B, CarryIN;
wire Sum_DF, CarryOUT_DF; // dataflow results
wire Sum_GL, CarryOUT_GL; // gatelevel results


  DFOneBitFullAdder DFFA00 (.A(A), .B(B), .CarryIN(CarryIN), .Sum(Sum_DF), .CarryOUT(CarryOUT_DF));
  myFullAdder FA00 (.A(A), .B(B), .CarryIN(CarryIN), .Sum(Sum_GL), .CarryOUT(CarryOUT_GL));

   initial begin
        A = 0; B = 0; CIN = 0;
    #10 A = 0; B = 0; CIN = 1;
    #10 A = 0; B = 1; CIN = 0;
    #10 A = 0; B = 1; CIN = 1;
    #10 A = 1; B = 0; CIN = 0;
    #10 A = 1; B = 0; CIN = 1;
    #10 A = 1; B = 1; CIN = 0;
    #10 A = 1; B = 1; CIN = 1;
    
    #10 $finish
  end
endmodule
