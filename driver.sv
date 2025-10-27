class driver;


        transaction t1;
        mailbox g2d;
        virtual intf vif;

        function new(mailbox g2d, virtual intf vif);
            this.g2d=g2d;
            this.vif=vif;
        endfunction


        task main();
            t1=new();
            forever begin
                g2d.get(t1);
               @(posedge vif.clk)
               vif.pi=t1.pi;
               t1.dis("driver");
            end
        endtask
endclass
