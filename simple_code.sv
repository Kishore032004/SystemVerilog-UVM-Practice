//if-else codes
`timescale 1ns / 1ps

module if_else_statements;
logic [3:0] a,b;

    initial begin
        
        a = 4'b1000; b = 4'b1000;
        
        if(a < b)
            $display("b is big");
        
        else if(a == b) 
            $display("both are equal");
        
        else
            $display("a is big");   
    end
endmodule

//case-statements
module case_example;
  logic [1:0] sel;
  logic y;

  initial begin
    sel = 2'b10;

    case (sel)
      2'b00: y = 0;
      2'b01: y = 1;
      2'b10: y = 0;
      2'b11: y = 1;
      default: y = 0;
    endcase

    $display("sel = %b -> y = %b", sel, y);
  end
endmodule

