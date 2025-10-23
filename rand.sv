`timescale 1ns/1ps

module rand_example_tb;

  // Define a class
  class RandomNumbers;
    rand int a;
    rand bit [3:0] b;
  endclass

  initial begin
    // Create an object of the class
    RandomNumbers obj = new();

    // Randomize the object
    if (obj.randomize()) begin
      $display("Random a = %0d, Random b = %0b", obj.a, obj.b);
    end
    else begin
      $display("Randomization failed!");
    end

    #10 $finish;
  end
endmodule
