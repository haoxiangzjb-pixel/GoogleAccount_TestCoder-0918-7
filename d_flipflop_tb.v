// Testbench for D-Flip-Flop
module d_flipflop_tb;

// Declare signals
reg clk;
reg rst;
reg d;
wire q;
wire q_bar;

// Instantiate the D-Flip-Flop module
d_flipflop uut (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q),
    .q_bar(q_bar)
);

// Generate clock
initial begin
    clk = 0;
    forever #5 clk = ~clk; // Clock period of 10 time units
end

// Test stimulus
initial begin
    // Initialize signals
    rst = 1;
    d = 0;
    
    // Reset the flip-flop
    #10;
    rst = 0;
    
    // Test different input values
    #10 d = 1;      // Set D to 1
    #10 d = 0;      // Set D to 0
    #10 d = 1;      // Set D to 1 again
    #10 d = 0;      // Set D to 0 again
    
    // Test reset functionality
    #10 rst = 1;    // Reset
    #10 rst = 0;    // Release reset
    #10 d = 1;      // Set D to 1 after reset
    
    // End simulation
    #20 $finish;
end

// Monitor outputs
initial begin
    $monitor("Time: %0t | CLK: %b RST: %b D: %b Q: %b Q_BAR: %b", 
             $time, clk, rst, d, q, q_bar);
end

endmodule