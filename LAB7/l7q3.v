module jk_ff_sync_reset(
    input wire clk,
    input wire reset_n,
    input wire j,
    input wire k,
    output reg q
);
always@(posedge clk)begin
    if(reset_n==1'b1)begin
        q<=0;
    end

    else begin
        case({j,k})
            2'b00: q<=q;
            2'b01: q<=1'b0;
            2'b10: q<=1'b1;
            2'b11: q<=~q;
        endcase
    end
end
endmodule
