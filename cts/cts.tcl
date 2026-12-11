read_liberty /home/fayiz/vlsi/pdk/sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_liberty /home/fayiz/vlsi/pdk/sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_sdc constraints/top.sdc
set_dont_use {sky130_fd_sc_hd__lpflow_*}
set_wire_rc -signal -layer met2
set_wire_rc -clock  -layer met5
estimate_parasitics -placement
check_placement -verbose
report_clock_properties
check_setup -verbose
report_checks -path_delay max > reports/pre_cts_setup.rpt
report_checks -path_delay min > reports/pre_cts_hold.rpt
report_clock_skew             > reports/pre_cts_skew.rpt
report_design_area            > reports/pre_cts_area.rpt
report_cell_usage             > reports/pre_cts_cells.rpt


clock_tree_synthesis \
  -root_buf sky130_fd_sc_hd__clkbuf_8 \
  -buf_list "sky130_fd_sc_hd__clkbuf_4 sky130_fd_sc_hd__clkbuf_8" \
  -sink_clustering_enable
report_cts
set_propagated_clock [all_clocks]
estimate_parasitics -placement
report_clock_skew
report_checks -path_delay max
report_checks -path_delay min

report_check_types -max_slew -max_capacitance -max_fanout
report_checks -path_delay max > reports/post_cts_setup.rpt
report_checks -path_delay min > reports/post_cts_hold.rpt
report_clock_skew             > reports/post_cts_skew.rpt
report_wns
report_tns
report_design_area            > reports/post_cts_area.rpt
report_cell_usage             > reports/post_cts_cells.rpt

write_db  cts/cts.odb
write_def cts/cts.def
write_sdc constraints/cts.sdc
