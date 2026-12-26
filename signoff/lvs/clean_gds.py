import pya
ly = pya.Layout()
ly.read("final/top_final.gds")
print([c.name for c in ly.top_cells()])
opt = pya.SaveLayoutOptions()
opt.clear_cells()
opt.add_cell(ly.cell("Top").cell_index())
ly.write("signoff/lvs/top_lvs.gds", opt)
