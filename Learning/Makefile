TOP   ?= hello
BUILD  = build
SRCS   = $(wildcard rtl/*.v) tb/$(TOP).v

sim:
	mkdir -p $(BUILD)
	iverilog -o $(BUILD)/$(TOP).vvp $(SRCS)
	cd $(BUILD) && vvp $(TOP).vvp

wave: sim
	gtkwave $(BUILD)/$(TOP).vcd

clean:
	rm -rf $(BUILD)