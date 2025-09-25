module d_ff_async_reset(
    input wire clk,
    input wire reset,
    input wire d,
    output reg q
);
always @(posedge clk or posedge reset) begin
    if(reset==1'b1)begin
        q<=1'b0;
    end

    else begin
        q<=d;
    end
end
endmodule
