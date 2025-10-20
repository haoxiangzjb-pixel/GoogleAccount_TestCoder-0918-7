// Testbench for D Flip-Flop
module test_d_flipflop;

// Inputs
reg clk;
reg reset;
reg d;

// Outputs
wire q;
wire q_bar;

// Instantiate the D Flip-Flop module
d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Clock period of 10 time units
end

// Test stimulus
initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input values
    #10 d = 1;
    #10 d = 0;
    #10 d = 1;
    #10 d = 0;
    
    // Test reset again
    #10 reset = 1;
    #10 reset = 0;
    #10 d = 1;
    
    // Finish simulation
    #20 $finish;
end

// Monitor outputs
initial begin
    $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_Bar: %b", $time, reset, d, q, q_bar);
end

endmodule