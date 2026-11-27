
module Tb_16_alu_op;

    logic [3:0] Ain, Bin, CONTin;
    logic SYS_CLOCK;
    logic SRST;
    logic [3:0] Y;
    logic [3:0] expected_Y;

    integer i;

    ALU_16_op DUT(
            .Ain(Ain),
            .Bin(Bin),
            .CONTin(CONTin),
            .SYS_CLOCK(SYS_CLOCK),
            .SRST(SRST),
            .Y(Y)
    );

    initial begin
            SYS_CLOCK = 1'b0;
            forever #2.5 SYS_CLOCK = ~SYS_CLOCK;
    end

    initial begin

            SRST = 1'b1;
            Ain = 4'b0001;
            Bin = 4'b1100;
            CONTin = 4'b0010;

            repeat(2) @(posedge SYS_CLOCK);
            @(negedge SYS_CLOCK);
            SRST = 1'b0;

            $display("Ain=%b Bin=%b CONTin=%b", Ain, Bin, CONTin);

            for(i=0; i<20; i=i+1) begin

                        if(i != 0) begin

                                        @(negedge SYS_CLOCK);

                                        fork
                                                            begin
                                                                                    Ain = $urandom_range(0,15);
                                                                                end

                                                            begin
                                                                                    Bin = $urandom_range(0,15);
                                                                                end

                                                            begin
                                                                                    CONTin = $urandom_range(0,15);
                                                                                end
                                                        join

                                    end

                        case (CONTin)

                                        4'b0000: expected_Y = Ain + Bin;
                                        4'b0001: expected_Y = Ain - Bin;
                                        4'b0010: expected_Y = Ain + 1'b1;
                                        4'b0011: expected_Y = Ain - 1'b1;
                                        4'b0100: expected_Y = Ain << 1;
                                        4'b0101: expected_Y = Ain >> 1;
                                        4'b0110: expected_Y = {Bin[2:0], Bin[3]};
                                        4'b0111: expected_Y = {Bin[0], Bin[3:1]};
                                        4'b1000: expected_Y = ~Ain;
                                        4'b1001: expected_Y = ~Bin;
                                        4'b1010: expected_Y = Ain & Bin;
                                        4'b1011: expected_Y = Ain | Bin;
                                        4'b1100: expected_Y = ~(Ain & Bin);
                                        4'b1101: expected_Y = ~(Ain | Bin);
                                        4'b1110: expected_Y = Ain ^ Bin;
                                        4'b1111: expected_Y = Ain ~^ Bin;

                                        default: expected_Y = 4'b0000;

                                    endcase

                        @(posedge SYS_CLOCK);
                        @(posedge SYS_CLOCK);
                        #1;

                        if (expected_Y !== Y)
                                        $error("Result didn't match! Expected=%b Actual=%b", expected_Y, Y);

                        else
                                        $display("Ain=%b Bin=%b CONTin=%b Expected=%b Y=%b",
                                                                 Ain, Bin, CONTin, expected_Y, Y);

                    end

            $finish;

    end

    initial begin

            $monitor("TIME=%0t SYS_CLOCK=%b SRST=%b Ain=%b Bin=%b CONTin=%b Y=%b",
                             $time, SYS_CLOCK, SRST, Ain, Bin, CONTin, Y);

    end

endmodule

