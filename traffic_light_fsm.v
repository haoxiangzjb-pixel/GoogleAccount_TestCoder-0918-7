// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with 3 states:
// - RED state: Red light on for 50 clock cycles
// - GREEN state: Green light on for 30 clock cycles  
// - YELLOW state: Yellow light on for 10 clock cycles

module traffic_light_fsm (
    input wire clk,        // System clock
    input wire reset,      // Active high reset
    output reg [2:0] lights // 3-bit output: [2] Red, [1] Yellow, [0] Green
);

    // Define states
    parameter RED    = 3'b001;
    parameter GREEN  = 3'b010;
    parameter YELLOW = 3'b100;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Counter for timing control
    reg [5:0] counter;  // 6-bit counter for up to 63 cycles
    
    // State register - updates on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED;
            counter <= 6'd0;
        end
        else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                counter <= 6'd0;  // Reset counter when state changes
            end
            else begin
                counter <= counter + 1;  // Increment counter each cycle
            end
        end
    end
    
    // Next state logic - determines state transitions based on current state and timer
    always @(*) begin
        case (current_state)
            RED: begin
                if (counter == 6'd49)  // 50 cycles (0-49)
                    next_state = GREEN;
                else
                    next_state = RED;
            end
            
            GREEN: begin
                if (counter == 6'd29)  // 30 cycles (0-29)
                    next_state = YELLOW;
                else
                    next_state = GREEN;
            end
            
            YELLOW: begin
                if (counter == 6'd9)   // 10 cycles (0-9)
                    next_state = RED;
                else
                    next_state = YELLOW;
            end
            
            default: next_state = RED;  // Safe default
        endcase
    end
    
    // Output logic - controls which light is on based on current state
    always @(*) begin
        case (current_state)
            RED:    lights = 3'b100;  // Red light on
            GREEN:  lights = 3'b010;  // Green light on
            YELLOW: lights = 3'b001;  // Yellow light on
            default: lights = 3'b100; // Default to red
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Clock generation - 10ns period (100MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    // Test sequence
    initial begin
        $display("Time, Lights (R Y G)");
        $monitor("%0t, %b", $time, lights);
        
        // Initialize
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for 5000ns to see multiple cycles
        #5000;
        
        $finish;
    end
    
endmodule