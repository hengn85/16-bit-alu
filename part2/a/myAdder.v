
module my_adder16 (
    input  wire signed [15:0] A,
    input  wire signed [15:0] B,
    input  wire Cin,
    output wire signed [15:0] sum,
    output wire Cout
);

    assign {Cout, sum} = A + B + Cin;

endmodule