module t_ff_async_reset(
    input wire clk,
    input wire reset_n,
    input wire t,
    output reg q
);

always@(negedge clk or negedge reset_n)begin
    if(reset_n==1'b0)begin
        q<=1'b0;
    end
    else begin
        if(t==1'b1)begin
            q<=~q;
        end
    end
end
endmodule