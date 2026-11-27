# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.18-s082_1 on Thu Nov 26 17:27:21 +06 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design ALU_16_op

create_clock -name "SYS_CLOCK" -period 5.0 -waveform {0.0 2.5} [get_ports SYS_CLOCK]
set_clock_gating_check -setup 0.0 
set_wire_load_mode "enclosed"
