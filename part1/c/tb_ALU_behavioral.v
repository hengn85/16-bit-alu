
module tb_ALU_behavioral;

    reg signed [15:0] inM;
    reg signed [15:0] inN;
    reg inC;
    reg [2:0] opc;
    wire signed [15:0] outF;

    ALU_behavioral ALUB (.inM(inM),
                        .inN(inN),
                        .inC(inC),
                        .opc(opc),
                        .outF(outF)
                        );

    initial begin
        inM = 16'b0;
        inN = 16'b0;
        inC = 1'b0;
        opc = 3'b0;

        repeat (5) begin
            #500;
            inM = $random;
            inN = $random;
            inC = $random;
            opc = $random;

        end

    end

endmodule
