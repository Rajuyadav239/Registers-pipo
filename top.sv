module top;

    bit clk,reset;

    intf intff(clk,reset);

    test tst(intff);


    pipo utt(
        .clk(clk),
        .reset(reset),
        .pi(intff.pi));

    always #5 clk=~clk;

    initial begin
        reset=0;
         #2;
         reset=1;
    end
endmodule
