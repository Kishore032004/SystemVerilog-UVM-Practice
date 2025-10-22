//deisgn 
module t_ff (
    input logic clk,
    input logic t,
    output logic q
);
    always_ff @(posedge clk) begin
        if (t)
            q <= ~q;   // Toggle when T=1
        else
            q <= q;    // Hold when T=0
    end
endmodule


//tb
module tb_t_ff;
    logic clk, t;
    logic q;

    t_ff uut (.clk(clk), .t(t), .q(q));

    always #5 clk = ~clk;
    

    initial begin
        clk = 0; t = 0;
        #10 t = 1;
        #10 t = 0;
        #10 t = 1;
        #10 t = 1;
        #10 t = 0;
        #20 $finish;
    end
endmodule