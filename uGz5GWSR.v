// Testbench for D-Flip-Flop
`timescale 1ns/1ps

module d_flipflop_tb;

    // Inputs
    reg D;
    reg CLK;
    reg RST;
    
    // Output
    wire Q;

    // Instantiate the D-Flip-Flop module
    d_flipflop uut (
        .D(D),
        .CLK(CLK),
        .RST(RST),
        .Q(Q)
    );

    // Clock generation - 10ns period
    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;  // Toggle clock every 5ns (10ns period)
    end

    // Test sequence
    initial begin
        // Initialize signals
        D = 0;
        RST = 0;
        
        // Wait for a bit before starting tests
        #10;
        
        // Test 1: Reset operation
        RST = 1;
        #15;  // Wait for 1.5 clock cycles
        
        // Test 2: Set D=1 and check Q follows after reset
        RST = 0;
        D = 1;
        #20;  // Wait for 2 clock cycles
        
        // Test 3: Change D to 0
        D = 0;
        #20;  // Wait for 2 clock cycles
        
        // Test 4: Change D to 1 again
        D = 1;
        #20;  // Wait for 2 clock cycles
        
        // Test 5: Toggle D at different times
        D = 0;
        #7;   // Wait for less than one full clock cycle
        
        D = 1;
        #13;  // Wait for remainder of clock cycle plus another
        
        D = 0;
        #15;  // Wait for 1.5 clock cycles
        
        // End simulation
        #10;
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time=%0t ns, D=%b, CLK=%b, RST=%b, Q=%b", $time, D, CLK, RST, Q);
    end

endmodule