module DFOneBitTwoToOneMux(input Sel, A, B, 
                           output F);

  assign F = (~Sel & A) | (Sel & B)
endmodule

// testbench 
`timescale 1ns / 1ps

    module DFTwoToOneMuxTB();

      reg A, B, Sel;
      wire F;

      DFOneBitTwoToOneMux DFMU00 (.A(A), .B(B), .Sel(Sel), .F(F));

      initial begin
        A = 0; B = 0; Sel = 0;
      #10 A = 0; B = 0; Sel = 1;
      #10 A = 0; B = 1; Sel = 0;
      #10 A = 0; B = 1; Sel = 1;
      #10 A = 1; B = 0; Sel = 0;
      #10 A = 1; B = 0; Sel = 1;
      #10 A = 1; B = 1; Sel = 0;
      #10 A = 1; B = 1; Sel = 1;

      #10 $finish
      end
    endmodule
      
