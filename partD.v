module FourBitAddSub(input [3:0] A, B,
                     input Sel, 
                     output [3:0] Sum,
                     output Overflow);
  wire [3:0] B_Mux;
  wire c0, c1, c2, c3;

    // Muxes for add or sub
  DFOneBitTwoToOneMux M0 (.Sel(Sel), .A(B[0]), .B(~B[0]), .F(B_Mux[0]));
  DFOneBitTwoToOneMux M1 (.Sel(Sel), .A(B[1]), .B(~B[1]), .F(B_Mux[1]));
  DFOneBitTwoToOneMux M2 (.Sel(Sel), .A(B[2]), .B(~B[2]), .F(B_Mux[2]));
  DFOneBitTwoToOneMux M3 (.Sel(Sel), .A(B[3]), .B(~B[3]), .F(B_Mux[3]));
  
    // Ripple Carry Adders
  DFOneBitFullAdder FA0 (.A(A[0]), .B(B_Mux[0]), .CarryIN(Sel), .Sum(Sum[0]), .CarryOUT(c0));
  DFOneBitFullAdder FA1 (.A(A[1]), .B(B_Mux[1]), .CarryIN(c0), .Sum(Sum[1]), .CarryOUT(c1));
  DFOneBitFullAdder FA2 (.A(A[2]), .B(B_Mux[2]), .CarryIN(c1), .Sum(Sum[2]), .CarryOUT(c2));
  DFOneBitFullAdder FA3 (.A(A[3]), .B(B_Mux[3]), .CarryIN(c2), .Sum(Sum[3]), .CarryOUT(c3));
  
    // Overflow detection
  xor (Overflow, c2, c3);
  
  endmodule
