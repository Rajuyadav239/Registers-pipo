class environment;
    generator gen;
    driver drv;
    ipmonitor ipm;
    opmonitor opm;
    scoreboard scb;

    mailbox g2d;
    mailbox i2s;
    mailbox o2s;

    virtual intf vif;

    function new( virtual intf vif);
        this.vif=vif;

        g2d=new();
        i2s=new();
        o2s=new();

        gen=new(g2d);
        drv=new(g2d,vif);
        ipm=new(i2s,vif);
        opm=new(o2s,vif);
        scb=new(i2s,o2s);


    endfunction

    task run();
        fork
            gen.main();
            drv.main();
            ipm.main();
            opm.main();
            scb.main();
        join
    endtask
endclass
