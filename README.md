# 8-bit ALU: RTL to GDS2

I'm taking a small 8-bit ALU through the whole ASIC flow, from Verilog to a GDS2 layout, using only open-source tools. The point is to understand each stage properly, not to simulate some RTL and call it done.

**Tools:**  Icarus Verilog, GTKWave, Yosys, OpenROAD, Sky130 PDK.

**Progress:** RTL to GDSII complete, with DRC and LVS run in KLayout.

---

## Design

Three modules under one top-level wrapper:

```
Top
├── Control_unit   - 4-state FSM (IDLE -> LOAD -> EXECUTE -> WRITEBK)
├── Registers      - 8-bit register bank (A, B, result)
└── Alu            - combinational datapath
```

### Operations

| opcode | operation | flags                          |
|--------|-----------|--------------------------------|
| 3'b000 | ADD       | carry, zero, overflow          |
| 3'b001 | SUB       | carry (borrow), zero, overflow |
| 3'b010 | AND       | zero                           |
| 3'b011 | OR        | zero                           |

Overflow is the usual two's-complement check: compare the sign bits of the inputs with the sign bit of the result.

### FSM

A Moore machine with 4 states. An operation takes 3 clock cycles after `start` goes high.

- **IDLE**: waits for `start`. `done` is high here, so the last result is valid on the output.
- **LOAD**: latches `A_in` and `B_in` into the register bank.
- **EXECUTE**: the ALU computes and the result sits on the combinational wire.
- **WRITEBK**: writes the result into the output register and goes back to IDLE.

### Ports

| port          | dir | width | description                |
|---------------|-----|-------|----------------------------|
| clk           | in  | 1     | clock                      |
| reset         | in  | 1     | asynchronous reset         |
| start         | in  | 1     | begin a new operation      |
| A_in          | in  | 8     | first operand              |
| B_in          | in  | 8     | second operand             |
| opcode        | in  | 3     | selects operation          |
| result_out    | out | 8     | computed result            |
| carry         | out | 1     | carry / borrow flag        |
| zero_flag     | out | 1     | result == 0                |
| overflow_flag | out | 1     | signed overflow            |
| done          | out | 1     | result is valid and stable |

---

## Phase 1: RTL

The Verilog is split into `Alu.v`, `Control_unit.v` and `registermodule.v`, wired together in `TopModule.v`. The ALU is purely combinational. All the state is in the register bank and the FSM.

I simulated with Icarus Verilog and GTKWave. The testbenches run all four operations and print the results, which I checked by hand. They are not self-checking yet.

Results: Results matched for the values tested, but the carry flag is wrong for some inputs with the top bit set. `done` stays low for 3 cycles while an operation runs and goes high in IDLE. The waveforms show 3 cycles from `start` to a valid `result_out`.

---

## Phase 2: Synthesis

Synthesized with Yosys against `sky130_fd_sc_hd` at the TT corner (25C, 1.8V). The script is `synthesis/synth.ys`:

```
read_verilog -> hierarchy -> proc -> flatten -> opt_expr -> opt_clean
-> opt -full -> dfflibmap -> abc -> opt_clean -> write_verilog
```

`dfflibmap` has to run before `abc`. Once `abc` is given the Liberty file it maps the combinational logic itself, so no separate `techmap` step is needed.

I then ran gate-level simulation on the netlist (`synthesis/Top_netlist.v`) with the same testbench, using `-DFUNCTIONAL -DUNIT_DELAY="#1"` and the Sky130 cell models.

| metric               | value |
|----------------------|-------|
| Total cells          | 211   |
| Flip-flops (dfrtp_1) | 26    |
| Combinational cells  | 185   |
| Unique cell types    | 33    |

The 26 flip-flops are 8 for register A, 8 for register B, 8 for the result register and 2 for the FSM state. The most common combinational cells are `clkinv_1` (32), `nand2_1` (26) and `nor2_1` (18). Yosys also mapped the adder carry chain onto `maj3_1` cells instead of a plain chain of full adders.

