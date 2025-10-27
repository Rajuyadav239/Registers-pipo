class opmonitor;


        transaction t1;
        mailbox o2s;
        virtual intf vif;

        function new(mailbox o2s,virtual intf vif);
            this.o2s=o2s;
            this.vif=vif;
        endfunction


        task main();
            t1=new();

            forever begin
               
               @(posedge vif.clk)

               t1.q<=vif.q;
               o2s.put(t1);

               t1.dis("opmonitor");

            end
        endtask
endclass
