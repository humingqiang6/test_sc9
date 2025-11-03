// Testbench for Traffic Light Controller
module traffic_light_tb;

    reg clk;
    reg reset;
    wire [2:0] main_light;    // R(2), Y(1), G(0) for main road
    wire [2:0] side_light;    // R(2), Y(1), G(0) for side road
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .side_light(side_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 20ns period (50MHz clock)
    end
    
    // Test sequence
    initial begin
        $display("Time\tMain Light\tSide Light\tState Description");
        $display("----\t----------\t----------\t---------------");
        
        reset = 1;
        #50;
        reset = 0;
        
        // Run simulation for a few cycles to observe state transitions
        #150000000;  // Run for about 3 seconds at 50MHz
        
        $finish;
    end
    
    // Monitor outputs
    always @(posedge clk) begin
        if (!reset) begin
            $display("%0t\t%b\t\t%b\t\t", $time, main_light, side_light);
            
            // Decode and display the light states
            case (main_light)
                3'b100: $write("Main:Red\t\t");
                3'b010: $write("Main:Amber\t");
                3'b001: $write("Main:Green\t");
                default: $write("Main:Unknown\t");
            endcase
            
            case (side_light)
                3'b100: $display("Side:Red");
                3'b010: $display("Side:Amber");
                3'b001: $display("Side:Green");
                default: $display("Side:Unknown");
            endcase
        end
    end

endmodule