GLS passed and matched the RTL simulation for all four operations.

---

## Phase 3: Timing constraints (SDC)

`constraints/top.sdc` is the pre-CTS setup pass. I checked it in OpenROAD against the synthesized netlist.

| constraint         | value                                                                 |
|--------------------|-----------------------------------------------------------------------|
| Clock `clk`        | 10 ns (100 MHz)                                                       |
| Clock uncertainty  | 0.5 ns                                                                |
| Input delay (max)  | 3.0 ns on `start`, `A_in`, `B_in`, `opcode`                           |
| Output delay (max) | 3.0 ns on `result_out`, `carry`, `zero_flag`, `overflow_flag`, `done` |
| False path         | from `reset`                                                          |
| Driving cell       | `sky130_fd_sc_hd__buf_1` on all inputs, including `reset`             |
| Output load        | 0.05 pF on all outputs                                                |

These values are my own assumptions. There's no spec or board behind this design, so I picked reasonable numbers to get a working pre-CTS setup pass:

- 10 ns is the clock I'm targeting. The 0.5 ns uncertainty is an assumed margin for skew and jitter, since there's no clock tree yet.
- The 3.0 ns input and output delays are assumed. They stand in for whatever logic sits outside the chip.
- `reset` is asynchronous, so I false-pathed it instead of timing it against `clk`.
- The driving cell gives the input nets a realistic slew. `reset` gets one too because its net is still checked for design rules even though its timing is excluded.
- 0.05 pF is an assumed placeholder load on the outputs.

I'll revisit these once there's a real clock tree and a more realistic I/O environment.

The checks live in `constraints/verify_sdc.tcl` (run from the repo root).

What came out:

- `read_sdc` ran with no errors.
- `report_clock_properties` shows `clk` with period 10.00 and waveform 0.00 / 5.00.
- `check_setup -verbose` gives one warning: `reset` has no input delay. That's expected, since it's false-pathed.
- The worst setup path is `opcode[1]` to `carry`, going through `nor2`, `nand2` and `o32ai`. Arrival is 4.65 ns, required is 6.50 ns, so slack is **+1.85 ns (met)**. Most of the delay is `o32ai_1` driving the 0.05 pF load.

Not covered yet:

- Hold-side (`-min`) I/O delays, which wait until after CTS.
- Real clock network delay. It's ideal (0 ns) until there's a clock tree.
- Reset recovery/removal timing, because `reset` is false-pathed. I'll come back to this at signoff.
---

## Phase 4: Floorplanning

Floorplanning defines the physical canvas: how big the die is, where the core sits inside it, and where the standard cells are allowed to go. Nothing is placed yet. This stage ends with an empty core, rows, routing tracks and tap cells.

I did this in OpenROAD, starting from the synthesized netlist and the SDC from the last phase. The commands are in `floorplan/floorplan.tcl`.
### Choices I made

| parameter     | value  | why                                                                                                                                        |
|---------------|--------|--------------------------------------------------------------------------------------------------------------------------------------------|
| Utilization   | 35%    | Low on purpose. The design is tiny, and tap cells, CTS buffers and timing repair buffers all get added later, so I want headroom for them. |
| Aspect ratio  | 1      | Square core. The datapath has no strong direction, so a square keeps worst-case wire length down.                                          |
| Core space    | 10 µm  | The gap between core and die edge. It has to be big enough for the power ring in the next phase.                                           |
| Site          |`unithd`| The Sky130 HD placement site (0.46 µm x 2.72 µm), checked in the tech LEF.                                                              |

These are my own picks, like the SDC values. Real blocks usually run 50-70% utilization, but this is a learning flow and I'd rather have routing room than a small die.

### How the size comes out

