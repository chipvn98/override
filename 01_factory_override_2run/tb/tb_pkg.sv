package tb_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  `include "agent.sv"

  // ---------------- Base sequence ----------------
  class base_sequence extends uvm_sequence #(my_item);
    `uvm_object_utils(base_sequence)

    function new(string name="base_sequence");
      super.new(name);
    endfunction

    task body();
      my_item it;
      it = my_item::type_id::create("it");
      start_item(it);
      it.data = 8'hAA;
      finish_item(it);
      `uvm_info("BASE_SEQ", "Send AA", UVM_LOW)
    endtask
  endclass

  // ---------------- Derived sequence ----------------
  class derived_sequence extends base_sequence;
    `uvm_object_utils(derived_sequence)

    function new(string name="derived_sequence");
      super.new(name);
    endfunction

    task body();
      my_item it;
      it = my_item::type_id::create("it");
      start_item(it);
      it.data = 8'h55;
      finish_item(it);
      `uvm_info("DERIVED_SEQ", "Send 55 (override)", UVM_LOW)
    endtask
  endclass

  // ---------------- Environment ----------------
  class my_env extends uvm_env;
    `uvm_component_utils(my_env)

    my_agent agent;

    function new(string name, uvm_component parent);
      super.new(name,parent);
    endfunction

    function void build_phase(uvm_phase phase);
      agent = my_agent::type_id::create("agent", this);
    endfunction
  endclass

  // ---------------- Base test ----------------
  class test_base extends uvm_test;
    `uvm_component_utils(test_base)

    my_env env;

    function new(string name, uvm_component parent);
      super.new(name,parent);
    endfunction

    function void build_phase(uvm_phase phase);
      env = my_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
      base_sequence seq;
      phase.raise_objection(this);
      seq = base_sequence::type_id::create("seq");
      seq.start(env.agent.seqr);
      phase.drop_objection(this);
    endtask
  endclass

//  // ---------------- Override test (INSTANCE OVERRIDE – CHUẨN) ----------------
//  class test_override extends test_base;
//    `uvm_component_utils(test_override)
//
//    function new(string name, uvm_component parent);
//      super.new(name,parent);
//    endfunction
//
//    function void build_phase(uvm_phase phase);
//      base_sequence::type_id::set_inst_override(
//        derived_sequence::get_type(),
//        "env.agent.seqr.*"
//      );
//      super.build_phase(phase);
//    endfunction
//  endclass

  	class test_override extends test_base;
  	  `uvm_component_utils(test_override)
  	
  	  function new(string name, uvm_component parent);
  	    super.new(name,parent);
  	  endfunction
  	
  	  function void build_phase(uvm_phase phase);
  	    // GLOBAL override cho sequence (ĐÚNG cho sequence)
  	    base_sequence::type_id::set_type_override(
  	      derived_sequence::get_type()
  	    );
  	    super.build_phase(phase);
  	  endfunction
  	endclass


endpackage
