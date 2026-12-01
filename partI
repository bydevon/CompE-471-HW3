`timescale 1ns / 1ps

module my8BitAdderTB();

reg [7:0] A, B;
reg Cin;
wire [7:0] Sum;
wire Cout;

my8BitAdder M8BA00 (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin
    // apply stimuli A = (16, 15, 9, 12), B = (8, 15, 5, 6)
    A = 8'b00000000;
    B = 8'b00000000;
    Cin = 0;

    #10;
    A = 8'b00010000;
    B = 8'b00001000;

    #10;
    A = 8'b00001111;
    B = 8'b00001111;

    #10;
    A = 8'b00001001;
    B = 8'b00000101;

    #10;
    A = 8'b00001100;
    B = 8'b00000110;

    #10 $finish;
end

endmodule
