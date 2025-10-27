class cov;
    transaction t1;

    covergroup cvp;
            pi:coverpoint t1.pi;
            q:coverpoint t1.q;
    endgroup


    function new();
        t1=new();
        cvp=new();
    endfunction
    
endclass
