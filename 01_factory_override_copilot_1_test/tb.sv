`timescale 1ns/1ps
import uvm_pkg::*;
`include "uvm_macros.svh"

////////////////////////////////////////////////////////////
// Sequence Item
////////////////////////////////////////////////////////////
class my_item extends uvm_sequence_item;
  rand bit [7:0] data;
  `uvm_object_utils(my_item)

  function new(string name="my_item");
    super.new(name);
  endfunction
endclass

////////////////////////////////////////////////////////////
// Sequencer
////////////////////////////////////////////////////////////
class my_sequencer extends uvm_sequencer #(my_item);
  `uvm_component_utils(my_sequencer)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
endclass

////////////////////////////////////////////////////////////
// Base Sequence (test chỉ biết thằng này)
////////////////////////////////////////////////////////////
class base_seq extends uvm_sequence #(my_item);
  `uvm_object_utils(base_seq)

  function new(string name="base_seq");
    super.new(name);
  endfunction

  task pre_body();
    `uvm_info("SEQ",
      $sformatf("start (%s)", get_type_name()),
      UVM_LOW)
  endtask
endclass

////////////////////////////////////////////////////////////
// Sequence A
////////////////////////////////////////////////////////////
class seq_A extends base_seq;
  `uvm_object_utils(seq_A)

  task body();
    my_item req;
    `uvm_info("SEQ_A", "run", UVM_LOW)

    req = my_item::type_id::create("req");
    start_item(req);
    req.randomize();
    finish_item(req);
  endtask
endclass

////////////////////////////////////////////////////////////
// Sequence B
////////////////////////////////////////////////////////////
class seq_B extends base_seq;
  `uvm_object_utils(seq_B)

  task body();
    my_item req;
    `uvm_info("SEQ_B", "run", UVM_LOW)

    req = my_item::type_id::create("req");
    start_item(req);
    req.randomize();
    finish_item(req);
  endtask
endclass

////////////////////////////////////////////////////////////
// Driver
////////////////////////////////////////////////////////////
class my_driver extends uvm_driver #(my_item);
  `uvm_component_utils(my_driver)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    my_item req;
    forever begin
      seq_item_port.get_next_item(req);
      `uvm_info("DRV",
        $sformatf("drive data=0x%0h", req.data),
        UVM_LOW)
      seq_item_port.item_done();
    end
  endtask
endclass

////////////////////////////////////////////////////////////
// Agent
////////////////////////////////////////////////////////////
class my_agent extends uvm_agent;
  `uvm_component_utils(my_agent)

  my_driver    drv;
  my_sequencer seqr;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    drv  = my_driver   ::type_id::create("drv",  this);
    seqr = my_sequencer::type_id::create("seqr", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    drv.seq_item_port.connect(seqr.seq_item_export);
  endfunction
endclass

////////////////////////////////////////////////////////////
// Environment
////////////////////////////////////////////////////////////
class my_env extends uvm_env;
  `uvm_component_utils(my_env)

  my_agent agent;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    agent = my_agent::type_id::create("agent", this);
  endfunction
endclass

////////////////////////////////////////////////////////////
// Test
////////////////////////////////////////////////////////////
class smoke_test extends uvm_test;
  `uvm_component_utils(smoke_test)

  my_env env;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    env = my_env::type_id::create("env", this);
  endfunction

  task run_phase(uvm_phase phase);
    base_seq seq;

    `uvm_info("TEST", "run start", UVM_LOW)
    phase.raise_objection(this);

    seq = base_seq::type_id::create("seq");
    seq.start(env.agent.seqr);

    phase.drop_objection(this);
    `uvm_info("TEST", "run end", UVM_LOW)
  endtask
endclass

////////////////////////////////////////////////////////////
// Top
////////////////////////////////////////////////////////////
module top;
  initial begin
    run_test();
  end
endmodule