The only input from synthesis is the total cell area. Yosys `stat -liberty` reported **1719.15 µm²** for the 211 cells, and OpenROAD's `Total instances area` agrees.

```
core area = cell area / utilization = 1719.15 / 0.35 = ~4912 µm²
core side = sqrt(4912) = ~70.1 µm
```

OpenROAD then snaps the core to whole rows and whole sites, so the final numbers differ a bit from this estimate:

| result                  | value                                  |
|-------------------------|----------------------------------------|
| Die                     | 90.085 x 90.085 µm                     |
| Core                    | (10.12, 10.88) to (80.04, 78.88) µm    |
| Core size               | 69.92 x 68.00 µm                       |
| Rows                    | 25 rows of 152 sites                   |
| Core area               | 4754.56 µm²                            |
| Instances               | 211                                    |
| Effective utilization   | **36.2%**                              |

The target was 35% but the result is 36.2%. The core height has to be a whole number of 2.72 µm rows, and 70.1 µm doesn't divide evenly, so it snapped down to 25 rows (68.0 µm). A smaller core with the same cells means higher utilization.


### Decisions

- **I/O pins are not placed in this phase.** At floorplan time no cell has a position, so `place_pins` has nothing to optimize against. I'll place them during placement: a rough `global_placement -skip_io`, then `place_pins`, then the final `global_placement`. Pins have to be final before routing, but the earlier they're fixed from real cell positions, the better.
- **The `lpflow` cells are still in the netlist.** The synthesis report showed 8 `lpflow` cells (1 `lpflow_inputiso1p_1` and 7 `lpflow_isobufsrc_1`). They're low-power-flow isolation cells that ABC picked as plain logic gates. They don't change the floorplan numbers, but if I rerun synthesis I'll mark them `dont_use`.
- **Pre-placement timing means little.** There's no wire parasitics yet, so I'm not reading anything into `report_checks` at this stage.

Outputs are `floorplan/floorplan.def` and `floorplan/floorplan.odb`. The next phase (power planning) loads the `.odb`.


---

## Phase 5: Power planning

Power planning builds the power distribution network (PDN): the metal grid that carries VDD and VSS to every standard cell. It happens before placement because placement and routing both have to work around the metal it puts down. Nothing is placed yet, so I'm designing the grid for the core as a whole, not for any particular cell.

I did this in OpenROAD, loading floorplan/floorplan.odb. The commands are in powerplan/powerplan.tcl.

### Choices I made
parameter	 |       value	                        |                               why                                                    |
-----------------|--------------------------------------|--------------------------------------------------------------------------------------|
Voltage domains	 |1 (CORE = VDD, VSS)	                |One 1.8 V supply, no macros, no power gating, so there is nothing to split.           |
met1 rails	 |follow the cell pins, 0.48 µm wide    |The rails have to sit on the cells' own power pins, one per row boundary.             | 
met4 stripes(ver)|width 1.6, pitch 27.6, offset 13.8 µm	|Top-level metal, thick and low resistance. Pitch is 30 x 0.92 µm, offset is 15 x 0.92.|
met5 stripes(hor)|width 1.6, pitch 27.2, offset 13.6 µm	|Same reasoning. Pitch is 8 x 3.4 µm,offset is 4 x 3.4.                                |   
Vias	         |met1-met4 and met4-met5	        |Stacked vias join the rails to the stripes and the stripes to each other.             |

These are my own picks, checked against the rules in sky130_fd_sc_hd.tlef. Real designs usually get width and pitch from an IR-drop and electromigration budget. This design draws very little current, so here the PDK rules decide the width and the core size decides the pitch. I'll check the IR drop after placement.

### How the values come out

The numbers all come from the tech LEF and the floorplan.

layer |	direction  | min width | track pitch  |	track offset |
met4  |	vertical   |0.3 µm     |0.92 µm	      |0.46 µm       |
met5  |	horizontal |1.6 µm     |3.4 µm	      |1.7 µm        |

