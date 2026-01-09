VSIM = vsim

base:
	UVM_TESTNAME=base_test $(VSIM) -c -do run.do

override:
	UVM_TESTNAME=override_test $(VSIM) -c -do run.do

clean:
	rm -rf work transcript vsim.wlf modelsim.ini *.ucdb
