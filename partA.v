module DFOneBitFullAdder (input A, B, CarryIN,
                          output Sum, CarryOUT);

  assign Sum = CarryIN ^ A ^ B;
  assign CarryOUT = (A & B) | (CarryIN &(A ^ B));
endmodule


// testbench

`timescale 1ns / 1 ps

module DataFlowOneBitFullAdderTB();

reg A, B, CIN; // use reg since its dataflow level inputs
wire Sum, CarryOUT;

  DFOneBitFullAdder DFFA00 (.A(A), .B(B), .CarryIN(CIN), .Sum(Sum), .CarryOUT(CarryOUT));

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
