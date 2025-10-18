// Тестовая плата для D-триггера
module d_flipflop_tb;

    reg clk;
    reg reset;
    reg d;
    wire q;

    // Instantiate the D flip-flop
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end

    // Test sequence
    initial begin
        $display("Time, clk, reset, d, q");
        $monitor("%0t, %b, %b, %b, %b", $time, clk, reset, d, q);

        // Initialize
        reset = 1;
        d = 0;
        #10;

        // Release reset
        reset = 0;
        #10;

        // Test data changes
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
        d = 0;
        #20;

        $finish;
    end

endmodule