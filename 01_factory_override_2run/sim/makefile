VSIM = vsim

base:
	UVM_TESTNAME=test_base $(VSIM) -c -do run.do

override:
	UVM_TESTNAME=test_override $(VSIM) -c -do run.do

clean:
	rm -rf work transcript vsim.wlf modelsim.ini *.ucdb
