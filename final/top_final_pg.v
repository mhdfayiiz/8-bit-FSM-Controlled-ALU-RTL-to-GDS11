module Top (carry,
    clk,
    done,
    overflow_flag,
    reset,
    start,
    zero_flag,
    VDD,
    VSS,
    A_in,
    B_in,
    opcode,
    result_out);
 output carry;
 input clk;
 output done;
 output overflow_flag;
 input reset;
 input start;
 output zero_flag;
 inout VDD;
 inout VSS;
 input [7:0] A_in;
 input [7:0] B_in;
 input [2:0] opcode;
 output [7:0] result_out;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire _116_;
 wire _117_;
 wire _118_;
 wire _119_;
 wire _120_;
 wire _121_;
 wire _122_;
 wire _123_;
 wire _124_;
 wire _125_;
 wire _126_;
 wire _127_;
 wire _128_;
 wire _129_;
 wire _130_;
 wire _131_;
 wire _132_;
 wire _133_;
 wire _134_;
 wire _135_;
 wire _136_;
 wire _137_;
 wire _138_;
 wire _139_;
 wire _140_;
 wire _141_;
 wire _142_;
 wire _143_;
 wire _144_;
 wire _145_;
 wire _146_;
 wire _147_;
 wire _148_;
 wire _149_;
 wire _150_;
 wire _151_;
 wire _152_;
 wire _153_;
 wire _154_;
 wire _155_;
 wire _156_;
 wire _157_;
 wire _158_;
 wire _159_;
 wire _160_;
 wire _161_;
 wire _162_;
 wire _163_;
 wire _164_;
 wire _165_;
 wire _166_;
 wire _167_;
 wire _168_;
 wire _169_;
 wire _170_;
 wire _171_;
 wire _172_;
 wire _173_;
 wire _174_;
 wire _175_;
 wire _176_;
 wire _177_;
 wire _178_;
 wire clknet_0_clk;
 wire net2;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire [1:0] \cu_unit.next_state ;
 wire [1:0] \cu_unit.state ;
 wire [7:0] \reg_unit.A_out ;
 wire [7:0] \reg_unit.B_out ;
 wire [7:0] \reg_unit.result_out ;

 sky130_fd_sc_hd__fill_8 FILLER_0_1 ();
 sky130_fd_sc_hd__fill_8 FILLER_0_102 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_118 ();
 sky130_fd_sc_hd__fill_8 FILLER_0_121 ();
 sky130_fd_sc_hd__fill_8 FILLER_0_129 ();
 sky130_fd_sc_hd__fill_8 FILLER_0_137 ();
 sky130_fd_sc_hd__fill_4 FILLER_0_145 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_149 ();
 sky130_fd_sc_hd__fill_8 FILLER_0_17 ();
 sky130_fd_sc_hd__fill_4 FILLER_0_25 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_31 ();
 sky130_fd_sc_hd__fill_8 FILLER_0_41 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_49 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_51 ();
 sky130_fd_sc_hd__fill_8 FILLER_0_61 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_69 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_71 ();
 sky130_fd_sc_hd__fill_8 FILLER_0_80 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_88 ();
 sky130_fd_sc_hd__fill_8 FILLER_0_9 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_91 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_93 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_1 ();
 sky130_fd_sc_hd__fill_8 FILLER_10_10 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_107 ();
 sky130_fd_sc_hd__fill_4 FILLER_10_112 ();
 sky130_fd_sc_hd__fill_4 FILLER_10_124 ();
 sky130_fd_sc_hd__fill_4 FILLER_10_138 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_142 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_147 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_149 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_18 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_29 ();
 sky130_fd_sc_hd__fill_8 FILLER_10_31 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_46 ();
 sky130_fd_sc_hd__fill_8 FILLER_10_54 ();
 sky130_fd_sc_hd__fill_8 FILLER_10_62 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_94 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_96 ();
 sky130_fd_sc_hd__fill_8 FILLER_11_1 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_102 ();
 sky130_fd_sc_hd__fill_8 FILLER_11_107 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_11 ();
 sky130_fd_sc_hd__fill_4 FILLER_11_115 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_119 ();
 sky130_fd_sc_hd__fill_8 FILLER_11_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_149 ();
 sky130_fd_sc_hd__fill_4 FILLER_11_19 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_27 ();
 sky130_fd_sc_hd__fill_4 FILLER_11_39 ();
 sky130_fd_sc_hd__fill_8 FILLER_11_50 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_58 ();
 sky130_fd_sc_hd__fill_4 FILLER_11_61 ();
 sky130_fd_sc_hd__fill_4 FILLER_11_73 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_77 ();
 sky130_fd_sc_hd__fill_8 FILLER_11_86 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_9 ();
 sky130_fd_sc_hd__fill_8 FILLER_11_94 ();
 sky130_fd_sc_hd__fill_8 FILLER_12_107 ();
 sky130_fd_sc_hd__fill_4 FILLER_12_115 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_119 ();
 sky130_fd_sc_hd__fill_8 FILLER_12_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_149 ();
 sky130_fd_sc_hd__fill_8 FILLER_12_31 ();
 sky130_fd_sc_hd__fill_8 FILLER_12_48 ();
 sky130_fd_sc_hd__fill_4 FILLER_12_56 ();
 sky130_fd_sc_hd__fill_8 FILLER_12_70 ();
 sky130_fd_sc_hd__fill_8 FILLER_12_78 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_9 ();
 sky130_fd_sc_hd__fill_8 FILLER_12_91 ();
 sky130_fd_sc_hd__fill_8 FILLER_12_99 ();
 sky130_fd_sc_hd__fill_8 FILLER_13_1 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_102 ();
 sky130_fd_sc_hd__fill_8 FILLER_13_108 ();
 sky130_fd_sc_hd__fill_4 FILLER_13_116 ();
 sky130_fd_sc_hd__fill_4 FILLER_13_121 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_125 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_130 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_132 ();
 sky130_fd_sc_hd__fill_4 FILLER_13_140 ();
 sky130_fd_sc_hd__fill_4 FILLER_13_147 ();
 sky130_fd_sc_hd__fill_8 FILLER_13_17 ();
 sky130_fd_sc_hd__fill_8 FILLER_13_25 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_33 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_41 ();
 sky130_fd_sc_hd__fill_8 FILLER_13_50 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_58 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_61 ();
 sky130_fd_sc_hd__fill_8 FILLER_13_70 ();
 sky130_fd_sc_hd__fill_4 FILLER_13_78 ();
 sky130_fd_sc_hd__fill_8 FILLER_13_9 ();
 sky130_fd_sc_hd__fill_8 FILLER_13_90 ();
 sky130_fd_sc_hd__fill_4 FILLER_13_98 ();
 sky130_fd_sc_hd__fill_8 FILLER_14_1 ();
 sky130_fd_sc_hd__fill_4 FILLER_14_112 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_116 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_118 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_123 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_127 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_129 ();
 sky130_fd_sc_hd__fill_4 FILLER_14_18 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_22 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_27 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_29 ();
 sky130_fd_sc_hd__fill_4 FILLER_14_31 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_35 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_42 ();
 sky130_fd_sc_hd__fill_4 FILLER_14_47 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_51 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_59 ();
 sky130_fd_sc_hd__fill_4 FILLER_14_83 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_87 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_89 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_9 ();
 sky130_fd_sc_hd__fill_4 FILLER_14_91 ();
 sky130_fd_sc_hd__fill_8 FILLER_15_104 ();
 sky130_fd_sc_hd__fill_8 FILLER_15_112 ();
 sky130_fd_sc_hd__fill_8 FILLER_15_121 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_129 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_150 ();
 sky130_fd_sc_hd__fill_8 FILLER_15_41 ();
 sky130_fd_sc_hd__fill_8 FILLER_15_49 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_59 ();
 sky130_fd_sc_hd__fill_4 FILLER_15_61 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_65 ();
 sky130_fd_sc_hd__fill_8 FILLER_15_71 ();
 sky130_fd_sc_hd__fill_8 FILLER_15_79 ();
 sky130_fd_sc_hd__fill_8 FILLER_15_87 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_9 ();
 sky130_fd_sc_hd__fill_4 FILLER_15_95 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_99 ();
 sky130_fd_sc_hd__fill_8 FILLER_16_1 ();
 sky130_fd_sc_hd__fill_8 FILLER_16_104 ();
 sky130_fd_sc_hd__fill_4 FILLER_16_112 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_116 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_125 ();
 sky130_fd_sc_hd__fill_4 FILLER_16_130 ();
 sky130_fd_sc_hd__fill_4 FILLER_16_140 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_147 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_149 ();
 sky130_fd_sc_hd__fill_8 FILLER_16_17 ();
 sky130_fd_sc_hd__fill_4 FILLER_16_25 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_31 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_38 ();
 sky130_fd_sc_hd__fill_8 FILLER_16_48 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_56 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_58 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_67 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_69 ();
 sky130_fd_sc_hd__fill_4 FILLER_16_74 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_78 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_80 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_85 ();
 sky130_fd_sc_hd__fill_8 FILLER_16_9 ();
 sky130_fd_sc_hd__fill_8 FILLER_16_96 ();
 sky130_fd_sc_hd__fill_8 FILLER_17_1 ();
 sky130_fd_sc_hd__fill_8 FILLER_17_106 ();
 sky130_fd_sc_hd__fill_4 FILLER_17_114 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_118 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_13 ();
 sky130_fd_sc_hd__fill_8 FILLER_17_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_149 ();
 sky130_fd_sc_hd__fill_8 FILLER_17_27 ();
 sky130_fd_sc_hd__fill_4 FILLER_17_35 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_53 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_59 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_61 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_68 ();
 sky130_fd_sc_hd__fill_4 FILLER_17_73 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_77 ();
 sky130_fd_sc_hd__fill_8 FILLER_17_86 ();
 sky130_fd_sc_hd__fill_4 FILLER_17_9 ();
 sky130_fd_sc_hd__fill_4 FILLER_17_94 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_98 ();
 sky130_fd_sc_hd__fill_8 FILLER_18_114 ();
 sky130_fd_sc_hd__fill_8 FILLER_18_122 ();
 sky130_fd_sc_hd__fill_8 FILLER_18_130 ();
 sky130_fd_sc_hd__fill_8 FILLER_18_138 ();
 sky130_fd_sc_hd__fill_4 FILLER_18_146 ();
 sky130_fd_sc_hd__fill_8 FILLER_18_31 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_39 ();
 sky130_fd_sc_hd__fill_8 FILLER_18_47 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_55 ();
 sky130_fd_sc_hd__fill_8 FILLER_18_59 ();
 sky130_fd_sc_hd__fill_4 FILLER_18_84 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_88 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_9 ();
 sky130_fd_sc_hd__fill_4 FILLER_18_91 ();
 sky130_fd_sc_hd__fill_8 FILLER_19_1 ();
 sky130_fd_sc_hd__fill_8 FILLER_19_105 ();
 sky130_fd_sc_hd__fill_4 FILLER_19_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_117 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_119 ();
 sky130_fd_sc_hd__fill_8 FILLER_19_121 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_129 ();
 sky130_fd_sc_hd__fill_8 FILLER_19_134 ();
 sky130_fd_sc_hd__fill_8 FILLER_19_142 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_150 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_17 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_38 ();
 sky130_fd_sc_hd__fill_8 FILLER_19_48 ();
 sky130_fd_sc_hd__fill_4 FILLER_19_56 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_61 ();
 sky130_fd_sc_hd__fill_8 FILLER_19_81 ();
 sky130_fd_sc_hd__fill_8 FILLER_19_89 ();
 sky130_fd_sc_hd__fill_8 FILLER_19_9 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_97 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_1 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_101 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_109 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_117 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_119 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_121 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_129 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_137 ();
 sky130_fd_sc_hd__fill_4 FILLER_1_145 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_149 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_17 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_25 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_33 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_41 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_49 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_59 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_61 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_69 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_77 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_85 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_9 ();
 sky130_fd_sc_hd__fill_8 FILLER_1_93 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_105 ();
 sky130_fd_sc_hd__fill_4 FILLER_20_117 ();
 sky130_fd_sc_hd__fill_8 FILLER_20_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_149 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_17 ();
 sky130_fd_sc_hd__fill_4 FILLER_20_31 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_35 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_63 ();
 sky130_fd_sc_hd__fill_4 FILLER_20_78 ();
 sky130_fd_sc_hd__fill_8 FILLER_20_9 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_99 ();
 sky130_fd_sc_hd__fill_8 FILLER_21_1 ();
 sky130_fd_sc_hd__fill_4 FILLER_21_116 ();
 sky130_fd_sc_hd__fill_4 FILLER_21_121 ();
 sky130_fd_sc_hd__fill_8 FILLER_21_134 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_142 ();
 sky130_fd_sc_hd__fill_8 FILLER_21_17 ();
 sky130_fd_sc_hd__fill_8 FILLER_21_25 ();
 sky130_fd_sc_hd__fill_4 FILLER_21_33 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_37 ();
 sky130_fd_sc_hd__fill_8 FILLER_21_41 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_49 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_54 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_56 ();
 sky130_fd_sc_hd__fill_4 FILLER_21_61 ();
 sky130_fd_sc_hd__fill_8 FILLER_21_9 ();
 sky130_fd_sc_hd__fill_4 FILLER_21_92 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_96 ();
 sky130_fd_sc_hd__fill_8 FILLER_22_1 ();
 sky130_fd_sc_hd__fill_8 FILLER_22_110 ();
 sky130_fd_sc_hd__fill_8 FILLER_22_118 ();
 sky130_fd_sc_hd__fill_8 FILLER_22_126 ();
 sky130_fd_sc_hd__fill_8 FILLER_22_134 ();
 sky130_fd_sc_hd__fill_8 FILLER_22_142 ();
 sky130_fd_sc_hd__fill_8 FILLER_22_17 ();
 sky130_fd_sc_hd__fill_4 FILLER_22_25 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_29 ();
 sky130_fd_sc_hd__fill_8 FILLER_22_31 ();
 sky130_fd_sc_hd__fill_8 FILLER_22_39 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_47 ();
 sky130_fd_sc_hd__fill_4 FILLER_22_68 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_75 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_77 ();
 sky130_fd_sc_hd__fill_8 FILLER_22_81 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_89 ();
 sky130_fd_sc_hd__fill_8 FILLER_22_9 ();
 sky130_fd_sc_hd__fill_8 FILLER_22_91 ();
 sky130_fd_sc_hd__fill_8 FILLER_22_99 ();
 sky130_fd_sc_hd__fill_8 FILLER_23_1 ();
 sky130_fd_sc_hd__fill_4 FILLER_23_116 ();
 sky130_fd_sc_hd__fill_8 FILLER_23_121 ();
 sky130_fd_sc_hd__fill_8 FILLER_23_129 ();
 sky130_fd_sc_hd__fill_8 FILLER_23_137 ();
 sky130_fd_sc_hd__fill_4 FILLER_23_145 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_149 ();
 sky130_fd_sc_hd__fill_8 FILLER_23_17 ();
 sky130_fd_sc_hd__fill_8 FILLER_23_25 ();
 sky130_fd_sc_hd__fill_8 FILLER_23_33 ();
 sky130_fd_sc_hd__fill_8 FILLER_23_41 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_49 ();
 sky130_fd_sc_hd__fill_8 FILLER_23_61 ();
 sky130_fd_sc_hd__fill_8 FILLER_23_84 ();
 sky130_fd_sc_hd__fill_8 FILLER_23_9 ();
 sky130_fd_sc_hd__fill_4 FILLER_23_92 ();
 sky130_fd_sc_hd__fill_8 FILLER_24_1 ();
 sky130_fd_sc_hd__fill_8 FILLER_24_112 ();
 sky130_fd_sc_hd__fill_8 FILLER_24_121 ();
 sky130_fd_sc_hd__fill_8 FILLER_24_129 ();
 sky130_fd_sc_hd__fill_8 FILLER_24_137 ();
 sky130_fd_sc_hd__fill_4 FILLER_24_145 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_149 ();
 sky130_fd_sc_hd__fill_8 FILLER_24_17 ();
 sky130_fd_sc_hd__fill_4 FILLER_24_25 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_29 ();
 sky130_fd_sc_hd__fill_8 FILLER_24_31 ();
 sky130_fd_sc_hd__fill_8 FILLER_24_47 ();
 sky130_fd_sc_hd__fill_4 FILLER_24_55 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_59 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_89 ();
 sky130_fd_sc_hd__fill_8 FILLER_24_9 ();
 sky130_fd_sc_hd__fill_4 FILLER_24_91 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_1 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_107 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_115 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_123 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_131 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_139 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_147 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_149 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_17 ();
 sky130_fd_sc_hd__fill_4 FILLER_2_25 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_29 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_31 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_39 ();
 sky130_fd_sc_hd__fill_4 FILLER_2_47 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_53 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_57 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_65 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_73 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_81 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_89 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_9 ();
 sky130_fd_sc_hd__fill_4 FILLER_2_91 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_95 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_99 ();
 sky130_fd_sc_hd__fill_8 FILLER_3_1 ();
 sky130_fd_sc_hd__fill_8 FILLER_3_106 ();
 sky130_fd_sc_hd__fill_4 FILLER_3_114 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_118 ();
 sky130_fd_sc_hd__fill_8 FILLER_3_121 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_129 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_150 ();
 sky130_fd_sc_hd__fill_8 FILLER_3_17 ();
 sky130_fd_sc_hd__fill_4 FILLER_3_25 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_29 ();
 sky130_fd_sc_hd__fill_4 FILLER_3_34 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_38 ();
 sky130_fd_sc_hd__fill_8 FILLER_3_61 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_69 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_73 ();
 sky130_fd_sc_hd__fill_8 FILLER_3_78 ();
 sky130_fd_sc_hd__fill_8 FILLER_3_9 ();
 sky130_fd_sc_hd__fill_8 FILLER_4_1 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_103 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_105 ();
 sky130_fd_sc_hd__fill_8 FILLER_4_118 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_126 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_128 ();
 sky130_fd_sc_hd__fill_4 FILLER_4_136 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_140 ();
 sky130_fd_sc_hd__fill_4 FILLER_4_144 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_148 ();
 sky130_fd_sc_hd__fill_8 FILLER_4_17 ();
 sky130_fd_sc_hd__fill_4 FILLER_4_25 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_29 ();
 sky130_fd_sc_hd__fill_8 FILLER_4_31 ();
 sky130_fd_sc_hd__fill_8 FILLER_4_42 ();
 sky130_fd_sc_hd__fill_4 FILLER_4_59 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_63 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_88 ();
 sky130_fd_sc_hd__fill_8 FILLER_4_9 ();
 sky130_fd_sc_hd__fill_8 FILLER_5_1 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_121 ();
 sky130_fd_sc_hd__fill_8 FILLER_5_134 ();
 sky130_fd_sc_hd__fill_8 FILLER_5_142 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_150 ();
 sky130_fd_sc_hd__fill_8 FILLER_5_17 ();
 sky130_fd_sc_hd__fill_8 FILLER_5_49 ();
 sky130_fd_sc_hd__fill_4 FILLER_5_61 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_65 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_67 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_72 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_79 ();
 sky130_fd_sc_hd__fill_4 FILLER_5_89 ();
 sky130_fd_sc_hd__fill_8 FILLER_5_9 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_93 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_99 ();
 sky130_fd_sc_hd__fill_8 FILLER_6_1 ();
 sky130_fd_sc_hd__fill_8 FILLER_6_103 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_13 ();
 sky130_fd_sc_hd__fill_8 FILLER_6_132 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_140 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_142 ();
 sky130_fd_sc_hd__fill_4 FILLER_6_146 ();
 sky130_fd_sc_hd__fill_4 FILLER_6_26 ();
 sky130_fd_sc_hd__fill_4 FILLER_6_31 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_35 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_48 ();
 sky130_fd_sc_hd__fill_4 FILLER_6_76 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_89 ();
 sky130_fd_sc_hd__fill_4 FILLER_6_9 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_91 ();
 sky130_fd_sc_hd__fill_8 FILLER_7_105 ();
 sky130_fd_sc_hd__fill_4 FILLER_7_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_124 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_126 ();
 sky130_fd_sc_hd__fill_4 FILLER_7_135 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_148 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_150 ();
 sky130_fd_sc_hd__fill_8 FILLER_7_30 ();
 sky130_fd_sc_hd__fill_4 FILLER_7_38 ();
 sky130_fd_sc_hd__fill_8 FILLER_7_48 ();
 sky130_fd_sc_hd__fill_4 FILLER_7_56 ();
 sky130_fd_sc_hd__fill_4 FILLER_7_61 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_65 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_72 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_74 ();
 sky130_fd_sc_hd__fill_8 FILLER_7_78 ();
 sky130_fd_sc_hd__fill_4 FILLER_7_86 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_9 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_90 ();
 sky130_fd_sc_hd__fill_8 FILLER_8_1 ();
 sky130_fd_sc_hd__fill_4 FILLER_8_108 ();
 sky130_fd_sc_hd__fill_4 FILLER_8_116 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_120 ();
 sky130_fd_sc_hd__fill_8 FILLER_8_17 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_25 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_29 ();
 sky130_fd_sc_hd__fill_8 FILLER_8_31 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_45 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_47 ();
 sky130_fd_sc_hd__fill_4 FILLER_8_54 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_58 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_60 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_75 ();
 sky130_fd_sc_hd__fill_4 FILLER_8_86 ();
 sky130_fd_sc_hd__fill_8 FILLER_8_9 ();
 sky130_fd_sc_hd__fill_4 FILLER_8_91 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_95 ();
 sky130_fd_sc_hd__fill_8 FILLER_9_1 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_103 ();
 sky130_fd_sc_hd__fill_8 FILLER_9_109 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_117 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_119 ();
 sky130_fd_sc_hd__fill_8 FILLER_9_121 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_129 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_13 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_150 ();
 sky130_fd_sc_hd__fill_8 FILLER_9_36 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_44 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_46 ();
 sky130_fd_sc_hd__fill_8 FILLER_9_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_59 ();
 sky130_fd_sc_hd__fill_8 FILLER_9_64 ();
 sky130_fd_sc_hd__fill_4 FILLER_9_72 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_80 ();
 sky130_fd_sc_hd__fill_8 FILLER_9_87 ();
 sky130_fd_sc_hd__fill_4 FILLER_9_9 ();
 sky130_fd_sc_hd__fill_8 FILLER_9_95 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_0_Left_25 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_0_Right_0 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_10_Left_35 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_10_Right_10 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_11_Left_36 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_11_Right_11 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_12_Left_37 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_12_Right_12 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_13_Left_38 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_13_Right_13 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_14_Left_39 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_14_Right_14 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_15_Left_40 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_15_Right_15 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_16_Left_41 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_16_Right_16 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_17_Left_42 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_17_Right_17 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_18_Left_43 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_18_Right_18 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_19_Left_44 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_19_Right_19 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_1_Left_26 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_1_Right_1 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_20_Left_45 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_20_Right_20 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_21_Left_46 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_21_Right_21 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_22_Left_47 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_22_Right_22 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_23_Left_48 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_23_Right_23 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_24_Left_49 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_24_Right_24 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_2_Left_27 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_2_Right_2 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_3_Left_28 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_3_Right_3 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_4_Left_29 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_4_Right_4 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_5_Left_30 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_5_Right_5 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_6_Left_31 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_6_Right_6 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_7_Left_32 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_7_Right_7 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_8_Left_33 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_8_Right_8 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_9_Left_34 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 PHY_EDGE_ROW_9_Right_9 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_50 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_51 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_52 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_53 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_54 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_77 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_78 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_79 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_80 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_81 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_82 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_83 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_84 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_85 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_86 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_87 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_88 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_89 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_90 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_91 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_92 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_93 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_94 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_95 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_96 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_97 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_98 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_99 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_100 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_101 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_55 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_56 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_102 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_103 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_104 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_105 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_106 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_107 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_108 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_109 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_110 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_111 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_112 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_113 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_114 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_115 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_116 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_57 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_58 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_59 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_60 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_61 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_62 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_63 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_64 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_65 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_66 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_67 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_68 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_69 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_70 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_71 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_72 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_73 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_74 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_75 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_76 (.VGND(VSS),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _179_ (.A(\reg_unit.A_out [1]),
    .Y(_050_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _180_ (.A(\reg_unit.A_out [2]),
    .Y(_051_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _181_ (.A(\reg_unit.A_out [3]),
    .Y(_052_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _182_ (.A(\reg_unit.A_out [4]),
    .Y(_053_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _183_ (.A(\reg_unit.A_out [5]),
    .Y(_054_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _184_ (.A(\reg_unit.A_out [6]),
    .Y(_055_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _185_ (.A(reset),
    .Y(_012_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _186_ (.A(\cu_unit.state [0]),
    .SLEEP(\cu_unit.state [1]),
    .X(_056_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__mux2_1 _187_ (.A0(\reg_unit.B_out [7]),
    .A1(net19),
    .S(net2),
    .X(_035_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__mux2_1 _188_ (.A0(\reg_unit.A_out [7]),
    .A1(net10),
    .S(net2),
    .X(_034_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__and2_0 _189_ (.A(\cu_unit.state [0]),
    .B(\cu_unit.state [1]),
    .X(_057_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _190_ (.A(\cu_unit.state [0]),
    .B(\cu_unit.state [1]),
    .Y(_058_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _191_ (.A(opcode[1]),
    .B(opcode[2]),
    .Y(_059_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__and2_0 _192_ (.A(opcode[0]),
    .B(_059_),
    .X(_060_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _193_ (.A(opcode[0]),
    .B(_059_),
    .Y(_061_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _194_ (.A(\reg_unit.B_out [7]),
    .B(\reg_unit.A_out [7]),
    .Y(_062_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _195_ (.A(\reg_unit.B_out [7]),
    .B(\reg_unit.A_out [7]),
    .Y(_063_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2b_1 _196_ (.A(_062_),
    .B_N(_063_),
    .Y(_064_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _197_ (.A(\reg_unit.B_out [6]),
    .B(\reg_unit.A_out [6]),
    .Y(_065_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _198_ (.A(\reg_unit.B_out [6]),
    .B(\reg_unit.A_out [6]),
    .Y(_066_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _199_ (.A(_065_),
    .SLEEP(_066_),
    .X(_067_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _200_ (.A(\reg_unit.B_out [5]),
    .B(\reg_unit.A_out [5]),
    .Y(_068_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xnor2_1 _201_ (.A(\reg_unit.B_out [5]),
    .B(\reg_unit.A_out [5]),
    .Y(_069_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _202_ (.A(\reg_unit.B_out [4]),
    .B(\reg_unit.A_out [4]),
    .Y(_070_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 _203_ (.A(\reg_unit.B_out [4]),
    .SLEEP(\reg_unit.A_out [4]),
    .X(_071_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _204_ (.A(\reg_unit.B_out [4]),
    .B(\reg_unit.A_out [4]),
    .Y(_072_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _205_ (.A(_071_),
    .B(_072_),
    .Y(_073_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _206_ (.A(\reg_unit.B_out [3]),
    .B(\reg_unit.A_out [3]),
    .Y(_074_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xor2_1 _207_ (.A(\reg_unit.B_out [3]),
    .B(\reg_unit.A_out [3]),
    .X(_075_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _208_ (.A(\reg_unit.B_out [2]),
    .B(\reg_unit.A_out [2]),
    .Y(_076_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _209_ (.A(\reg_unit.B_out [2]),
    .B(\reg_unit.A_out [2]),
    .Y(_077_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2b_1 _210_ (.A(_076_),
    .B_N(_077_),
    .Y(_078_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _211_ (.A(\reg_unit.B_out [1]),
    .B(\reg_unit.A_out [1]),
    .Y(_079_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _212_ (.A(\reg_unit.B_out [1]),
    .B(\reg_unit.A_out [1]),
    .Y(_080_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2b_1 _213_ (.A_N(_079_),
    .B(_080_),
    .Y(_081_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _214_ (.A(\reg_unit.B_out [0]),
    .B(\reg_unit.A_out [0]),
    .Y(_082_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _215_ (.A(\reg_unit.B_out [0]),
    .B(\reg_unit.A_out [0]),
    .Y(_083_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _216_ (.A(_082_),
    .SLEEP(_083_),
    .X(_084_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _217_ (.A(\reg_unit.B_out [0]),
    .SLEEP(\reg_unit.A_out [0]),
    .X(_085_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__maj3_1 _218_ (.A(\reg_unit.B_out [1]),
    .B(_050_),
    .C(_085_),
    .X(_086_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__maj3_1 _219_ (.A(\reg_unit.B_out [2]),
    .B(_051_),
    .C(_086_),
    .X(_087_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__maj3_1 _220_ (.A(\reg_unit.B_out [3]),
    .B(_052_),
    .C(_087_),
    .X(_088_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__maj3_1 _221_ (.A(\reg_unit.B_out [4]),
    .B(_053_),
    .C(_088_),
    .X(_089_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__maj3_1 _222_ (.A(\reg_unit.B_out [5]),
    .B(_054_),
    .C(_089_),
    .X(_090_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__maj3_1 _223_ (.A(\reg_unit.B_out [6]),
    .B(_055_),
    .C(_090_),
    .X(_091_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _224_ (.A(\reg_unit.B_out [7]),
    .SLEEP(\reg_unit.A_out [7]),
    .X(_092_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2b_1 _225_ (.A_N(\reg_unit.B_out [7]),
    .B(\reg_unit.A_out [7]),
    .Y(_093_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xnor2_1 _226_ (.A(_064_),
    .B(_091_),
    .Y(_094_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a21oi_1 _227_ (.A1(_080_),
    .A2(_082_),
    .B1(_079_),
    .Y(_095_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _228_ (.A(_078_),
    .B(_095_),
    .Y(_096_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a22oi_1 _229_ (.A1(\reg_unit.B_out [2]),
    .A2(\reg_unit.A_out [2]),
    .B1(\reg_unit.A_out [3]),
    .B2(\reg_unit.B_out [3]),
    .Y(_097_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a21oi_1 _230_ (.A1(_096_),
    .A2(_097_),
    .B1(_074_),
    .Y(_098_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand3_1 _231_ (.A(_071_),
    .B(_072_),
    .C(_098_),
    .Y(_099_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a22oi_1 _232_ (.A1(\reg_unit.B_out [4]),
    .A2(\reg_unit.A_out [4]),
    .B1(\reg_unit.A_out [5]),
    .B2(\reg_unit.B_out [5]),
    .Y(_100_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a21oi_1 _233_ (.A1(_099_),
    .A2(_100_),
    .B1(_068_),
    .Y(_101_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a21boi_0 _234_ (.A1(_067_),
    .A2(_101_),
    .B1_N(_065_),
    .Y(_102_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xor2_1 _235_ (.A(_064_),
    .B(_102_),
    .X(_103_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor3_1 _236_ (.A(opcode[1]),
    .B(opcode[0]),
    .C(opcode[2]),
    .Y(_104_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__or3_1 _237_ (.A(opcode[1]),
    .B(opcode[0]),
    .C(opcode[2]),
    .X(_105_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _238_ (.A(opcode[1]),
    .SLEEP(opcode[2]),
    .X(_106_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _239_ (.A(opcode[0]),
    .B(_106_),
    .Y(_107_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _240_ (.A(_106_),
    .SLEEP(opcode[0]),
    .X(_108_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2b_1 _241_ (.A_N(opcode[0]),
    .B(_106_),
    .Y(_109_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o22ai_1 _242_ (.A1(_103_),
    .A2(_105_),
    .B1(_107_),
    .B2(_062_),
    .Y(_110_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o221ai_1 _243_ (.A1(_061_),
    .A2(_094_),
    .B1(_109_),
    .B2(_063_),
    .C1(_057_),
    .Y(_111_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o22a_1 _244_ (.A1(\reg_unit.result_out [7]),
    .A2(_057_),
    .B1(_110_),
    .B2(_111_),
    .X(_033_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__mux2_1 _245_ (.A0(\reg_unit.B_out [0]),
    .A1(net15),
    .S(net2),
    .X(_032_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__mux2_1 _246_ (.A0(\reg_unit.B_out [1]),
    .A1(net16),
    .S(net2),
    .X(_031_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__mux2_1 _247_ (.A0(\reg_unit.B_out [2]),
    .A1(net9),
    .S(net2),
    .X(_030_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__mux2_1 _248_ (.A0(\reg_unit.B_out [3]),
    .A1(net14),
    .S(net2),
    .X(_029_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__mux2_1 _249_ (.A0(\reg_unit.B_out [4]),
    .A1(net13),
    .S(net2),
    .X(_028_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__mux2_1 _250_ (.A0(\reg_unit.B_out [5]),
    .A1(net18),
    .S(net2),
    .X(_027_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__mux2_1 _251_ (.A0(\reg_unit.B_out [6]),
    .A1(net11),
    .S(net2),
    .X(_026_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__mux2_1 _252_ (.A0(\reg_unit.A_out [0]),
    .A1(net17),
    .S(net2),
    .X(_049_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _253_ (.A(net7),
    .B(net2),
    .Y(_112_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _254_ (.A1(_050_),
    .A2(net2),
    .B1(_112_),
    .Y(_048_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _255_ (.A(net6),
    .B(net2),
    .Y(_113_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _256_ (.A1(_051_),
    .A2(net2),
    .B1(_113_),
    .Y(_047_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _257_ (.A(net3),
    .B(net2),
    .Y(_114_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _258_ (.A1(_052_),
    .A2(net2),
    .B1(_114_),
    .Y(_046_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _259_ (.A(net5),
    .B(net2),
    .Y(_115_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _260_ (.A1(_053_),
    .A2(net2),
    .B1(_115_),
    .Y(_045_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _261_ (.A(net8),
    .B(net2),
    .Y(_116_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _262_ (.A1(_054_),
    .A2(net2),
    .B1(_116_),
    .Y(_044_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _263_ (.A(net4),
    .B(net2),
    .Y(_117_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _264_ (.A1(_055_),
    .A2(net2),
    .B1(_117_),
    .Y(_043_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o22ai_1 _265_ (.A1(_083_),
    .A2(_107_),
    .B1(_109_),
    .B2(_082_),
    .Y(_118_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a21oi_1 _266_ (.A1(_059_),
    .A2(_084_),
    .B1(_118_),
    .Y(_119_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _267_ (.A(\reg_unit.result_out [0]),
    .B(_058_),
    .Y(_120_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _268_ (.A1(_058_),
    .A2(_119_),
    .B1(_120_),
    .Y(_042_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xnor2_1 _269_ (.A(_081_),
    .B(_085_),
    .Y(_121_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xnor2_1 _270_ (.A(_081_),
    .B(_082_),
    .Y(_122_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _271_ (.A(_105_),
    .B(_122_),
    .Y(_123_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o22ai_1 _272_ (.A1(_079_),
    .A2(_107_),
    .B1(_109_),
    .B2(_080_),
    .Y(_124_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a211oi_1 _273_ (.A1(_060_),
    .A2(_121_),
    .B1(_123_),
    .C1(_124_),
    .Y(_125_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _274_ (.A(\reg_unit.result_out [1]),
    .B(_058_),
    .Y(_126_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _275_ (.A1(_058_),
    .A2(_125_),
    .B1(_126_),
    .Y(_041_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xnor2_1 _276_ (.A(_078_),
    .B(_086_),
    .Y(_127_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _277_ (.A(_061_),
    .B(_127_),
    .Y(_128_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xnor2_1 _278_ (.A(_078_),
    .B(_095_),
    .Y(_129_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o22ai_1 _279_ (.A1(_076_),
    .A2(_107_),
    .B1(_109_),
    .B2(_077_),
    .Y(_130_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _280_ (.A1(_105_),
    .A2(_129_),
    .B1(_057_),
    .Y(_131_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o32a_1 _281_ (.A1(_128_),
    .A2(_130_),
    .A3(_131_),
    .B1(_057_),
    .B2(\reg_unit.result_out [2]),
    .X(_040_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xnor2_1 _282_ (.A(_075_),
    .B(_087_),
    .Y(_132_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _283_ (.A(_077_),
    .B(_096_),
    .Y(_133_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xor2_1 _284_ (.A(_075_),
    .B(_133_),
    .X(_134_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _285_ (.A(_104_),
    .B(_134_),
    .Y(_135_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _286_ (.A1(_074_),
    .A2(_107_),
    .B1(_135_),
    .Y(_136_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a31oi_1 _287_ (.A1(\reg_unit.B_out [3]),
    .A2(\reg_unit.A_out [3]),
    .A3(_108_),
    .B1(_058_),
    .Y(_137_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _288_ (.A1(_061_),
    .A2(_132_),
    .B1(_137_),
    .Y(_138_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o22a_1 _289_ (.A1(\reg_unit.result_out [3]),
    .A2(_057_),
    .B1(_136_),
    .B2(_138_),
    .X(_039_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _290_ (.A(\reg_unit.result_out [4]),
    .B(_057_),
    .Y(_139_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xor2_1 _291_ (.A(_073_),
    .B(_088_),
    .X(_140_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _292_ (.A(_061_),
    .B(_140_),
    .Y(_141_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xnor2_1 _293_ (.A(_073_),
    .B(_098_),
    .Y(_142_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _294_ (.A(opcode[0]),
    .B(_071_),
    .Y(_143_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _295_ (.A(_072_),
    .B(_143_),
    .Y(_144_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a221oi_1 _296_ (.A1(_104_),
    .A2(_142_),
    .B1(_144_),
    .B2(_106_),
    .C1(_141_),
    .Y(_145_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a21oi_1 _297_ (.A1(_057_),
    .A2(_145_),
    .B1(_139_),
    .Y(_038_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xor2_1 _298_ (.A(_069_),
    .B(_089_),
    .X(_146_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _299_ (.A(_072_),
    .B(_099_),
    .Y(_147_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xnor2_1 _300_ (.A(_069_),
    .B(_147_),
    .Y(_148_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a31oi_1 _301_ (.A1(\reg_unit.B_out [5]),
    .A2(\reg_unit.A_out [5]),
    .A3(_108_),
    .B1(_058_),
    .Y(_149_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _302_ (.A1(_068_),
    .A2(_107_),
    .B1(_149_),
    .Y(_150_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a21oi_1 _303_ (.A1(_104_),
    .A2(_148_),
    .B1(_150_),
    .Y(_151_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _304_ (.A1(_061_),
    .A2(_146_),
    .B1(_151_),
    .Y(_152_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21a_1 _305_ (.A1(\reg_unit.result_out [5]),
    .A2(_057_),
    .B1(_152_),
    .X(_037_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _306_ (.A(\reg_unit.result_out [6]),
    .B(_057_),
    .Y(_153_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xor2_1 _307_ (.A(_067_),
    .B(_090_),
    .X(_154_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xor2_1 _308_ (.A(_067_),
    .B(_101_),
    .X(_155_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _309_ (.A(_065_),
    .B(_109_),
    .Y(_156_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _310_ (.A1(_066_),
    .A2(_107_),
    .B1(_057_),
    .Y(_157_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a21oi_1 _311_ (.A1(_104_),
    .A2(_155_),
    .B1(_156_),
    .Y(_158_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a21oi_1 _312_ (.A1(_060_),
    .A2(_154_),
    .B1(_157_),
    .Y(_159_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a21oi_1 _313_ (.A1(_158_),
    .A2(_159_),
    .B1(_153_),
    .Y(_036_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _314_ (.A(net12),
    .B(\cu_unit.state [1]),
    .Y(_160_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _315_ (.A(\cu_unit.state [0]),
    .B(_160_),
    .Y(\cu_unit.next_state [0]),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a21boi_0 _316_ (.A1(_064_),
    .A2(_102_),
    .B1_N(_063_),
    .Y(_161_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2b_1 _317_ (.A(_091_),
    .B_N(_093_),
    .Y(_162_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o32ai_2 _318_ (.A1(_061_),
    .A2(_092_),
    .A3(_162_),
    .B1(_161_),
    .B2(_105_),
    .Y(carry),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a21oi_1 _319_ (.A1(_063_),
    .A2(_102_),
    .B1(_105_),
    .Y(_163_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _320_ (.A1(_062_),
    .A2(_102_),
    .B1(_163_),
    .Y(_164_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a21oi_1 _321_ (.A1(_091_),
    .A2(_093_),
    .B1(_061_),
    .Y(_165_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__o21ai_0 _322_ (.A1(_091_),
    .A2(_092_),
    .B1(_165_),
    .Y(_166_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _323_ (.A(_164_),
    .B(_166_),
    .Y(overflow_flag),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand2_1 _324_ (.A(_122_),
    .B(_129_),
    .Y(_167_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor3_1 _325_ (.A(_084_),
    .B(_105_),
    .C(_167_),
    .Y(_168_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor4_1 _326_ (.A(_134_),
    .B(_142_),
    .C(_148_),
    .D(_155_),
    .Y(_169_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand3_1 _327_ (.A(_103_),
    .B(_168_),
    .C(_169_),
    .Y(_170_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__and4_1 _328_ (.A(_063_),
    .B(_065_),
    .C(_080_),
    .D(_082_),
    .X(_171_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand4_1 _329_ (.A(_074_),
    .B(_076_),
    .C(_079_),
    .D(_083_),
    .Y(_172_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand4_1 _330_ (.A(_062_),
    .B(_066_),
    .C(_068_),
    .D(_070_),
    .Y(_173_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor3_1 _331_ (.A(_107_),
    .B(_172_),
    .C(_173_),
    .Y(_174_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__a41oi_1 _332_ (.A1(_097_),
    .A2(_100_),
    .A3(_108_),
    .A4(_171_),
    .B1(_174_),
    .Y(_175_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand4_1 _333_ (.A(_081_),
    .B(_132_),
    .C(_140_),
    .D(_146_),
    .Y(_176_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor4_1 _334_ (.A(_061_),
    .B(_084_),
    .C(_154_),
    .D(_176_),
    .Y(_177_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand3_1 _335_ (.A(_094_),
    .B(_127_),
    .C(_177_),
    .Y(_178_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nand3_1 _336_ (.A(_170_),
    .B(_175_),
    .C(_178_),
    .Y(zero_flag),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__xor2_1 _337_ (.A(\cu_unit.state [0]),
    .B(\cu_unit.state [1]),
    .X(\cu_unit.next_state [1]),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__nor2_1 _338_ (.A(\cu_unit.state [0]),
    .B(\cu_unit.state [1]),
    .Y(done),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _339_ (.A(reset),
    .Y(_013_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _340_ (.A(reset),
    .Y(_014_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _341_ (.A(reset),
    .Y(_015_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _342_ (.A(reset),
    .Y(_016_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _343_ (.A(reset),
    .Y(_017_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _344_ (.A(reset),
    .Y(_018_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _345_ (.A(reset),
    .Y(_019_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _346_ (.A(reset),
    .Y(_020_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _347_ (.A(reset),
    .Y(_021_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _348_ (.A(reset),
    .Y(_022_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _349_ (.A(reset),
    .Y(_023_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _350_ (.A(reset),
    .Y(_024_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _351_ (.A(reset),
    .Y(_025_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _352_ (.A(reset),
    .Y(_000_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _353_ (.A(reset),
    .Y(_001_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _354_ (.A(reset),
    .Y(_002_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _355_ (.A(reset),
    .Y(_003_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _356_ (.A(reset),
    .Y(_004_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _357_ (.A(reset),
    .Y(_005_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _358_ (.A(reset),
    .Y(_006_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _359_ (.A(reset),
    .Y(_007_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _360_ (.A(reset),
    .Y(_008_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _361_ (.A(reset),
    .Y(_009_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _362_ (.A(reset),
    .Y(_010_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkinv_1 _363_ (.A(reset),
    .Y(_011_),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _364_ (.D(_032_),
    .Q(\reg_unit.B_out [0]),
    .RESET_B(_007_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _365_ (.D(_031_),
    .Q(\reg_unit.B_out [1]),
    .RESET_B(_006_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _366_ (.D(_030_),
    .Q(\reg_unit.B_out [2]),
    .RESET_B(_005_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _367_ (.D(_029_),
    .Q(\reg_unit.B_out [3]),
    .RESET_B(_004_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _368_ (.D(_028_),
    .Q(\reg_unit.B_out [4]),
    .RESET_B(_003_),
    .CLK(clknet_1_1__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _369_ (.D(_027_),
    .Q(\reg_unit.B_out [5]),
    .RESET_B(_002_),
    .CLK(clknet_1_1__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _370_ (.D(_026_),
    .Q(\reg_unit.B_out [6]),
    .RESET_B(_001_),
    .CLK(clknet_1_1__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _371_ (.D(_035_),
    .Q(\reg_unit.B_out [7]),
    .RESET_B(_011_),
    .CLK(clknet_1_1__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _372_ (.D(_049_),
    .Q(\reg_unit.A_out [0]),
    .RESET_B(_000_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _373_ (.D(_048_),
    .Q(\reg_unit.A_out [1]),
    .RESET_B(_025_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _374_ (.D(_047_),
    .Q(\reg_unit.A_out [2]),
    .RESET_B(_024_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _375_ (.D(_046_),
    .Q(\reg_unit.A_out [3]),
    .RESET_B(_023_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _376_ (.D(_045_),
    .Q(\reg_unit.A_out [4]),
    .RESET_B(_022_),
    .CLK(clknet_1_1__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _377_ (.D(_044_),
    .Q(\reg_unit.A_out [5]),
    .RESET_B(_021_),
    .CLK(clknet_1_1__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _378_ (.D(_043_),
    .Q(\reg_unit.A_out [6]),
    .RESET_B(_020_),
    .CLK(clknet_1_1__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _379_ (.D(_034_),
    .Q(\reg_unit.A_out [7]),
    .RESET_B(_009_),
    .CLK(clknet_1_1__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _380_ (.D(_042_),
    .Q(\reg_unit.result_out [0]),
    .RESET_B(_019_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _381_ (.D(_041_),
    .Q(\reg_unit.result_out [1]),
    .RESET_B(_018_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _382_ (.D(_040_),
    .Q(\reg_unit.result_out [2]),
    .RESET_B(_017_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _383_ (.D(_039_),
    .Q(\reg_unit.result_out [3]),
    .RESET_B(_016_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _384_ (.D(_038_),
    .Q(\reg_unit.result_out [4]),
    .RESET_B(_015_),
    .CLK(clknet_1_1__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _385_ (.D(_037_),
    .Q(\reg_unit.result_out [5]),
    .RESET_B(_014_),
    .CLK(clknet_1_1__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _386_ (.D(_036_),
    .Q(\reg_unit.result_out [6]),
    .RESET_B(_013_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _387_ (.D(_033_),
    .Q(\reg_unit.result_out [7]),
    .RESET_B(_008_),
    .CLK(clknet_1_1__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _388_ (.D(\cu_unit.next_state [0]),
    .Q(\cu_unit.state [0]),
    .RESET_B(_012_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__dfrtp_1 _389_ (.D(\cu_unit.next_state [1]),
    .Q(\cu_unit.state [1]),
    .RESET_B(_010_),
    .CLK(clknet_1_0__leaf_clk),
    .VGND(VSS),
    .VNB(VSS),
    .VPB(VDD),
    .VPWR(VDD));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_1_0__f_clk (.A(clknet_0_clk),
    .X(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_1_1__f_clk (.A(clknet_0_clk),
    .X(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__bufinv_16 clkload0 (.A(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__dlygate4sd3_1 hold10 (.A(A_in[7]),
    .X(net10));
 sky130_fd_sc_hd__dlygate4sd3_1 hold11 (.A(B_in[6]),
    .X(net11));
 sky130_fd_sc_hd__dlygate4sd3_1 hold12 (.A(start),
    .X(net12));
 sky130_fd_sc_hd__dlygate4sd3_1 hold13 (.A(B_in[4]),
    .X(net13));
 sky130_fd_sc_hd__dlygate4sd3_1 hold14 (.A(B_in[3]),
    .X(net14));
 sky130_fd_sc_hd__dlygate4sd3_1 hold15 (.A(B_in[0]),
    .X(net15));
 sky130_fd_sc_hd__dlygate4sd3_1 hold16 (.A(B_in[1]),
    .X(net16));
 sky130_fd_sc_hd__dlygate4sd3_1 hold17 (.A(A_in[0]),
    .X(net17));
 sky130_fd_sc_hd__dlygate4sd3_1 hold18 (.A(B_in[5]),
    .X(net18));
 sky130_fd_sc_hd__dlygate4sd3_1 hold19 (.A(B_in[7]),
    .X(net19));
 sky130_fd_sc_hd__dlygate4sd3_1 hold3 (.A(A_in[3]),
    .X(net3));
 sky130_fd_sc_hd__dlygate4sd3_1 hold4 (.A(A_in[6]),
    .X(net4));
 sky130_fd_sc_hd__dlygate4sd3_1 hold5 (.A(A_in[4]),
    .X(net5));
 sky130_fd_sc_hd__dlygate4sd3_1 hold6 (.A(A_in[2]),
    .X(net6));
 sky130_fd_sc_hd__dlygate4sd3_1 hold7 (.A(A_in[1]),
    .X(net7));
 sky130_fd_sc_hd__dlygate4sd3_1 hold8 (.A(A_in[5]),
    .X(net8));
 sky130_fd_sc_hd__dlygate4sd3_1 hold9 (.A(B_in[2]),
    .X(net9));
 sky130_fd_sc_hd__buf_4 place2 (.A(_056_),
    .X(net2));
 assign result_out[0] = \reg_unit.result_out [0];
 assign result_out[1] = \reg_unit.result_out [1];
 assign result_out[2] = \reg_unit.result_out [2];
 assign result_out[3] = \reg_unit.result_out [3];
 assign result_out[4] = \reg_unit.result_out [4];
 assign result_out[5] = \reg_unit.result_out [5];
 assign result_out[6] = \reg_unit.result_out [6];
 assign result_out[7] = \reg_unit.result_out [7];
endmodule
