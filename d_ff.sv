// design source

`timescale 1ns / 1ps

module d_ff(
input logic clk,
input logic reset,
input logic d,
output logic q
);

    always_ff @ (posedge clk) begin
        if(reset)
            q <= 0;
        
        else 
            q <= d;
           
    end
endmodule


//tb

`timescale 1ns / 1ps


module d_ff_tb;
logic clk, reset, d;
logic q;

    d_ff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q));
    
    always #5 clk = ~clk;
    
    initial begin
        clk = 0; reset = 0; d = 0;
        
        #10 reset = 1;
        
        d = 0;#10
        d = 1;#10
        d = 0;#10
        d = 1;#10
        #20 $finish;
        
    end
    
    initial begin 
        $monitor("time = 0%t | reset = %b | d = %b", $time, reset, d);
    end
endmodule
