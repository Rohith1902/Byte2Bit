
# ==========================================
# SystemVerilog CRV Simulation - ModelSim
# ==========================================

# Enable transcript
transcript on

# Clean previous simulation library
if {[file exists work]} {
    vdel -lib work -all
}

# Create work library
vlib work
vmap work work

# ==========================================
# Compile RTL
# ==========================================

vlog -sv ../10.sv

# ==========================================
# Compile Testbench Components
# ==========================================

vlog -sv ../tb/interace.sv
vlog -sv ../tb/transaction.sv
vlog -sv ../tb/generator.sv
vlog -sv ../tb/driver.sv
vlog -sv ../tb/monitor.sv
vlog -sv ../tb/scoreboard.sv
vlog -sv ../tb/coverage.sv
vlog -sv ../tb/environment.sv
vlog -sv ../tb/test.sv
vlog -sv ../tb/top_tb.sv

# ==========================================
# Start Simulation
# ==========================================

vsim -voptargs=+acc work.top_tb

# ==========================================
# Add Waveforms
# ==========================================

add wave -r sim:/top_tb/*

# ==========================================
# Run Simulation
# ==========================================

run -all

# Zoom waveform
wave zoom full

# ==========================================
# End
# ==========================================
