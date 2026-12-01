`timescale 1ns / 1ps

module CompareAndTestBench();

reg [3:0] A, B;
reg Sel;

wire [3:0] Sum1, Sum2;
wire Overflow1, Overflow2; // different outputs for show

FourBitAddSub AS00 (
    .A(A),
    .B(B),
    .Sel(Sel),
    .Sum(Sum1),
    .Overflow(Overflow1)
);

DF4BitAddSub DFAS00 (
    .A(A),
    .B(B),
    .Select(Sel),
    .Sum(Sum2),
    .Overflow(Overflow2)
);

initial begin
    // initialize to 4-bit 0
    A = 4'b0000;
    B = 4'b0000;
    Sel = 0;

    // apply the given stimuli
    #10;
    A = 4'b0100;
    B = 4'b1001;
    Sel = 1;

    #10;
    A = 4'b0111;
    B = 4'b1000;
    Sel = 0;

    #10;
    A = 4'b1000;
    B = 4'b0100;
    Sel = 1;

    #10;
    A = 4'b0011;
    B = 4'b0100;
    Sel = 0;

    #10 $finish;
end

endmodule
