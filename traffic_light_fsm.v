// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with 4 states:
// - RED (for main road)
// - GREEN (for main road) 
// - YELLOW (for main road)
// - RED2 (for cross road)

module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] main_light,    // 3-bit output: [2] Red, [1] Yellow, [0] Green
    output reg [2:0] cross_light    // 3-bit output: [2] Red, [1] Yellow, [0] Green
);

    // Define states
    parameter RED      = 3'b001;
    parameter GREEN    = 3'b010;
    parameter YELLOW   = 3'b100;
    parameter RED2     = 3'b101;

    // Internal state register
    reg [2:0] current_state, next_state;

    // Counter for timing control
    reg [23:0] counter;  // 24-bit counter for longer timing periods
    parameter T_RED     = 24'd5000000;  // Time for red light (5 seconds at 1MHz clock)
    parameter T_GREEN   = 24'd3000000;  // Time for green light (3 seconds)
    parameter T_YELLOW  = 24'd1000000;  // Time for yellow light (1 second)
    parameter T_RED2    = 24'd2000000;  // Time for cross road red (2 seconds)

    // State register - updates on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED;
            counter <= 24'b0;
        end else begin
            current_state <= next_state;
            if ((current_state == RED && counter == T_RED-1) ||
                (current_state == GREEN && counter == T_GREEN-1) ||
                (current_state == YELLOW && counter == T_YELLOW-1) ||
                (current_state == RED2 && counter == T_RED2-1)) begin
                counter <= 0;
            end else begin
                counter <= counter + 1;
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            RED: begin
                if (counter == T_RED-1)
                    next_state = GREEN;
                else
                    next_state = RED;
            end
            GREEN: begin
                if (counter == T_GREEN-1)
                    next_state = YELLOW;
                else
                    next_state = GREEN;
            end
            YELLOW: begin
                if (counter == T_YELLOW-1)
                    next_state = RED2;
                else
                    next_state = YELLOW;
            end
            RED2: begin
                if (counter == T_RED2-1)
                    next_state = RED;
                else
                    next_state = RED2;
            end
            default: next_state = RED;
        endcase
    end

    // Output logic - set light values based on current state
    always @(*) begin
        case (current_state)
            RED: begin
                main_light = 3'b100;   // Main road red (bit 2)
                cross_light = 3'b001;  // Cross road green (bit 0)
            end
            GREEN: begin
                main_light = 3'b001;   // Main road green (bit 0)
                cross_light = 3'b100;  // Cross road red (bit 2)
            end
            YELLOW: begin
                main_light = 3'b010;   // Main road yellow (bit 1)
                cross_light = 3'b100;  // Cross road red (bit 2)
            end
            RED2: begin
                main_light = 3'b100;   // Main road red (bit 2)
                cross_light = 3'b010;  // Cross road yellow (bit 1)
            end
            default: begin
                main_light = 3'b100;   // Default to main road red
                cross_light = 3'b001;  // Default to cross road green
            end
        endcase
    end

endmodule

// Testbench module for simulation
module traffic_light_tb;
    reg clk;
    reg reset;
    wire [2:0] main_light;
    wire [2:0] cross_light;

    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .cross_light(cross_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period (100MHz)
    end

    // Test sequence
    initial begin
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a few cycles to observe state transitions
        #50000000;  // Run for 50 million cycles to see multiple state transitions
        
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Main Light: %b | Cross Light: %b | State: %s", 
                 $time, main_light, cross_light, 
                 uut.current_state == uut.RED ? "RED" : 
                 uut.current_state == uut.GREEN ? "GREEN" : 
                 uut.current_state == uut.YELLOW ? "YELLOW" : "RED2");
    end
endmodule