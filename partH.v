module my8BitAdder(
    input  [7:0] A, B,
    input        Cin,
    output [7:0] Sum,
    output       Cout
);

wire intCarry; // intermediate carry

DF4bitAdder DFA00 (
    .A(A[3:0]),
    .B(B[3:0]),
    .Cin(Cin),
    .Sum(Sum[3:0]),
  .Cout(intCarry)
);

DF4bitAdder DFA01 (
    .A(A[7:4]),
    .B(B[7:4]),
    .Cin(intCarry),
    .Sum(Sum[7:4]),
    .Cout(Cout)
);

endmodule
