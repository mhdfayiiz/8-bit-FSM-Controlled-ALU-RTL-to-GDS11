log_begin pex/pex.log
read_db routing/route.db

define_process_corner -ext_model_index 0 X

extract_parasitics -ext_model_file /home/fayiz/vlsi/pdk/sky130hd/rcx_patterns.rules

write_spef results/Top.spef
log_end
