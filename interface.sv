interface intf(input clk,reset);
        logic pi,q;


        property q_check;

            @(posedge clk)
            q<=pi;
        endproperty

        label:assert property(q_check);
endinterface
