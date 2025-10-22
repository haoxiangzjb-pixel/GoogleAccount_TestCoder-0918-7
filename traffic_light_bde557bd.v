// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg red_light,
    output reg yellow_light,
    output reg green_light
);

    // Define states for the traffic light
    parameter RED_STATE    = 3'b001;
    parameter GREEN_STATE  = 3'b010;
    parameter YELLOW_STATE = 3'b100;

    // State register
    reg [2:0] current_state, next_state;

    // Counter for timing control
    reg [23:0] counter;  // 24-bit counter for longer timing
    parameter RED_TIME    = 24'd5000000;    // Time for red light (adjust as needed)
    parameter GREEN_TIME  = 24'd3000000;    // Time for green light (adjust as needed)
    parameter YELLOW_TIME = 24'd1000000;    // Time for yellow light (adjust as needed)

    // State register - synchronous reset
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= RED_STATE;
        else
            current_state <= next_state;
    end

    // Counter - increments every clock cycle, resets when reaching max time for current state
    always @(posedge clk or posedge reset) begin
        if (reset)
            counter <= 24'b0;
        else if ((current_state == RED_STATE && counter == RED_TIME-1) ||
                 (current_state == GREEN_STATE && counter == GREEN_TIME-1) ||
                 (current_state == YELLOW_STATE && counter == YELLOW_TIME-1))
            counter <= 24'b0;
        else
            counter <= counter + 1'b1;
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                if (counter == RED_TIME-1)
                    next_state = GREEN_STATE;
                else
                    next_state = RED_STATE;
            end
            GREEN_STATE: begin
                if (counter == GREEN_TIME-1)
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
            end
            YELLOW_STATE: begin
                if (counter == YELLOW_TIME-1)
                    next_state = RED_STATE;
                else
                    next_state = YELLOW_STATE;
            end
            default: next_state = RED_STATE;
        endcase
    end

    // Output logic - set lights based on current state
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
                red_light = 1'b1;  // Default to red for safety
                green_light = 1'b0;
                yellow_light = 1'b0;
            end
        endcase
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_controller;
    reg clk, reset;
    wire red_light, yellow_light, green_light;

    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .red_light(red_light),
        .yellow_light(yellow_light),
        .green_light(green_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end

    // Test sequence
    initial begin
        $dumpfile("traffic_light_controller.vcd");
        $dumpvars(0, tb_traffic_light_controller);
        
        // Initialize
        reset = 1;
        #10;
        reset = 0;
        
        // Run simulation for several cycles
        #100000;
        
        $finish;
    end

endmodule