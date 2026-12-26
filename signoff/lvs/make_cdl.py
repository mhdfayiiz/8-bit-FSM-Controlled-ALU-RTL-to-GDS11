import os, re
design = open("signoff/Top_final.cdl").read()
lib = open(os.path.expanduser("~/vlsi/pdk/sky130hd/cdl/sky130hd.cdl")).read()
used = set(re.findall(r"sky130_fd_sc_hd__\w+", design))
blocks = re.finditer(r"(?ms)^\.SUBCKT (\S+).*?^\.ENDS[^\n]*\n", lib)
cells = {m.group(1): m.group(0) for m in blocks}
print("cells used:", len(used), "missing:", used - set(cells))
open("signoff/lvs/Top_lvs.cdl", "w").write(design + "\n" + "\n".join(cells[c] for c in sorted(used)))
