# ==========================================
# Cadence Genus TCL for RV32M ASIC Synthesis
# ==========================================

# Design name
set DESIGN top_rv32m

# Directories
set RTL_DIR ../rtl
set CONSTRAINTS ../constraints/rv32m.sdc
set REPORT_DIR reports
set OUTPUT_DIR outputs

# Create output directories
file mkdir $REPORT_DIR
file mkdir $OUTPUT_DIR

# ------------------------------------------
# Read RTL files
# ------------------------------------------
read_hdl -sv \
  $RTL_DIR/alu.v \
  $RTL_DIR/control_unit.v \
  $RTL_DIR/ifu.v \
  $RTL_DIR/im.v \
  $RTL_DIR/register_file.v \
  $RTL_DIR/top_rv32m.v

# Set top module
set_top $DESIGN

# ------------------------------------------
# Read timing constraints
# ------------------------------------------
read_sdc $CONSTRAINTS

# ------------------------------------------
# Synthesis
# ------------------------------------------
synthesize -to_mapped

# ------------------------------------------
# Reports
# ------------------------------------------
report_area   > $REPORT_DIR/area.rpt
report_timing > $REPORT_DIR/timing.rpt
report_power  > $REPORT_DIR/power.rpt

# ------------------------------------------
# Write outputs
# ------------------------------------------
write_hdl > $OUTPUT_DIR/top_rv32m_netlist.v
write_sdc > $OUTPUT_DIR/top_rv32m_out.sdc