Width. met5's minimum width is 1.6 µm. The met4-met5 via has a 0.8 x 0.8 µm cut with 0.19 µm of met4 enclosure on each side, so met4 has to be at least 0.8 + 2 x 0.19 = 1.18 µm wide to hold one cut. 1.6 µm satisfies both layers, and it's far more than the current needs.

Pitch. A pitch holds one VDD stripe and one VSS stripe, so power uses 2 x width / pitch of the layer:

met4: 2 x 1.6 / 27.6 = 11.6%
met5: 2 x 1.6 / 27.2 = 11.8%

That leaves close to 90% of each top layer for signal routing. The core is 69.92 x 68.0 µm, so a pitch of about 27 µm gives several stripes across it.

Offset. Half the pitch, so both edges get the same margin. Pitch and offset are whole multiples of the layer's track pitch, so the stripes sit on the routing grid.

layer |	VDD to VSS spacing  |	stripes across the core
met4  |	13.8 µm	            |5, alternating VDD/VSS
met5  | 13.6 µm	            |5, alternating VDD/VSS
### Result

Power grid in the OpenROAD GUI

![alt text](floorplan_with_pdn.png)

Output is powerplan/powerplan.odb. The next phase (placement) loads it.

## Phase 6: Placement

Placement assigns physical locations to the standard cells inside the floorplanned core. The objective is to reduce wire length, improve timing and routability, and ensure every cell occupies a legal placement site.
I did this in OpenROAD,loading the powerplan/powerplan.odb and constraints/top.sdc . The placement flow includes global placement, I/O pin placement, timing-driven and routability-driven optimization, followed by detailed placement. The commands are in the placement Tcl script.


### Choices I made

• I/O pin placement after global placement: I chose to perform I/O pin placement after the initial global placement rather than skipping it. This establishes the initial standard-cell placement first and then assigns the top-level I/O pins to the die edges before further placement optimization.

• Timing-driven placement: I enabled timing-driven optimization to improve critical paths and reduce timing violations during placement.

• Routability-driven placement: I enabled routability optimization to account for congestion and improve the placement for subsequent routing.

• Detailed placement: I used detailed placement to legalize the standard-cell locations and remove overlaps before proceeding to the next physical design stage.

• I initially forgot to exclude the LPFlow cells during synthesis. I corrected this by applying set_dont_use to the relevant LPFlow cells, preventing OpenROAD from using them during subsequent cell selection and optimization. This ensures that the unwanted LPFlow cells are not introduced into the design during placement.

### Critical path observation

• The worst setup path after placement is opcode[1] → zero_flag. Placement optimization can change the critical path because cell locations, estimated interconnect delays and timing-driven optimization affect the path delays.

• The final placement timing report shows that this path meets the current timing constraints with positive slack. This timing result is still pre-CTS, so clock-tree insertion and post-CTS timing analysis are pending.

### Placement results

metric                      |   value

Design area                 |1881 µm²
Utilization                 |40%
Final placed cell area      |1880.55 µm²
Movable standard cells      |211
Fixed cells (tap cells)     |117
Timing repair buffers       |1
Total cells after placement |329
I/O pins                    |34

![alt text](<placement gui.png>)

## Phase 7: CTS

Clock Tree Synthesis replaces the ideal clock connection used during placement with a physical clock distribution network. The goal is to deliver the clock to the sequential elements while controlling insertion delay, transition, fanout and skew. I started this phase from the detailed-placement database and used the existing 10 ns clk constraint.

### Detailed placement and legalization

The first detailed-placement run reported:

metric	                         |value
 --------------------------------|
Core area                        |4754.56 µm²
Movable instance area	           |1805.48 µm²
Fixed instance area	             |146.39 µm²
Utilization	                     |41.1%
Cells considered by the legalizer|333
Initial placement violations	   |27
Illegal cells                    |5
Illegal sites	                   |22


