module ALU_16_op (
        input logic SYS_CLOCK,
        input logic SRST,
        input logic [3:0] Ain,
        input logic [3:0] Bin,
        input logic [3:0] CONTin,
        output logic [3:0] Y
);

    logic [3:0] A, B, ALU_CONT, ALU_out;
    logic Zero, Pos, Neg, GT, LT, EQ, GTS, LTS;

    always_comb begin

            ALU_out = 4'b0000;

            case (ALU_CONT)

                        4'b0000: ALU_out = A + B;
                        4'b0001: ALU_out = A - B;
                        4'b0010: ALU_out = A + 1'b1;
                        4'b0011: ALU_out = A - 1'b1;
                        4'b0100: ALU_out = A << 1;
                        4'b0101: ALU_out = A >> 1;
                        4'b0110: ALU_out = {B[2:0], B[3]};
                        4'b0111: ALU_out = {B[0], B[3:1]};
                        4'b1000: ALU_out = ~A;
                        4'b1001: ALU_out = ~B;
                        4'b1010: ALU_out = A & B;
                        4'b1011: ALU_out = A | B;
                        4'b1100: ALU_out = ~(A & B);
                        4'b1101: ALU_out = ~(A | B);
                        4'b1110: ALU_out = A ^ B;
                        4'b1111: ALU_out = A ~^ B;

                        default: ALU_out = 4'b0000;

                    endcase

    end

    always_comb begin

            {Zero, Pos, Neg, GT, LT, EQ, GTS, LTS} = 8'b0;

            if (ALU_out == 4'b0000)
                        Zero = 1'b1;
            else if ($signed(ALU_out) > 0)
                        Pos = 1'b1;
            else
                        Neg = 1'b1;

            if (A > B)
                        GT = 1'b1;
            else if (A < B)
                        LT = 1'b1;
            else
                        EQ = 1'b1;

            if ($signed(A) > $signed(B))
                        GTS = 1'b1;
            else if ($signed(A) < $signed(B))
                        LTS = 1'b1;

    end

    always_ff @(posedge SYS_CLOCK) begin

            if (SRST) begin
                        A        <= 4'b0000;
                        B        <= 4'b0000;
                        ALU_CONT <= 4'b0000;
                        Y        <= 4'b0000;
                    end

            else begin
                        A        <= Ain;
                        B        <= Bin;
                        ALU_CONT <= CONTin;
                        Y        <= ALU_out;
                    end

    end

endmodule
