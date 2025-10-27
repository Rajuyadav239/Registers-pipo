class generator;
    transaction t1;
    mailbox g2d;

    function new(mailbox g2d);
        this.g2d=g2d;
    endfunction

    task main();
        t1=new();
        repeat(10)begin
            if(t1.randomize());
            g2d.put(t1);
            t1.dis("gen");
#10;
        end
    endtask
endclass
