class transaction;
    rand bit pi;
        bit q;

        function void dis(input string msg);
            $display("%s:pi=%0d,q=%0d",msg,pi,q);
        endfunction
endclass
