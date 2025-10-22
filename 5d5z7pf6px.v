// Testbench for D Flip-Flop
module dff_testbench;
  
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D flip-flop module
  // Assuming the DFF module is named 'dff' with inputs clk, reset, d and outputs q, q_bar
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle every 5ns to create 10ns period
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
    #20;
    d = 0;
    #20;
    d = 1;
    #20;
    
    // Test reset again
    reset = 1;
    #10;
    reset = 0;
    
    // More tests
    d = 1;
    #20;
    d = 0;
    #20;
    
    // Finish simulation
    #20;
    $display("Simulation finished");
    $finish;
  end
  
  // Monitor signals
  initial begin
    $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_Bar: %b", 
             $time, reset, d, q, q_bar);
  end
  
endmodule