// Traffic Light Controller using Finite State Machine
module traffic_light_controller(
    input wire clk,
    input wire reset,
    output reg red_light,
    output reg yellow_light,
    output reg green_light
);

// Define states for the traffic light
parameter RED_STATE    = 3'b000;
parameter GREEN_STATE  = 3'b001;
parameter YELLOW_STATE = 3'b010;

// State register
reg [2:0] current_state, next_state;

// Counter for timing control
reg [23:0] counter;  // 24-bit counter for longer timing periods
parameter RED_TIME    = 24'd25000000;    // 25 million cycles (about 0.5 seconds at 50MHz)
parameter GREEN_TIME  = 24'd15000000;    // 15 million cycles
parameter YELLOW_TIME = 24'd5000000;     // 5 million cycles

// State register
always @(posedge clk or posedge reset) begin
    if (reset)
        current_state <= RED_STATE;
    else
        current_state <= next_state;
end

// Counter for timing
always @(posedge clk or posedge reset) begin
    if (reset)
        counter <= 24'b0;
    else if (current_state == next_state)  // Stay in same state, increment counter
        counter <= counter + 1'b1;
    else
        counter <= 24'b0;  // Reset counter when state changes
end

// Next state logic
always @(*) begin
    case (current_state)
        RED_STATE: begin
            if (counter >= RED_TIME)
                next_state = GREEN_STATE;
            else
                next_state = RED_STATE;
        end
        
        GREEN_STATE: begin
            if (counter >= GREEN_TIME)
                next_state = YELLOW_STATE;
            else
                next_state = GREEN_STATE;
        end
        
        YELLOW_STATE: begin
            if (counter >= YELLOW_TIME)
                next_state = RED_STATE;
            else
                next_state = YELLOW_STATE;
        end
        
        default: next_state = RED_STATE;
    endcase
end

// Output logic - assign light values based on current state
always @(*) begin
    case (current_state)
        RED_STATE: begin
            red_light = 1'b1;
            green_light = 1'b0;
            yellow_light = 1'b0;
        end
        
        GREEN_STATE: begin
            red_light = 1'b0;
            green_light = 1'b1;
            yellow_light = 1'b0;
        end
        
        YELLOW_STATE: begin
            red_light = 1'b0;
            green_light = 1'b0;
            yellow_light = 1'b1;
        end
        
        default: begin
            red_light = 1'b1;   // Default to red for safety
            green_light = 1'b0;
            yellow_light = 1'b0;
        end
    endcase
end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire red_light, yellow_light, green_light;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .red_light(red_light),
        .yellow_light(yellow_light),
        .green_light(green_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period (50MHz equivalent)
    end
    
    // Initialize and run test
    initial begin
        $display("Time, Red, Yellow, Green");
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        #50000;
        
        // Display state at different times
        $monitor("%0t: Red=%b, Yellow=%b, Green=%b", $time, red_light, yellow_light, green_light);
        
        #100000;
        $finish;
    end
    
endmodule