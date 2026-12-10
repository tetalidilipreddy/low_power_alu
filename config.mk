export DESIGN_NAME = alu_top
export PLATFORM = sky130hd
export VERILOG_FILES = $(DESIGN_HOME)/src/low_power_alu/alu_top.v \
                       $(DESIGN_HOME)/src/low_power_alu/alu_arithmetic.v \
                       $(DESIGN_HOME)/src/low_power_alu/alu_logic.v \
                       $(DESIGN_HOME)/src/low_power_alu/alu_shifter.v \
                       $(DESIGN_HOME)/src/low_power_alu/alu_comparator.v
export SDC_FILE = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc
export CORE_UTILIZATION = 35
export DESIGN_NICKNAME = low_power_alu
