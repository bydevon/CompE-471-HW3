module DFOneBitFullAdder (input A, B, CarryIN,
                          output Sum, CarryOUT);

  assign Sum = CarryIN ^ A ^ B;
  assign CarryOUT = (A & B) | (CarryIN &(A ^ B));
endmodule
