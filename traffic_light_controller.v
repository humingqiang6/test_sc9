// Traffic Light Controller using Finite State Machine
// States: Red, Red-Amber, Green, Amber
// Outputs: Red, Yellow, Green lights for main road and side road

module traffic_light_controller (
    input clk,
    input reset,
    output reg [2:0] main_light,    // R(2), Y(1), G(0) for main road
    output reg [2:0] side_light     // R(2), Y(1), G(0) for side road
);

    // Define states
    parameter IDLE = 3'b000;
    parameter MAIN_GREEN = 3'b001;
    parameter MAIN_AMBER = 3'b010;
    parameter SIDE_GREEN = 3'b011;
    parameter SIDE_AMBER = 3'b100;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for controlling state duration
    reg [23:0] timer;  // 24-bit timer for longer periods
    parameter MAIN_GREEN_TIME = 24'd50000000;  // 50 million cycles (~1 sec at 50MHz)
    parameter AMBER_TIME = 24'd10000000;       // 10 million cycles (~0.2 sec at 50MHz)
    parameter SIDE_GREEN_TIME = 24'd50000000;  // 50 million cycles (~1 sec at 50MHz)
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            timer <= 24'd0;
        end
        else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                timer <= 24'd0;  // Reset timer when changing state
            end
            else begin
                timer <= timer + 24'd1;  // Increment timer
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: 
                if (timer >= 24'd100)  // Brief delay in idle
                    next_state = MAIN_GREEN;
                else
                    next_state = IDLE;
                    
            MAIN_GREEN:
                if (timer >= MAIN_GREEN_TIME)
                    next_state = MAIN_AMBER;
                else
                    next_state = MAIN_GREEN;
                    
            MAIN_AMBER:
                if (timer >= AMBER_TIME)
                    next_state = SIDE_GREEN;
                else
                    next_state = MAIN_AMBER;
                    
            SIDE_GREEN:
                if (timer >= SIDE_GREEN_TIME)
                    next_state = SIDE_AMBER;
                else
                    next_state = SIDE_GREEN;
                    
            SIDE_AMBER:
                if (timer >= AMBER_TIME)
                    next_state = MAIN_GREEN;  // Cycle back to main green
                else
                    next_state = SIDE_AMBER;
                    
            default:
                next_state = IDLE;
        endcase
    end
    
    // Output logic - light control
    always @(*) begin
        case (current_state)
            IDLE: begin
                main_light = 3'b100;  // Main: Red
                side_light = 3'b100;  // Side: Red
            end
            
            MAIN_GREEN: begin
                main_light = 3'b001;  // Main: Green
                side_light = 3'b100;  // Side: Red
            end
            
            MAIN_AMBER: begin
                main_light = 3'b010;  // Main: Amber/Yellow
                side_light = 3'b100;  // Side: Red
            end
            
            SIDE_GREEN: begin
                main_light = 3'b100;  // Main: Red
                side_light = 3'b001;  // Side: Green
            end
            
            SIDE_AMBER: begin
                main_light = 3'b100;  // Main: Red
                side_light = 3'b010;  // Side: Amber/Yellow
            end
            
            default: begin
                main_light = 3'b100;  // Main: Red
                side_light = 3'b100;  // Side: Red
            end
        endcase
    end
    
endmodule