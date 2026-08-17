module coevolang_verilog;
  // The simulator speaks the same response shape as the script engines.
  initial begin
    $display("{\"ok\":true,\"engine\":\"verilog\",\"value\":\"hello\"}");
    $finish;
  end
endmodule
