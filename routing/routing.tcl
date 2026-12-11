read_db cts/cts.odb                         
read_liberty ~/vlsi/pdk/sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_sdc constraints/top.sdc                 
set_propagated_clock [all_clocks]           
set_wire_rc -signal -layer met2
set_wire_rc -clock  -layer met5
estimate_parasitics -placement


check_placement -verbose                   
report_checks -path_delay max
report_checks -path_delay min
report_worst_slack -max
report_worst_slack -min 

set_routing_layers -signal met1-met5 -clock met3-met5


global_route -guide_file routing/route.guide \
             -congestion_report_file routing/congestion.rpt \
             -congestion_iterations 50 -verbose
             
estimate_parasitics -global_routing
report_worst_slack -max
report_worst_slack -min
repair_design  

check_antennas -verbose
repair_antennas


set_routing_layers -signal met1-met5 -clock met3-met5
detailed_route -output_drc routing/drc.rpt -verbose 1


estimate_parasitics -global_routing          
report_checks -path_delay max
report_checks -path_delay min
repair_timing -setup                        
repair_timing -hold    


filler_placement sky130_fd_sc_hd__fill_*
check_placement -verbose
check_antennas



write_db  routing/route.odb
write_def routing/route.def
write_verilog routing/top_route.v           
             
             
