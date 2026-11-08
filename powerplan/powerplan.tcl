add_global_connection -net VDD -pin_pattern {^VPWR$} -power
add_global_connection -net VDD -pin_pattern {^VPB$}  -power
add_global_connection -net VSS -pin_pattern {^VGND$} -ground
add_global_connection -net VSS -pin_pattern {^VNB$}  -ground
global_connect


set_voltage_domain -name Core -power VDD -ground VSS


define_pdn_grid -name core_grid -voltage_domains Core \-pins {met4 met5} -starts_with POWER

add_pdn_stripe  -grid core_grid -layer met1 -followpins -width 0.48
add_pdn_stripe  -grid core_grid -layer met4 -width 1.6 -pitch 27.6 -offset 13.8
add_pdn_stripe  -grid core_grid -layer met5 -width 1.6 -pitch 27.2  -offset 13.6
add_pdn_connect -grid core_grid -layers {met1 met4}
add_pdn_connect -grid core_grid -layers {met4 met5}

pdngen

check_power_grid -net VDD
check_power_grid -net VSS


write_db powerplan/powerplan.odb
