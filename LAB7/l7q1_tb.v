`include "l7q1.v"
module l7q1_tb;
    reg clk_tb;
    reg reset_tb;
    reg d_tb;
    wire q_tb;
    d_ff_async_reset dut(
        .clk(clk_tb),
        .reset(reset_tb),
        .d(d_tb),
        .q(q_tb)
    );
    initial begin
        clk_tb=0;
        forever #5 clk_tb=~clk_tb;
    end
    initial begin
        $dumpfile("l7q1.vcd");
        $dumpvars(0,l7q1_tb);
        
        d_tb = 1'b1;     // Set D high
        reset_tb = 1'b1; // Apply reset
        #15;             // Wait. Q should be 0 because of reset.

        // Step 2: De-assert reset and observe normal operation.
        reset_tb = 1'b0; // Release the reset
        #10;             // Wait. Q should update to D (1) on the next posedge clk.

        // Step 3: Change D and observe update on the next clock edge.
        d_tb = 1'b0;
        #10;             // Wait. Q should update to D (0) on the next posedge clk.

        // Step 4: Change D between clock edges to show it holds state.
        d_tb = 1'b1;
        #5;              // D changes, but not on a clock edge.
        d_tb = 1'b0;
        #5;              // Q should not have changed, and will update to 0 on the next edge.

        // Step 5: Test asynchronous reset again while clock is running.
        d_tb = 1'b1;
        #12;             // Wait for Q to become 1.
        reset_tb = 1'b1; // Apply reset between clock edges.
        #10;             // Q should go to 0 immediately, not waiting for a clock edge.
        $finish;
    end
endmodule