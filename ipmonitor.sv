class ipmonitor;


        transaction t1;
        mailbox i2s;
        virtual intf vif;
        cov cov1;

        function new(mailbox i2s, virtual intf vif);
            this.i2s=i2s;
            this.vif=vif;
            cov1=new();
        endfunction


        task main();
            t1=new();
            forever begin
                
               @(posedge vif.clk)
               @(vif.pi);
               t1.pi=vif.pi;
               bfm();
               i2s.put(t1);

               t1.dis("ipmonitor");
               cov1.t1=t1;
               cov1.cvp.sample();
            end
        endtask

        task bfm();
             if(!vif.reset)begin
        t1.q<=0;
       end else begin
            t1.q<=vif.pi;
end

        endtask
endclass

