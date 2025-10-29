// Traffic Light Controller using Finite State Machine
// Designed for a simple traffic light system with pedestrian crossing

module traffic_light_fsm (
    input wire clk,          // System clock
    input wire reset,        // Reset signal
    input wire pedestrian,   // Pedestrian request button
    output reg [2:0] ns_light, // North-South traffic light (R=100, Y=010, G=001)
    output reg [2:0] ew_light  // East-West traffic light (R=100, Y=010, G=001)
);

// Define states for the traffic light FSM
parameter IDLE = 3'b000;
parameter NS_GREEN = 3'b001;
parameter NS_YELLOW = 3'b010;
parameter EW_GREEN = 3'b011;
parameter EW_YELLOW = 3'b100;
parameter PEDESTRIAN = 3'b101;

// Internal signals
reg [2:0] current_state, next_state;
reg [23:0] counter;  // 24-bit counter for timing delays
parameter NS_GREEN_TIME = 24'd5000000;  // 5 seconds at 100MHz clock
parameter YELLOW_TIME = 24'd2000000;    // 2 seconds at 100MHz clock
parameter EW_GREEN_TIME = 24'd5000000;  // 5 seconds at 100MHz clock
parameter PEDESTRIAN_TIME = 24'd7000000; // 7 seconds at 100MHz clock

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        counter <= 24'd0;
    end else begin
        current_state <= next_state;
        if (current_state != next_state) begin
            counter <= 24'd0;  // Reset counter when state changes
        end else begin
            counter <= counter + 24'd1;  // Increment counter
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        IDLE: 
            if (!reset) next_state = NS_GREEN;
            else next_state = IDLE;
        
        NS_GREEN:
            if (counter >= NS_GREEN_TIME || pedestrian) 
                next_state = NS_YELLOW;
            else 
                next_state = NS_GREEN;
        
        NS_YELLOW:
            if (counter >= YELLOW_TIME) 
                next_state = EW_GREEN;
            else 
                next_state = NS_YELLOW;
        
        EW_GREEN:
            if (counter >= EW_GREEN_TIME || pedestrian) 
                next_state = EW_YELLOW;
            else 
                next_state = EW_GREEN;
        
        EW_YELLOW:
            if (counter >= YELLOW_TIME) 
                next_state = NS_GREEN;
            else 
                next_state = EW_YELLOW;
        
        default: next_state = IDLE;
    endcase
end

// Output logic - traffic light control
always @(posedge clk or posedge reset) begin
    if (reset) begin
        ns_light <= 3'b100;  // North-South Red
        ew_light <= 3'b001;  // East-West Green
    end else begin
        case (current_state)
            NS_GREEN: begin
                ns_light <= 3'b001;  // North-South Green
                ew_light <= 3'b100;  // East-West Red
            end
            NS_YELLOW: begin
                ns_light <= 3'b010;  // North-South Yellow
                ew_light <= 3'b100;  // East-West Red
            end
            EW_GREEN: begin
                ns_light <= 3'b100;  // North-South Red
                ew_light <= 3'b001;  // East-West Green
            end
            EW_YELLOW: begin
                ns_light <= 3'b100;  // North-South Red
                ew_light <= 3'b010;  // East-West Yellow
            end
            default: begin
                ns_light <= 3'b100;  // North-South Red
                ew_light <= 3'b001;  // East-West Green
            end
        endcase
    end
end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    reg pedestrian;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .pedestrian(pedestrian),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period (100MHz)
    end
    
    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        pedestrian = 0;
        
        #20;
        reset = 0;
        #100;
        
        // Wait for some cycles to see normal operation
        #60000000; // Wait for multiple cycles
        
        // Test pedestrian button
        pedestrian = 1;
        #10000000; // Hold for a while
        pedestrian = 0;
        
        #60000000; // Continue simulation
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS: %b | EW: %b | State: %s", 
                 $time, ns_light, ew_light, 
                 uut.current_state == uut.IDLE ? "IDLE" :
                 uut.current_state == uut.NS_GREEN ? "NS_GREEN" :
                 uut.current_state == uut.NS_YELLOW ? "NS_YELLOW" :
                 uut.current_state == uut.EW_GREEN ? "EW_GREEN" :
                 uut.current_state == uut.EW_YELLOW ? "EW_YELLOW" : "UNKNOWN");
    end
    
    // Write VCD file for waveform viewing
    initial begin
        $dumpfile("traffic_light_fsm.vcd");
        $dumpvars(0, tb_traffic_light_fsm);
    end
endmodule