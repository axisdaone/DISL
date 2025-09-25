`include "l7q2.v"
module l7q2_tb;
    reg clk_tb;
    reg reset_n_tb;
    reg t_tb;
    wire q_tb;
    t_ff_async_reset dut(
        .clk(clk_tb),
        .reset_n(reset_n_tb),
        .t(t_tb),
        .q(q_tb)
    
    );
    initial begin
        clk_tb=0;
        forever #5 clk_tb=~clk_tb;
    end
    initial begin
        $dumpfile("l7q2.vcd");
        $dumpvars(0,l7q2_tb);
        t_tb = 1'b1;        // Set T high
        reset_n_tb = 1'b0;  // Apply reset (active low)
        #15;                // Wait. Q should be 0 because of reset.

        // Step 2: De-assert reset and observe toggle on the next negedge clk.
        reset_n_tb = 1'b1;  // Release the reset
        #10;                // Wait. Q should toggle from 0 to 1 on the next falling edge.

        // Step 3: Test the hold state (T=0).
        t_tb = 1'b0;        // Set T low
        #20;                // Wait for two clock cycles. Q should remain 1.

        // Step 4: Toggle the output back to 0.
        t_tb = 1'b1;        // Set T high again
        #10;                // Wait. Q should toggle from 1 to 0 on the next falling edge.

        // Step 5: Test asynchronous reset again while clock is running.
        #10;                // Q will toggle back to 1.
        reset_n_tb = 1'b0;  // Apply reset between clock edges.
        #10;                // Q should go to 0 immediately, not waiting for a clock edge.
        $finish;
    end
endmodule