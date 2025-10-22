//design source

`timescale 1ns / 1ps

module sr_ff(
input logic s,r,clk,
output logic q
);

    always_ff @(posedge clk) begin
        case({s,r})
            2'b00: q <= q;
            2'b01: q <= 0;
            2'b10: q <= 1;
            2'b11: q <= 1'bx;
        endcase
    end
endmodule


// tb

`timescale 1ns / 1ps


module sr_ff_tb;
logic s,r,clk;
logic q;

    sr_ff uut (
    .clk(clk),
    .s(s),
    .r(r),
    .q(q));
    always #5 clk = ~clk;
    
    initial begin 
        s = 0; r = 0; clk = 0;
        
        $monitor("time = 0%t | s = %b | r = %b | q = %b", $time, s, r,q);    clk = 0; s = 0; r = 0;
        #10 s = 0; r = 0; //hold
        #10 s = 0; r = 1; // reset
        #10 s = 1; r = 0; //set
        #10 s = 1; r = 1; // invlaid
        #10 s = 0; r = 0; // hold
        #20 $finish;        
             
        
    end             
endmodule
