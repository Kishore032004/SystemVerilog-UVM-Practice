`timescale 1ns / 1ps

module task_practice;
  logic [3:0] count;

    task display_count (input logic [3:0] c);
        begin
            $display("time = %0t | count = %d ", $time, c);
        end
     endtask
     
     initial begin
     
     for(count = 0; count < 4; count++)begin
            display_count(count); 
            #5;       
        end
     end
endmodule