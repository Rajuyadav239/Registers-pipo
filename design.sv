module pipo(

        input clk,reset,pi,
        output reg [3:0] q);

always@(posedge clk)begin
    if(!reset)
        q<=0;
        else 
            q<=pi;
end
endmodule
