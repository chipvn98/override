module top;
  import uvm_pkg::*;
  import tb_pkg::*;
  `include "uvm_macros.svh"

  initial begin
    run_test(); // test chọn bằng +UVM_TESTNAME
  end
endmodule
