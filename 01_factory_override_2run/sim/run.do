vlib work
vmap work work

vlog -sv +incdir+../tb \
    ../tb/tb_pkg.sv \
    ../tb/top.sv

vsim -c top +UVM_TESTNAME=$::env(UVM_TESTNAME)

run -all
quit
