// Testbench for D Flip-Flop
module d_flipflop_tb;
  
  // Input and output declarations
  reg clk;
  reg reset;
  reg d;
  wire q;
  wire q_bar;
  
  // Instantiate the D Flip-Flop module
  // Note: Assuming a D flip-flop module with clock, reset, d input, and q/q_bar outputs
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10 time units period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5 time units to get 10 time unit period
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input combinations
    #10;
    d = 1;
    #10;
    d = 0;
    #10;
    d = 1;
    #10;
    d = 0;
    #10;
    
    // Apply reset again
    reset = 1;
    #10;
    reset = 0;
    
    // Continue testing with different inputs
    d = 1;
    #20;
    d = 0;
    #20;
    
    // Finish simulation
    #20;
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_bar: %b", 
             $time, reset, d, q, q_bar);
  end

endmodule