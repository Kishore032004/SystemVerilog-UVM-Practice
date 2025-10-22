`timescale 1ns / 1ps

module signed_unsigned_excample;

logic [3:0] a = 4'b1111;
logic [3:0] b = 4'b0001;

logic signed [3:0] x = 4'b1111;
logic signed [3:0] y = 4'b0010;

initial begin 

$display("----------unsigned----------");
$display("a = %d | b = %d", a,b);
$display("a + b = %d", a+b);

$display("----------signed----------");
$display("x = %d | y = %d", x,y);
$display("x + y = %d", x+ y);

end

endmodule
