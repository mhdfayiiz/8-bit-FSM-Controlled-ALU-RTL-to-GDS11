read_liberty /home/fayiz/vlsi/pdk/sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_db      powerplan.odb
read_sdc     constraints/top.sdc

set_dont_use {sky130_fd_sc_hd__lpflow_*}


set_wire_rc -signal -layer met2
set_wire_rc -clock  -layer met5


report_design_area

global_placement -skip_io -density 0.6


place_pins -hor_layers met3 -ver_layers met2


global_placement -density 0.6 -timing_driven -routability_driven

estimate_parasitics -placement
repair_design


detailed_placement
check_placement -verbose


estimate_parasitics -placement
report_design_area
report_cell_usage
report_checks -path_delay max
report_wns
report_tns

write_db  placement/placement.odb
write_def placement/placement.def
