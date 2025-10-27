class scoreboard;
        transaction t2,t3;
        mailbox i2s;
        mailbox o2s;

        function new( mailbox i2s,mailbox o2s);
            this.i2s=i2s;
            this.o2s=o2s;
        endfunction


        task main();
            t2=new();
            t3=new();
            forever begin
            i2s.get(t2);
            o2s.get(t3);
                if(t2.q==t3.q)begin
                    $display("p");
                    end else begin
                    $display("f");
                    end
            end
        endtask
endclass
