`timescale 1ns/1ps

module randc_example_tb;
    
    class my_class;
        randc bit [1:0] a;
        rand bit [1:0] b;
        
    endclass
    
    initial begin
        
        my_class obj = new();
        
        $display("------randc----------");
        repeat(8) begin
            obj.randomize();
            $display("bits = %b", obj.a);
            end
            
        $display("------rand----------");
        repeat(8) begin
            obj.randomize();
            $display("bits = %b", obj.b);
            end
                     
         #10 $finish;
    end 
endmodule
