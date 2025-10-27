program test(intf intff);
    environment env;
    initial begin
        env=new(intff);
        env.run();

    end

    initial #100 $finish;
endprogram
