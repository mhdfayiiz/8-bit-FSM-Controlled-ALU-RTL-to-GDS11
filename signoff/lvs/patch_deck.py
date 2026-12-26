import os
s = open(os.path.expanduser("~/vlsi/pdk/sky130hd/lvs/sky130hd.lylvs")).read()
join = '''top = netlist.circuit_by_name("Top")
top.join_nets(top.net_by_name("VSS"), top.net_by_name("VNB"))
netlist.simplify
schematic.simplify'''
for old, new in [("netlist.simplify\n#schematic.simplify", join),
                 ("report($report_file)", "report_lvs($report_file)")]:
    assert old in s, "not found: " + old
    s = s.replace(old, new)
open("signoff/lvs/sky130hd_fixed.lylvs", "w").write(s)
print("deck written")
