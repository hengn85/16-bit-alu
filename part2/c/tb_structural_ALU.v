
module tb_structural_alu;

    reg [15:0] inM;
    reg [15:0] inN;
    reg inC;
    reg [2:0] opc;
    wire [15:0] outF;
    wire outC;

    structural_ALU uut (
        .inM(inM),
        .inN(inN),
        .inC(inC),
        .opc(opc),
        .outF(outF),
        .outC(outC)
    );

    integer i;

    initial begin
        inM = 16'd0;
        inN = 16'd0;
        inC = 1'b0;
        opc = 3'b000;

        #20;

        for (i = 0; i < 8; i = i + 1) begin
            opc = i[2:0];
            
            repeat (1) begin
                inM = $random;
                inN = $random;
                inC = $random & 1'b1;
		#500;
            end
        end

    end

endmodule