The negotiation legalizer resolved the placement violations in the next iteration:
Iteration 0: 27 violations
Iteration 1:  0 violations
The legalization displacement was small: total displacement was 24.3 µm, average displacement 0.1 µm and maximum displacement 12.6 µm. HPWL changed from 3682.0 µm to 3692.8 µm.

### Hold timing repair

The initial minimum-delay report showed a hold violation.OpenROAD reported 17 endpoints with hold violations and inserted 17 hold buffers.

hold-repair 
metric	                       |before repair	|after repair
 ------------------------------|----------------|-----------
Hold WNS	                   |-0.195 ns	    |+0.076 ns
Hold TNS	                   |-3.127 ns	    |0.000 ns
Hold buffers inserted	       |0               |	17
Area change reported by repair |0.0%	        |+8.7%

After inserting the hold buffers, I ran detailed placement again to legalize the modified design.
The second legalization pass resolved the remaining four violations in one iteration. Total displacement was 31.5 µm, average displacement 0.1 µm and maximum displacement 4.5 µm. HPWL changed from 3722.2 µm to 3748.0 µm, approximately a 1% increase.

The increase in movable instance area and utilization is expected because hold repair inserted additional buffers. Detailed placement then adjusted cell positions to make the modified design legal.

### Setup and hold checks after repair
After the second detailed placement and parasitic estimation, I checked the timing summary:
The reported values were:
report	            |value
 -------------------|--------
Worst minimum slack	|+0.08 ns
Worst maximum slack |+2.24 ns


## Phase 8: Routing 

I started from cts/cts.odb. A fresh OpenROAD session doesn't keep the timing setup, so I reloaded the Liberty file and constraints/top.sdc, ran set_propagated_clock [all_clocks] so timing uses the real clock tree, and ran estimate_parasitics -placement to get a baseline. The commands are in routing/routing.tcl.

parameter	            |value	                            |why
------------------------|-----------------------------------|------------------------------------------------------------------------------------------------------------------------------
Signal layers           |met1 to met5                       |	The full stack. li1 is only used inside the cells for pin access.
Clock layers	        |met3 to met5	                      |Keeps the clock nets off the crowded lower layers, and higher layers have lower resistance. Same thinking as using met5 for      set_wire_rc -clock.
Layer adjustment        |none (0%)                        	|The design is tiny and placement was at 40% utilization, so I didn't hold back any routing tracks. I'd change this on a congested design.
Congestion iterations	|50	                                |More than enough. It never needed them.
Antenna handling	    |check first, repair only if needed	|repair_antennas only does something when check_antennas finds a violation.
Parasitics	            |estimate_parasitics -global_routing|Quick estimate from the routing guides. Real extraction (OpenRCX, SPEF) is saved for the STA phase.
Filler cells            |after routing	                    |Once filler is in, cells can't move or be resized, so it goes last.

### Global routing

Global routing finished almost instantly and with zero congestion.

metric	          |value
------------------|---------------------------
Routed nets	      |254 (4 of them clock nets)
Largest net	      |27 pins
Routing blockages	|364 (the PDN shapes)
GCell size	      |6.9 µm, a 13 x 13 grid
Vias	            |1457
Overflow          |	0 on every layer


Repairs after global routing:
repair_design checked 255 nets and had nothing to fix. No slew, capacitance or fanout violations.
check_antennas found 0 net violations and 0 pin violations, so I didn't run repair_antennas. The wires are short, so this was expected.

### Detailed routing

This is the stage that actually draws the metal. It starts from the guides (1596 of them), finishes pin access for 421 pins, assigns tracks, and then runs optimization iterations that rip up and reroute wires wherever there's a rule violation.

