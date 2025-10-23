module randc_example_tb;

  class RandomNumbers;
    randc bit [1:0] a; // cyclic random variable
  endclass

  initial begin
    RandomNumbers obj = new();

    repeat(6) begin
      obj.randomize();
      $display("Cyclic random a = %0b", obj.a);
    end

    #10 $finish;
  end
endmodule
