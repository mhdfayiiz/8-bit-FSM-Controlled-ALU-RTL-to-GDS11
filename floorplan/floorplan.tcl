read_lef /home/fayiz/vlsi/pdk/sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /home/fayiz/vlsi/pdk/sky130hd/lef/sky130_fd_sc_hd_merged.lef
read_liberty /home/fayiz/vlsi/pdk/sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_verilog synthesis/Top_netlist.v
link_design Top
read_sdc constraints/top.sdc
report_design_area
initialize_floorplan -utilization 35 -aspect_ratio 1 -core_space 10 -site unithd
make_tracks
tapcell -distance 14 \-tapcell_master sky130_fd_sc_hd__tapvpwrvgnd_1 \-endcap_master sky130_fd_sc_hd__tapvpwrvgnd_1
report_design_area
write_db  floorplan/floorplan_result.odb
write_def floorplan/floorplan_result.def
