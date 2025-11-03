// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with 4 states:
// - RED only for main road
// - RED + YELLOW for transition from red to green
// - GREEN for main road
// - YELLOW for transition from green to red

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // Reset signal (active high)
    output reg [2:0] main_light,  // Main road light: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] side_light   // Side road light: [2]Red, [1]Yellow, [0]Green
);

    // Define states for the traffic light FSM
    typedef enum logic [1:0] {
        RED_STATE     = 2'b00,  // Main road red, side road green
        RED_YELLOW_STATE = 2'b01,  // Main road red, side road yellow (transition to red)
        GREEN_STATE   = 2'b10,  // Main road green, side road red
        YELLOW_STATE  = 2'b11   // Main road yellow (transition to red), side road red
    } state_t;

    state_t current_state, next_state;

    // Counter for timing control (assuming 1Hz clock for simplicity)
    reg [23:0] counter;  // 24-bit counter for longer timing periods
    parameter RED_TIME = 24'd5000000;      // Time for red light (5 seconds at 1MHz clock)
    parameter GREEN_TIME = 24'd3000000;    // Time for green light (3 seconds at 1MHz clock)
    parameter YELLOW_TIME = 24'd2000000;   // Time for yellow light (2 seconds at 1MHz clock)
    parameter RED_YELLOW_TIME = 24'd1000000; // Time for red+yellow (1 second at 1MHz clock)

    // State register - updates state on clock edge
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            counter <= 24'd0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                counter <= 24'd0;  // Reset counter when changing states
            end else begin
                counter <= counter + 1;  // Increment counter each cycle
            end
        end
    end

    // Next state logic - determines next state based on current state and timer
    always_comb begin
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
            
            default: begin  // RED_YELLOW_STATE (though not used in this simple version)
                next_state = RED_STATE;
            end
        endcase
    end

    // Output logic - sets the traffic light outputs based on current state
    always_comb begin
        // Default: all lights off
        main_light = 3'b000;
        side_light = 3'b000;
        
        case (current_state)
            RED_STATE: begin
                // Main road red, side road green
                main_light = 3'b100;  // Main: Red ON
                side_light = 3'b001;  // Side: Green ON
            end
            
            GREEN_STATE: begin
                // Main road green, side road red
                main_light = 3'b001;  // Main: Green ON
                side_light = 3'b100;  // Side: Red ON
            end
            
            YELLOW_STATE: begin
                // Main road yellow, side road red (transition state)
                main_light = 3'b010;  // Main: Yellow ON
                side_light = 3'b100;  // Side: Red ON
            end
            
            RED_YELLOW_STATE: begin
                // Main road red, side road yellow (transition state)
                main_light = 3'b100;  // Main: Red ON
                side_light = 3'b010;  // Side: Yellow ON
            end
        endcase
    end

endmodule

// Testbench for traffic light FSM
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] main_light;
    wire [2:0] side_light;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .side_light(side_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period (100MHz for simulation)
    end
    
    // Test sequence
    initial begin
        $display("Time, Main Light (R Y G), Side Light (R Y G)");
        $monitor("%0t, %b %b %b, %b %b %b", 
                 $time, 
                 main_light[2], main_light[1], main_light[0],
                 side_light[2], side_light[1], side_light[0]);
        
        // Initialize
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a few cycles to observe state transitions
        #1000;
        
        $finish;
    end
    
endmodule