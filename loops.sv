// for loop

module for_loop_example;
  int i;

  initial begin
    for (i = 0; i < 5; i = i + 1)
      $display("Iteration = %0d", i);
  end
endmodule

//while loop

module while_example;
  int count = 0;

  initial begin
    while (count < 3) begin
      $display("Count = %0d", count);
      count++;
    end
  end
endmodule

//repeat loop

module repeat_example;
  initial begin
    repeat (3)
      $display("Hello, SystemVerilog!");
  end
endmodule


//forever loop

module forever_example;
  logic clk;

  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end
endmodule
