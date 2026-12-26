import klayout.db as db

layout = db.Layout()
layout.read("../../final/top_final.gds")
print("Top cells before:", len(layout.top_cells()))

top = layout.cell("Top")
opts = db.SaveLayoutOptions()
opts.add_cell(top.cell_index())
layout.write("Top_only.gds", opts)

check = db.Layout()
check.read("Top_only.gds")
print("Top cells after:", len(check.top_cells()))
