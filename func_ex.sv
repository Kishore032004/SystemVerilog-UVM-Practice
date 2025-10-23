module func_ex;
  
  function int add_num(input logic [3:0] a, b);
    begin
      add_num = a + b;
    end
  endfunction
  
  initial begin
    logic [3:0] result;
    
    result = add_num(4'b0001, 4'b1010);
    $display("the add of num = %b", result);
  end
endmodule