module hello;
  reg clk = 0;
  always #5 clk = ~clk;          // toggle every 5 time units
  initial begin
    $dumpfile("hello.vcd");
    $dumpvars(0, hello);
    $display("Hello, VectorCore!");
    #50 $finish;
  end
endmodule