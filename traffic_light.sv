// design source
`timescale 1ns / 1ps

module traffic_light(
input logic clk, reset,
output logic red, green, yellow
);

    //start-encoding
    
    parameter RED = 2'b00, GREEN = 2'b01, YELLOW = 2'b10;
    logic[1:0] state, next_state;
    
    //next-state logic
    always_comb begin
        case(state)
            RED: next_state = GREEN;
            GREEN: next_state = YELLOW;
            YELLOW: next_state = RED;
            default: next_state = RED;
        endcase
    end
    
    //state-register
    always_ff @ (posedge reset or posedge clk) begin
        if(reset)
            state <= RED;
        else
            state <= next_state;
     end
     
     //output-logic 
     always_comb begin
        case(state)
            RED: begin red = 1; yellow = 0; green = 0; end
            GREEN: begin red = 0; yellow = 0; green = 1; end
            YELLOW: begin red = 0; yellow = 1; green = 0; end
            default: begin red = 1; yellow = 0; green = 0; end
         endcase
     end            
endmodule



//tb

`timescale 1ns / 1ps

module traffic_light_tb;
logic red, green, yellow;
logic clk, reset;

    traffic_light uut (
    .clk(clk),
    .reset(reset),
    .red(red),
    .green(green),
    .yellow(yellow));
    
    always #5 clk = ~clk;
    
    initial begin
        $monitor("time = %0t | RED = %b | GREEN = %b | YELLOW = %b", $time, red, green, yellow);
        
        clk = 0;
        reset = 1;
        #10 reset = 0;
        
        #100 $finish;
        
    end    
endmodule
