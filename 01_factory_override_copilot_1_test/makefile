# ==================================================
# Tool setup
# ==================================================
VSIM = vsim
VLOG = vlog

TOP = top
TB  = tb.sv

# ==================================================
# Default
# ==================================================
all: run

# ==================================================
# Compile
# ==================================================
compile:
	vlib work
	$(VLOG) -sv $(TB)

# ==================================================
# Run default (base_seq)
# ==================================================
run: compile
	$(VSIM) -c $(TOP) \
		+UVM_TESTNAME=smoke_test \
		+UVM_VERBOSITY=UVM_LOW \
		-do "run -all; quit"

# ==================================================
# Override base_seq -> seq_A
# ==================================================
seqA: compile
	$(VSIM) -c $(TOP) \
		+UVM_TESTNAME=smoke_test \
		+uvm_set_type_override=base_seq,seq_A \
		-do "run -all; quit"

# ==================================================
# Override base_seq -> seq_B
# ==================================================
seqB: compile
	$(VSIM) -c $(TOP) \
		+UVM_TESTNAME=smoke_test \
		+uvm_set_type_override=base_seq,seq_B \
		-do "run -all; quit"

# ==================================================
# Debug factory
# ==================================================
factory: compile
	$(VSIM) -c $(TOP) \
		+UVM_TESTNAME=smoke_test \
		+UVM_FACTORY_PRINT \
		-do "run -all; quit"

# ==================================================
# Clean
# ==================================================
clean:
	rm -rf work transcript vsim.wlf modelsim.ini

