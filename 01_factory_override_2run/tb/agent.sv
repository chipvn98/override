import uvm_pkg::*;
`include "uvm_macros.svh"

class my_item extends uvm_sequence_item;
  rand bit [7:0] data;
  `uvm_object_utils(my_item)
  function new(string name="my_item");
    super.new(name);
  endfunction
endclass

class my_sequencer extends uvm_sequencer #(my_item);
  `uvm_component_utils(my_sequencer)
  function new(string name, uvm_component parent);
    super.new(name,parent);
  endfunction
endclass

class my_driver extends uvm_driver #(my_item);
  `uvm_component_utils(my_driver)
  function new(string name, uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    my_item it;
    forever begin
      seq_item_port.get_next_item(it);
      `uvm_info("DRV",
        $sformatf("Driver got data = %0h", it.data),
        UVM_LOW)
      seq_item_port.item_done();
    end
  endtask
endclass

class my_agent extends uvm_agent;
  `uvm_component_utils(my_agent)

  my_sequencer seqr;
  my_driver    drv;

  function new(string name, uvm_component parent);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    seqr = my_sequencer::type_id::create("seqr", this);
    drv  = my_driver   ::type_id::create("drv",  this);
  endfunction

  function void connect_phase(uvm_phase phase);
    drv.seq_item_port.connect(seqr.seq_item_export);
  endfunction
endclass
