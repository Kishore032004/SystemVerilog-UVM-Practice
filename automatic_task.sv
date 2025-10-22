`timescale 1ns/1ps

module task_comparison;

  // ---------------- Static Task ----------------
  task static_task(input int n);
    int i;
    for (i = 0; i < n; i++)
      $display("Static Task -> i = %0d", i);
  endtask

  // ---------------- Automatic Task ----------------
  task automatic automatic_task(input int n);
    int j; 
    for (j = 0; j < n; j++)
      $display("Automatic Task -> j = %0d", j);
  endtask

  initial begin
    $display("\n--- Static Task Example ---");
    static_task(3); 
    static_task(2); 

    $display("\n--- Automatic Task Example ---");
    automatic_task(3); 
    automatic_task(2); 

    #10 $finish;
  end
endmodule
