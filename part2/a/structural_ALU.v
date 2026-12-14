module structural_ALU (
    input  wire signed [15:0] inM,
    input  wire signed [15:0] inN,
    input  wire               inC,
    input  wire        [2:0]  opc,
    output reg signed [15:0] outF,
    output reg               outC
);

    reg signed [15:0] A;
    reg signed [15:0] B;
    reg Cin;
    wire signed [15:0] sum;
    wire Cout;

    wire signed [15:0] AND;
    wire signed [15:0] OR;
    wire signed [15:0] NOT;

    my_adder16 adder_inst (
        .A(A),
        .B(B),
        .Cin(Cin),
        .sum(sum),
        .Cout(Cout)
    );

    assign AND = inM & inN;
    assign OR  = inM | inN;
    assign NOT = ~inM;

    always @(*) begin
        A = inM;
        B = 16'd0;
        Cin = 1'b0;

        case (opc)
            3'b000: begin
                A = inM;
                B = inN;
                Cin = inC;
            end
            3'b001: begin
                A = inM;
                B = (inN >>> 2) + (inN >>> 4);
                Cin = 1'b0;
            end
            3'b010: begin
                A = inM;
                B = 16'd0;
                Cin = 1'b1;
            end
            3'b011: begin
                A = inM;
                B = inM <<< 1;
                Cin = 1'b0;
            end
            default: begin
                A = 16'd0;
                B = 16'd0;
                Cin = 1'b0;
            end
        endcase
    end

    always @(*) begin
        case (opc)
            3'b000:  begin outF = sum;   outC = Cout; end
            3'b001:  begin outF = sum;   outC = Cout; end
            3'b010:  begin outF = sum;   outC = Cout; end
            3'b011:  begin outF = sum;   outC = Cout; end
            3'b100:  begin outF = AND;   outC = 1'b0; end
            3'b101:  begin outF = OR;    outC = 1'b0; end
            3'b110:  begin outF = NOT;   outC = 1'b0; end
            default: begin outF = 16'd0; outC = 1'b0; end
        endcase
    end

endmodule