// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with three states:
// RED -> GREEN -> YELLOW -> RED (cycling)

module traffic_light_controller (
    input wire clk,          // System clock
    input wire reset,        // Active high reset
    output reg [2:0] lights  // 3-bit output: [2] Red, [1] Yellow, [0] Green
);

    // Define states for the traffic light FSM
    parameter RED_STATE    = 3'b000;
    parameter GREEN_STATE  = 3'b001;
    parameter YELLOW_STATE = 3'b010;

    // Internal state register
    reg [2:0] current_state;
    reg [2:0] next_state;

    // Timer for controlling state duration
    reg [23:0] timer;  // 24-bit timer for longer durations
    parameter RED_TIME    = 24'd5000000;   // Time for red light (5 seconds at 1MHz)
    parameter GREEN_TIME  = 24'd3000000;   // Time for green light (3 seconds at 1MHz)
    parameter YELLOW_TIME = 24'd1000000;   // Time for yellow light (1 second at 1MHz)

    // State register: updates state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            timer <= 24'd0;
        end
        else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                timer <= 24'd0;  // Reset timer when state changes
            end
            else if (timer < 24'hFFFFFF) begin
                timer <= timer + 24'd1;  // Increment timer
            end
        end
    end

    // Next state logic: determines next state based on current state and timer
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                if (timer >= RED_TIME)
                    next_state = GREEN_STATE;
                else
                    next_state = RED_STATE;
            end
            
            GREEN_STATE: begin
                if (timer >= GREEN_TIME)
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
            end
            
            YELLOW_STATE: begin
                if (timer >= YELLOW_TIME)
                    next_state = RED_STATE;
                else
                    next_state = YELLOW_STATE;
            end
            
            default: next_state = RED_STATE;  // Safe default
        endcase
    end

    // Output logic: maps state to light outputs
    always @(*) begin
        case (current_state)
            RED_STATE:    lights = 3'b100;    // Red only
            GREEN_STATE:  lights = 3'b001;    // Green only
            YELLOW_STATE: lights = 3'b010;    // Yellow only
            default:      lights = 3'b100;    // Default to red for safety
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Clock generation (1MHz clock for test)
    initial begin
        clk = 0;
        forever #500 clk = ~clk;  // 1us period = 1MHz
    end
    
    // Test sequence
    initial begin
        $display("Time, Lights (R Y G)");
        $monitor("%0t, %b %b %b", $time, lights[2], lights[1], lights[0]);
        
        reset = 1;
        #1000;
        reset = 0;
        
        // Run simulation for 15 seconds to see multiple cycles
        #15000000;
        $finish;
    end
endmodule