iteration	    |violations	|what they were
----------------|-----------|------------------------------------------------------------------------------------------------------
0	            |86	        |54 shorts and 19 metal-spacing on met1, 1 metal-spacing on met2, 1 cut spacing on mcon, rest rechecks
1        	    |58	        |46 shorts and 8 metal-spacing on met1, 4 shorts on met2
2	            |39	        |33 shorts and 6 metal-spacing, all on met1
3(guide tiles)  |0          |clean


### Timing after routing
point                           |	worst setup |	worst hold
--------------------------------|-------------|-----------
Before routing (placement wires)|	+2.24 ns	  |+0.08 ns
After global routing	          |+2.12 ns   	|+0.09 ns
After detailed routing          |	+2.12 ns    |+0.09 ns

### Observations
The critical setup path still goes through sky130_fd_sc_hd__lpflow_isobufsrc_1, one of the low-power cells that synthesis picked. The set_dont_use I added at placement only stops OpenROAD from choosing more of them, it doesn't remove the ones already in the netlist. The proper fix is to rerun synthesis with those cells excluded.
Hold slack is only +0.09 ns. It's positive, but it's the thinnest margin in the design and the first thing I'd check against real parasitics.
Routing barely touched timing: about 0.12 ns on the worst setup path.

Outputs are routing/route.odb, routing/route.def, routing/top_route.v, routing/route.guide, routing/routing.tcl routing/route.log.

## Phase 9: PEX
PEX turns the routed wires into resistance and capacitance, so timing can include the real interconnect instead of the estimate used during placement and CTS. The extracted parasitics are written as a SPEF file.


Output: pex/top.spef

## PHASE 10: Post-route STA

report_parasitic_annotation -report_unannotated found one unannotated driver and no partially annotated ones. The one driver is clkload0/Y, a dummy load cell that CTS adds to balance the clock tree. It has no net on its output, so there is nothing to annotate. Every real net has parasitics.

### Results
check	                 |result
-----------------------|--------------------------------------------
Worst setup slack	     |+2.05 ns (opcode[1] to zero_flag), met
Setup WNS / TNS	       |0.00 / 0.00
Worst hold slack	     |+0.14 ns (opcode[2] to flop _380_/D), met
Max slew / cap / fanout|	no violators
Clock skew	           |about 0.01 ns (latencies 0.28 ns and 0.27 ns)

### Filler cells

I inserted filler cells with filler_placement sky130_fd_sc_hd__fill_*. This was done before PEX. Filler cells have no signal pins, so they do not change the parasitics of the signal nets and the SPEF still applies.

Final cell usage:

cell type	            |count	|area (µm²)
------------------------|-------|-----------
Fill cell	            |467    |2632.52
Tap cell	            |117    |146.39
Clock buffer	        |3	    |41.29
Timing repair buffer	|18	    |177.67
Inverter	            |32	    |120.12
Clock inverter	        |1	    |30.03
Sequential cell	        |26	    |650.62
Multi-input comb. cell  |153    |955.92
Total	                |817    |4754.56

The total equals the core area (69.92 x 68.0 µm = 4754.56 µm²), so the core is completely filled with logic, taps and fill.

## Phase 11: Antenna check, filler and final outputs

### Antenna check

check_antennas reported 0 net violations and 0 pin violations, so no repair was needed and the routing was not changed.


### Final outputs

This is the freeze point. After these files, the design is only checked, not edited.

file	used for
final/top_final.def	-- GDS export
final/top_final.v	-- GLS and LEC (logic netlist)
final/top_final.sdf	-- post-layout GLS (from the SPEF)
final/top_final.odb	-- final OpenROAD database
final/top_final.gds	-- final layout


##  Phase 12: GDS2 export

I exported the layout with KLayout 0.30.14, using final/def2gds.py. It does three things:

Loads the Sky130 HD technology file (sky130hd.lyt) and the two LEF files (sky130_fd_sc_hd.tlef and sky130_fd_sc_hd_merged.lef).
Reads final/top_final.def. At this point the standard cells are only empty abstracts from the LEF.
Reads the standard-cell GDS (sky130_fd_sc_hd.gds) with OverwriteCell, so the empty abstracts are replaced by the real cell layouts.

