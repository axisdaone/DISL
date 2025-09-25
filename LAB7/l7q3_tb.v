`include "l7q3.v"
module l7q3_tb;
    reg clk_tb;
    reg reset_n_tb;
    reg j_tb;
    reg k_tb;
    wire q_tb;

    jk_ff_sync_reset dut(
        .clk(clk_tb),
        .reset_n(reset_n_tb),
        .j(j_tb),
        .k(k_tb),
        .q(q_tb)
    );
    initial begin
    clk_tb = 0;
    forever #5 clk_tb = ~clk_tb;
    end

    initial begin 
        $dumpfile("l7q3.vcd");
        $dumpvars(0,l7q3_tb);
        reset_n_tb = 1'b1; j_tb = 1'b1; k_tb = 1'b1; // Apply reset, J/K are high
    #10; // Wait for one full clock cycle. Q should become 0 on the posedge.

    // Step 2: De-assert reset and test the TOGGLE state (J=1, K=1).
    reset_n_tb = 1'b0; j_tb = 1'b1; k_tb = 1'b1;
    #20; // Wait for two clock cycles. Q should toggle from 0->1, then 1->0.

    // Step 3: Test the SET state (J=1, K=0).
    j_tb = 1'b1; k_tb = 1'b0;
    #10; // Q is 0 from the previous step, should be set to 1.
    #10; // Q is 1, should stay 1 (set).

    // Step 4: Test the RESET state (J=0, K=1).
    j_tb = 1'b0; k_tb = 1'b1;
    #10; // Q is 1, should be reset to 0.
    #10; // Q is 0, should stay 0 (reset).

    // Step 5: Test the HOLD state (J=0, K=0).
    j_tb = 1'b0; k_tb = 1'b0;
    #20; // Q is 0, should hold at 0 for two cycles.

    // Step 6: Crucial test to demonstrate SYNCHRONOUS nature of the reset.
    j_tb = 1'b1; k_tb = 1'b0; // Setup to SET q=1
    #10; // Q becomes 1 on the clock edge.
    reset_n_tb = 1'b1; // Apply reset BETWEEN clock edges.
    #5;  // Wait. Q remains 1 because there has been no clock edge yet.
    #5;  // Now the positive clock edge arrives. Q is finally forced to 0.
    $finish;
    end
    endmodule
