// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with 4 states:
// - RED_NS (Red North-South, Green East-West)
// - YELLOW_NS (Yellow North-South, Red East-West)
// - RED_EW (Red East-West, Green North-South)
// - YELLOW_EW (Yellow East-West, Red North-South)

module traffic_light_fsm (
    input clk,
    input reset,
    output reg [2:0] ns_light,  // North-South light: [2]=Red, [1]=Yellow, [0]=Green
    output reg [2:0] ew_light   // East-West light: [2]=Red, [1]=Yellow, [0]=Green
);

    // Define states
    parameter RED_NS_GREEN_EW = 3'b000,      // North-South Red, East-West Green
              RED_NS_YELLOW_EW = 3'b001,     // North-South Red, East-West Yellow
              RED_EW_GREEN_NS = 3'b010,      // East-West Red, North-South Green
              RED_EW_YELLOW_NS = 3'b011;     // East-West Red, North-South Yellow

    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for controlling light duration
    reg [23:0] timer;  // 24-bit timer for longer duration
    parameter RED_NS_TIME = 24'd25000000,     // 25 million cycles for RED_NS_GREEN_EW (approx 500ms at 50MHz)
              YELLOW_NS_TIME = 24'd5000000,   // 5 million cycles for RED_NS_YELLOW_EW (approx 100ms at 50MHz)
              RED_EW_TIME = 24'd25000000,     // 25 million cycles for RED_EW_GREEN_NS (approx 500ms at 50MHz)
              YELLOW_EW_TIME = 24'd5000000;   // 5 million cycles for RED_EW_YELLOW_NS (approx 100ms at 50MHz)

    // State register - updates state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= RED_NS_GREEN_EW;
        else
            current_state <= next_state;
    end

    // Timer - counts clock cycles and resets when state changes
    always @(posedge clk or posedge reset) begin
        if (reset)
            timer <= 24'b0;
        else if (current_state != next_state)  // State changed
            timer <= 24'b0;
        else
            timer <= timer + 1;
    end

    // Next state logic - determines next state based on current state and timer
    always @(*) begin
        case (current_state)
            RED_NS_GREEN_EW: begin
                if (timer >= RED_NS_TIME)
                    next_state = RED_NS_YELLOW_EW;  // RED_NS_GREEN_EW to RED_NS_YELLOW_EW transition
                else
                    next_state = RED_NS_GREEN_EW;
            end
            RED_NS_YELLOW_EW: begin
                if (timer >= YELLOW_NS_TIME)
                    next_state = RED_EW_GREEN_NS;
                else
                    next_state = RED_NS_YELLOW_EW;
            end
            RED_EW_GREEN_NS: begin
                if (timer >= RED_EW_TIME)
                    next_state = RED_EW_YELLOW_NS;
                else
                    next_state = RED_EW_GREEN_NS;
            end
            RED_EW_YELLOW_NS: begin
                if (timer >= YELLOW_EW_TIME)
                    next_state = RED_NS_GREEN_EW;
                else
                    next_state = RED_EW_YELLOW_NS;
            end
            default: next_state = RED_NS_GREEN_EW;
        endcase
    end

    // Output logic - sets light outputs based on current state
    always @(*) begin
        case (current_state)
            RED_NS_GREEN_EW: begin  // North-South Red, East-West Green
                ns_light = 3'b100;  // Red
                ew_light = 3'b001;  // Green
            end
            RED_NS_YELLOW_EW: begin  // North-South Red, East-West Yellow
                ns_light = 3'b100;  // Red
                ew_light = 3'b010;  // Yellow
            end
            RED_EW_GREEN_NS: begin  // East-West Red, North-South Green
                ns_light = 3'b001;  // Green
                ew_light = 3'b100;  // Red
            end
            RED_EW_YELLOW_NS: begin  // East-West Red, North-South Yellow
                ns_light = 3'b010;  // Yellow
                ew_light = 3'b100;  // Red
            end
            default: begin
                ns_light = 3'b100;  // Default to Red
                ew_light = 3'b100;  // Default to Red
            end
        endcase
    end

endmodule