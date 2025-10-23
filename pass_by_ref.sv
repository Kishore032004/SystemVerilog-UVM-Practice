module ref_example;

  // Task using pass-by-value (default)
  task pass_by_value(input int a);
    a = a + 5;
    $display("Inside task (value): a = %0d", a);
  endtask

  // Task using pass-by-reference
  task pass_by_ref(ref int b);
    b = b + 5;
    $display("Inside task (ref): b = %0d", b);
  endtask

  initial begin
    int x = 10;
    int y = 10;

    $display("Before tasks: x = %0d, y = %0d", x, y);

    pass_by_value(x); // copy passed
    pass_by_ref(y);   // reference passed

    $display("After tasks:  x = %0d, y = %0d", x, y);
  end
endmodule
