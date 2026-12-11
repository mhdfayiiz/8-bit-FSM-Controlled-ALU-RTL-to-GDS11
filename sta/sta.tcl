read_liberty /home/fayiz/vlsi/pdk/sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_db      routing/route.odb
read_sdc     constraints/cts.sdc
read_spef    /home/fayiz/project/ALU--RTL-to-GDS-/pex/pex.spef

report_parasitic_annotation -report_unannotated

report_checks -path_delay max -fields {cap slew fanout}



write_db  final/top_final.odb
write_def final/top_final.def
write_verilog final/top_final.v
write_verilog -include_pwr_gnd final/top_final_pg.v
