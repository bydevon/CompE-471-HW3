# CompE-471-HW3

**Assignment 3: Dataflow, gate, and structural level modeling in Verilog**

(a) Describe a one-bit full adder at the dataflow level. test the functionality of the full adder using all possible input values.

(b) Use a single testbench to instantiate both the gate-level full-adder (from assignment 1) and the dataflow-level full-adder, and compare their outputs for all possible input combinations.

(c) Describe a one-bit 2-to-1 multiplexer at the dataflow level. The function of the multiplexer is: if Sel = 0, then F = A: otherwise F = B.

(d) Using the full-adder from part (a) and the multiplexer module from part (c), describe a 4-bit adder/subtractor with both carry-out and an overflow output at the structural level. Overflow occuras whe the carry into the sign bit differs from the final carry out. In the structural model, the body of your module description may only include module and gate instantiations.

(e) Describe the above 4-bit adder/subtractor with an overflow output at the dataflow level. In the dataflow model, the body of your module description may only include assign statements: gate-level descriptions or module instantiations are not acceptable.

(f) Write a testbench to compare outputs of your designs from Parts (d) and (e) using the test stimuli A = {4, 7, 8, 3}. B = {9, 8, 9, 4}, and Sel = {1, 0, 1, 0} in binary format. Apply these values to the inputs A, B, and Sel of both modules, and demonstrate the resulting outputs for Sum and Overflow in each case.

(g) Describe a 4-bit adder at the dataflow level using a single assign statement. The adder receives four-bit inputs A and B, along with a one-bit input Cin, and produces a four-bit output Sum and a one-bit carry-out output Cout.

(h) Describe an 8-bit adder at the structural level by instantiating the 4-bit adders described in part (g).

(i) Write a testbench for your design in Part (h). Apply the test stimuli A = {16, 15, 9, 12} and B = {8, 15, 5, 6} in binary format to the inputs A and B, and demonstrate the resulting values of the output sum.
