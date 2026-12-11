import pya

PDK  = "/home/fayiz/vlsi/pdk/sky130hd"
DEF  = "/home/fayiz/project/ALU--RTL-to-GDS-/final/top_final.def"
OUT  = "/home/fayiz/project/ALU--RTL-to-GDS-/final/top_final.gds"
LEFS = [PDK + "/lef/sky130_fd_sc_hd.tlef",
        PDK + "/lef/sky130_fd_sc_hd_merged.lef"]

tech = pya.Technology()
tech.load(PDK + "/sky130hd.lyt")
opts = tech.load_layout_options
opts.lefdef_config.read_lef_with_def = False
opts.lefdef_config.lef_files = LEFS
opts.lefdef_config.macro_resolution_mode = 1

layout = pya.Layout()
layout.read(DEF, opts)

gds_opts = pya.LoadLayoutOptions()
gds_opts.cell_conflict_resolution = pya.LoadLayoutOptions.CellConflictResolution.OverwriteCell
layout.read(PDK + "/gds/sky130_fd_sc_hd.gds", gds_opts)

top = layout.cell("Top")
print("top cell:", top.name, "| child instances:", top.child_instances())

layout.write(OUT)
print("wrote", OUT)

mw = pya.Application.instance().main_window()
mw.load_layout(OUT, 1)
mw.current_view().load_layer_props(PDK + "/sky130hd.lyp")
mw.current_view().zoom_fit()