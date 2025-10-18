// Testbench for D-Flip-Flop
`timescale 1ns/1ps

module tb_d_flipflop;
    
    // Test signals
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;
    
    // Instantiate the D-Flip-Flop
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
        forever #5 clk = ~clk;  // 10ns period
    end
    
    // Test sequence
    initial begin
        $display("Time\tClk\tReset\tD\tQ\tQ_bar");
        $monitor("%0t\t%b\t%b\t%b\t%b\t%b", $time, clk, reset, d, q, q_bar);
        
        // Initialize signals
        reset = 1;
        d = 0;
        #10;
        
        // Release reset
        reset = 0;
        #10;
        
        // Test data input
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        d = 1;
        #20;
        
        // Test reset
        reset = 1;
        #10;
        
        reset = 0;
        d = 1;
        #20;
        
        // Finish simulation
        #20;
        $finish;
    end

endmodule