The top cell is Top, the same name as the netlist, so LVS will not see a name mismatch. The script reported 2556 child instances in Top. That is more than the 817 cells because every via in the power grid and signal routing is also an instance.

Output is final/top_final.gds.

![final layout](final_layout.png) -->



## Phase 13: DRC and LVS

| check | result |
|---|---|
| DRC (KLayout) | 0 violations |
| LVS (KLayout) | netlists match |

LVS issues I fixed:
- 22 buffer cells had unconnected power pins in the netlist: reran `global_connect` and re-exported the CDL.
- The GDS had extra top cells from the library merge: saved only `Top`.
- The full cell library CDL would not parse: included only the cells used.
- `VNB` and `VSS` were separate in extraction: joined them in a project copy of the deck.

Limitation: 22 signal ports have no label in the extracted layout, so port names are not fully verified.

## Repo structure

```
├── Rtl/
│   ├── Alu.v
│   ├── registermodule.v
│   └── Control_unit.v
│   └── TopModule.v
├── testbenches/
│   ├── Alu_tb.v
│   ├── regmodule_tb.v
│   └── controlunit_tb.v
│   └── testbench.v
├── simulations/
│   └── simulation_gls
├── synthesis/
│   ├── synth.ys
│   ├── Top_netlist.v
│   └── wave.vcd
├── constraints/
│   └── top.sdc  
│   └── verify_sdc.tcl            
├── floorplan/
│   ├── floorplan.odb
│   ├── floorplan.def
│   └── floorplan.tcl
├── powerplan/
│   ├── powerplan.odb
│   └── powerplan.tcl
├── placement/
│   ├── placement.odb
│   ├── placement.def
│   └── placement.tcl
├── cts/
│   ├── cts.odb
│   ├── cts.def
│   ├── cts.sdc
│   ├── cts.tcl
│   └── cts_session.log
├── routing/
│   ├── route.odb
│   ├── route.def
│   ├── top_route.v
│   ├── route.guide
│   ├── congestion.rpt
│   └── routing.tcl
├── pex/
│   └── top.spef
│   └── pex.tcl
│   └── pex.log
├── sta/
│   └── sta.tcl
├── final/
│   ├── def2gds.py
│   ├── top_final.def
│   ├── top_final.v
│   ├── top_final_pg.v
│   ├── top_final.sdf
│   ├── top_final.odb
│   └── top_final.gds
└── reports/
│   ├── pre_cts_hold.rpt
│   ├── pre_cts_setup.rpt
│   └── pre_cts_skew.rpt  
└── signoff/
│   ├── drc
│     ├── drc.log
│     ├── drc.lyrdb
│     ├── drc_full.py
│     ├── extract_top.py
│     ├── Top_only.gds
│   ├── lvs
│     ├── clean_gds.py
│     ├── lvs.log
│     ├── lvs.tcl
│     ├── make_cdl.py
│     ├── patch_deck.py
│     ├── sky130hd_fixed.lylvs
│     ├── Top.lvsdb
│     ├── Top_extracted.cir
│     ├── top_lvs.gds
│     ├── Top_lvs.cdl
│   ├── Top_final.cdl
│   ├── cdl.log
│   ├── top_final.sdf
│   ├── top_final.odb
│             
```

---

## Running it


**Tools:** Yosys, Icarus Verilog, GTKWave, OpenROAD (with OpenSTA), KLayout  
**PDK:** SkyWater Sky130 HD (`sky130_fd_sc_hd`)

**Flow order:** RTL simulation → synthesis → gate-level simulation → floorplan → PDN → placement → CTS → routing → PEX and STA → GDS export → DRC

Scripts and notes for each stage are in the stage folders. Update the PDK paths in the scripts to match your setup before running.
```
