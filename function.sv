module function_example;
  logic [3:0] a, b;
  logic [4:0] sum; // one extra bit for carry

  // Define function
  function logic [4:0] add_two_numbers(input logic [3:0] x, input logic [3:0] y);
    begin
      add_two_numbers = x + y;
    end
  endfunction

  initial begin
    a = 4'd5;
    b = 4'd9;
    sum = add_two_numbers(a, b);  // Call the function
    $display("Sum of %0d and %0d = %0d", a, b, sum);
  end
endmodule
