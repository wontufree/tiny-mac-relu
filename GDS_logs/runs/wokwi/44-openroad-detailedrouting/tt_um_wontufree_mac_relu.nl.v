module tt_um_wontufree_mac_relu (clk,
    ena,
    rst_n,
    ui_in,
    uio_in,
    uio_oe,
    uio_out,
    uo_out);
 input clk;
 input ena;
 input rst_n;
 input [7:0] ui_in;
 input [7:0] uio_in;
 output [7:0] uio_oe;
 output [7:0] uio_out;
 output [7:0] uo_out;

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
 wire _179_;
 wire _180_;
 wire _181_;
 wire _182_;
 wire _183_;
 wire _184_;
 wire _185_;
 wire _186_;
 wire _187_;
 wire _188_;
 wire _189_;
 wire _190_;
 wire _191_;
 wire _192_;
 wire _193_;
 wire _194_;
 wire _195_;
 wire _196_;
 wire _197_;
 wire _198_;
 wire _199_;
 wire _200_;
 wire _201_;
 wire _202_;
 wire _203_;
 wire _204_;
 wire _205_;
 wire _206_;
 wire \acc_ext[0] ;
 wire \acc_ext[10] ;
 wire \acc_ext[11] ;
 wire \acc_ext[1] ;
 wire \acc_ext[2] ;
 wire \acc_ext[3] ;
 wire \acc_ext[4] ;
 wire \acc_ext[5] ;
 wire \acc_ext[6] ;
 wire \acc_ext[7] ;
 wire \acc_ext[8] ;
 wire \acc_ext[9] ;
 wire acc_over_255;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire clknet_0_clk;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net30;
 wire net31;
 wire net32;
 wire net33;
 wire net34;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire net;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;
 wire net35;
 wire net36;
 wire net37;
 wire net38;
 wire net39;
 wire net40;
 wire net41;
 wire net42;
 wire net43;
 wire net44;
 wire net45;

 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_39 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_49 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_50 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_51 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_52 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Left_53 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Right_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Left_54 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Right_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Left_55 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Right_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Left_56 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Right_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Left_57 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Right_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Left_58 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Right_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_40 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Left_59 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Right_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Left_60 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Right_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Left_61 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Right_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Left_62 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Right_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Left_63 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Right_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Left_64 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Right_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Left_65 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Right_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Left_66 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Right_27 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_28_Left_67 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_28_Right_28 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_29_Left_68 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_29_Right_29 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_41 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_30_Left_69 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_30_Right_30 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_31_Left_70 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_31_Right_31 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_32_Left_71 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_32_Right_32 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_33_Left_72 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_33_Right_33 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_34_Left_73 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_34_Right_34 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_35_Left_74 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_35_Right_35 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_36_Left_75 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_36_Right_36 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_37_Left_76 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_37_Right_37 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_38_Left_77 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_38_Right_38 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_42 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_43 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_44 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_45 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_46 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_47 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_48 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_78 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_79 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_80 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_81 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_82 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_83 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_84 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_85 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_86 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_87 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_88 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_138 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_139 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_140 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_141 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_142 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_143 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_144 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_145 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_146 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_147 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_148 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_149 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_150 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_151 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_152 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_153 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_154 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_155 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_156 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_157 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_158 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_159 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_160 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_161 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_162 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_163 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_164 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_165 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_166 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_167 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_168 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_169 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_170 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_171 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_172 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_173 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_174 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_175 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_176 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_177 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_178 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_179 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_180 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_181 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_182 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_183 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_184 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_185 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_186 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_187 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_188 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_189 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_190 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_191 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_192 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_89 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_90 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_91 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_92 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_93 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_193 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_194 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_195 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_196 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_197 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_198 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_199 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_200 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_201 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_202 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_203 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_204 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_205 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_206 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_207 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_208 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_209 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_210 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_211 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_212 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_213 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_214 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_215 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_216 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_217 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_218 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_219 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_220 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_221 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_222 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_223 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_224 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_225 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_226 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_227 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_228 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_229 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_230 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_231 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_232 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_233 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_234 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_235 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_236 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_237 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_238 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_239 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_240 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_241 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_242 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_243 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_244 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_245 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_246 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_247 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_94 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_95 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_96 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_97 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_98 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_99 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_248 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_249 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_250 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_251 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_252 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_253 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_254 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_255 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_256 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_257 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_258 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_259 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_260 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_261 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_262 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_263 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_264 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_265 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_266 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_267 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_268 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_269 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_270 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_271 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_272 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_273 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_274 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_275 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_276 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_277 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_278 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_279 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_280 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_281 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_282 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_283 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_284 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_285 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_286 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_287 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_288 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_289 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_290 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_291 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_292 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_293 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_294 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_295 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_296 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_297 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_298 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_299 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_300 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_301 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_302 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_100 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_101 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_102 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_103 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_104 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_105 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_106 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_107 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_108 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_109 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_110 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_111 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_112 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_113 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_114 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_115 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_116 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_117 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_118 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_119 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_120 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_121 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_122 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_123 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_124 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_125 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_126 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_127 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_128 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_129 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_130 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_131 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_132 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_133 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_134 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_135 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_136 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_137 ();
 sky130_fd_sc_hd__inv_2 _207_ (.A(net9),
    .Y(_161_));
 sky130_fd_sc_hd__or3_2 _208_ (.A(\acc_ext[10] ),
    .B(\acc_ext[9] ),
    .C(\acc_ext[8] ),
    .X(_162_));
 sky130_fd_sc_hd__and2b_2 _209_ (.A_N(net15),
    .B(_162_),
    .X(acc_over_255));
 sky130_fd_sc_hd__o21ba_2 _210_ (.A1(\acc_ext[0] ),
    .A2(_162_),
    .B1_N(net15),
    .X(uo_out[0]));
 sky130_fd_sc_hd__o21ba_2 _211_ (.A1(\acc_ext[1] ),
    .A2(_162_),
    .B1_N(net15),
    .X(uo_out[1]));
 sky130_fd_sc_hd__o21ba_2 _212_ (.A1(\acc_ext[2] ),
    .A2(_162_),
    .B1_N(net15),
    .X(uo_out[2]));
 sky130_fd_sc_hd__o21ba_2 _213_ (.A1(\acc_ext[3] ),
    .A2(_162_),
    .B1_N(net15),
    .X(uo_out[3]));
 sky130_fd_sc_hd__o21ba_2 _214_ (.A1(\acc_ext[4] ),
    .A2(_162_),
    .B1_N(net15),
    .X(uo_out[4]));
 sky130_fd_sc_hd__o21ba_2 _215_ (.A1(\acc_ext[5] ),
    .A2(_162_),
    .B1_N(net15),
    .X(uo_out[5]));
 sky130_fd_sc_hd__o21ba_2 _216_ (.A1(\acc_ext[6] ),
    .A2(_162_),
    .B1_N(\acc_ext[11] ),
    .X(uo_out[6]));
 sky130_fd_sc_hd__o21ba_2 _217_ (.A1(\acc_ext[7] ),
    .A2(_162_),
    .B1_N(\acc_ext[11] ),
    .X(uo_out[7]));
 sky130_fd_sc_hd__and2_2 _218_ (.A(net17),
    .B(net19),
    .X(_163_));
 sky130_fd_sc_hd__nand2_2 _219_ (.A(net17),
    .B(net19),
    .Y(_164_));
 sky130_fd_sc_hd__nand2_2 _220_ (.A(\acc_ext[10] ),
    .B(_164_),
    .Y(_165_));
 sky130_fd_sc_hd__nor2_2 _221_ (.A(\acc_ext[10] ),
    .B(_164_),
    .Y(_166_));
 sky130_fd_sc_hd__inv_2 _222_ (.A(_166_),
    .Y(_167_));
 sky130_fd_sc_hd__nand2_2 _223_ (.A(net19),
    .B(net7),
    .Y(_168_));
 sky130_fd_sc_hd__o21ai_2 _224_ (.A1(net8),
    .A2(net7),
    .B1(net5),
    .Y(_169_));
 sky130_fd_sc_hd__o21a_2 _225_ (.A1(net19),
    .A2(_161_),
    .B1(_169_),
    .X(_170_));
 sky130_fd_sc_hd__o21ai_2 _226_ (.A1(net19),
    .A2(_161_),
    .B1(_169_),
    .Y(_171_));
 sky130_fd_sc_hd__a21o_2 _227_ (.A1(_165_),
    .A2(_171_),
    .B1(_166_),
    .X(_172_));
 sky130_fd_sc_hd__xnor2_2 _228_ (.A(net15),
    .B(_172_),
    .Y(_173_));
 sky130_fd_sc_hd__and3_2 _229_ (.A(\acc_ext[9] ),
    .B(net17),
    .C(net19),
    .X(_174_));
 sky130_fd_sc_hd__nand2_2 _230_ (.A(_165_),
    .B(_167_),
    .Y(_175_));
 sky130_fd_sc_hd__nor2_2 _231_ (.A(\acc_ext[9] ),
    .B(_163_),
    .Y(_176_));
 sky130_fd_sc_hd__or2_2 _232_ (.A(_174_),
    .B(_176_),
    .X(_177_));
 sky130_fd_sc_hd__nand2_2 _233_ (.A(_171_),
    .B(_177_),
    .Y(_178_));
 sky130_fd_sc_hd__xnor2_2 _234_ (.A(_175_),
    .B(_178_),
    .Y(_179_));
 sky130_fd_sc_hd__nand2_2 _235_ (.A(_174_),
    .B(_179_),
    .Y(_180_));
 sky130_fd_sc_hd__o31a_2 _236_ (.A1(_170_),
    .A2(_175_),
    .A3(_177_),
    .B1(_180_),
    .X(_181_));
 sky130_fd_sc_hd__nor2_2 _237_ (.A(_173_),
    .B(_181_),
    .Y(_182_));
 sky130_fd_sc_hd__and2_2 _238_ (.A(_173_),
    .B(_181_),
    .X(_183_));
 sky130_fd_sc_hd__or2_2 _239_ (.A(_182_),
    .B(_183_),
    .X(_184_));
 sky130_fd_sc_hd__or2_2 _240_ (.A(_174_),
    .B(_179_),
    .X(_185_));
 sky130_fd_sc_hd__and2_2 _241_ (.A(_180_),
    .B(_185_),
    .X(_186_));
 sky130_fd_sc_hd__and3_2 _242_ (.A(\acc_ext[8] ),
    .B(net17),
    .C(net19),
    .X(_187_));
 sky130_fd_sc_hd__nor2_2 _243_ (.A(\acc_ext[8] ),
    .B(_163_),
    .Y(_188_));
 sky130_fd_sc_hd__nor2_2 _244_ (.A(_187_),
    .B(_188_),
    .Y(_189_));
 sky130_fd_sc_hd__nor2_2 _245_ (.A(_170_),
    .B(_189_),
    .Y(_190_));
 sky130_fd_sc_hd__xnor2_2 _246_ (.A(_177_),
    .B(_190_),
    .Y(_191_));
 sky130_fd_sc_hd__and2_2 _247_ (.A(_187_),
    .B(_191_),
    .X(_192_));
 sky130_fd_sc_hd__a31o_2 _248_ (.A1(_171_),
    .A2(_177_),
    .A3(_189_),
    .B1(_192_),
    .X(_193_));
 sky130_fd_sc_hd__nand2_2 _249_ (.A(_186_),
    .B(_193_),
    .Y(_194_));
 sky130_fd_sc_hd__xor2_2 _250_ (.A(_186_),
    .B(_193_),
    .X(_195_));
 sky130_fd_sc_hd__inv_2 _251_ (.A(_195_),
    .Y(_196_));
 sky130_fd_sc_hd__nor2_2 _252_ (.A(_187_),
    .B(_191_),
    .Y(_197_));
 sky130_fd_sc_hd__or2_2 _253_ (.A(_192_),
    .B(_197_),
    .X(_198_));
 sky130_fd_sc_hd__and3_2 _254_ (.A(\acc_ext[7] ),
    .B(net17),
    .C(net19),
    .X(_199_));
 sky130_fd_sc_hd__a21oi_2 _255_ (.A1(net17),
    .A2(net19),
    .B1(\acc_ext[7] ),
    .Y(_200_));
 sky130_fd_sc_hd__or2_2 _256_ (.A(_199_),
    .B(_200_),
    .X(_201_));
 sky130_fd_sc_hd__or3_2 _257_ (.A(_170_),
    .B(_189_),
    .C(_201_),
    .X(_202_));
 sky130_fd_sc_hd__nand2_2 _258_ (.A(_171_),
    .B(_201_),
    .Y(_203_));
 sky130_fd_sc_hd__xnor2_2 _259_ (.A(_189_),
    .B(_203_),
    .Y(_204_));
 sky130_fd_sc_hd__nand2_2 _260_ (.A(_199_),
    .B(_204_),
    .Y(_205_));
 sky130_fd_sc_hd__nand3_2 _261_ (.A(_198_),
    .B(_202_),
    .C(_205_),
    .Y(_206_));
 sky130_fd_sc_hd__inv_2 _262_ (.A(_206_),
    .Y(_012_));
 sky130_fd_sc_hd__a21o_2 _263_ (.A1(_202_),
    .A2(_205_),
    .B1(_198_),
    .X(_013_));
 sky130_fd_sc_hd__xor2_2 _264_ (.A(_199_),
    .B(_204_),
    .X(_014_));
 sky130_fd_sc_hd__and3_2 _265_ (.A(net5),
    .B(net8),
    .C(net7),
    .X(_015_));
 sky130_fd_sc_hd__and2b_2 _266_ (.A_N(net4),
    .B(net9),
    .X(_016_));
 sky130_fd_sc_hd__or3b_2 _267_ (.A(_169_),
    .B(_015_),
    .C_N(_016_),
    .X(_017_));
 sky130_fd_sc_hd__nand2_2 _268_ (.A(_171_),
    .B(_017_),
    .Y(_018_));
 sky130_fd_sc_hd__and3_2 _269_ (.A(\acc_ext[6] ),
    .B(net17),
    .C(net19),
    .X(_019_));
 sky130_fd_sc_hd__nor2_2 _270_ (.A(\acc_ext[6] ),
    .B(_163_),
    .Y(_020_));
 sky130_fd_sc_hd__or2_2 _271_ (.A(_019_),
    .B(_020_),
    .X(_021_));
 sky130_fd_sc_hd__o31a_2 _272_ (.A1(_170_),
    .A2(_019_),
    .A3(_020_),
    .B1(_017_),
    .X(_022_));
 sky130_fd_sc_hd__xnor2_2 _273_ (.A(_170_),
    .B(_201_),
    .Y(_023_));
 sky130_fd_sc_hd__nor2_2 _274_ (.A(_022_),
    .B(_023_),
    .Y(_024_));
 sky130_fd_sc_hd__xor2_2 _275_ (.A(_022_),
    .B(_023_),
    .X(_025_));
 sky130_fd_sc_hd__and2_2 _276_ (.A(_019_),
    .B(_025_),
    .X(_026_));
 sky130_fd_sc_hd__o21a_2 _277_ (.A1(_024_),
    .A2(_026_),
    .B1(_014_),
    .X(_027_));
 sky130_fd_sc_hd__inv_2 _278_ (.A(_027_),
    .Y(_028_));
 sky130_fd_sc_hd__or3_2 _279_ (.A(_014_),
    .B(_024_),
    .C(_026_),
    .X(_029_));
 sky130_fd_sc_hd__and2_2 _280_ (.A(_028_),
    .B(_029_),
    .X(_030_));
 sky130_fd_sc_hd__inv_2 _281_ (.A(_030_),
    .Y(_031_));
 sky130_fd_sc_hd__nor2_2 _282_ (.A(_019_),
    .B(_025_),
    .Y(_032_));
 sky130_fd_sc_hd__nor2_2 _283_ (.A(_026_),
    .B(_032_),
    .Y(_033_));
 sky130_fd_sc_hd__and2b_2 _284_ (.A_N(net3),
    .B(net9),
    .X(_034_));
 sky130_fd_sc_hd__nand2_2 _285_ (.A(net8),
    .B(net4),
    .Y(_035_));
 sky130_fd_sc_hd__and3_2 _286_ (.A(net8),
    .B(net4),
    .C(_034_),
    .X(_036_));
 sky130_fd_sc_hd__xnor2_2 _287_ (.A(_034_),
    .B(_035_),
    .Y(_037_));
 sky130_fd_sc_hd__a31o_2 _288_ (.A1(net5),
    .A2(net7),
    .A3(_037_),
    .B1(_036_),
    .X(_038_));
 sky130_fd_sc_hd__or2_2 _289_ (.A(_169_),
    .B(_015_),
    .X(_039_));
 sky130_fd_sc_hd__xnor2_2 _290_ (.A(_016_),
    .B(_039_),
    .Y(_040_));
 sky130_fd_sc_hd__and2_2 _291_ (.A(_038_),
    .B(_040_),
    .X(_041_));
 sky130_fd_sc_hd__xor2_2 _292_ (.A(_038_),
    .B(_040_),
    .X(_042_));
 sky130_fd_sc_hd__nand2_2 _293_ (.A(\acc_ext[5] ),
    .B(_163_),
    .Y(_043_));
 sky130_fd_sc_hd__or2_2 _294_ (.A(\acc_ext[5] ),
    .B(_163_),
    .X(_044_));
 sky130_fd_sc_hd__nand2_2 _295_ (.A(_043_),
    .B(_044_),
    .Y(_045_));
 sky130_fd_sc_hd__a31o_2 _296_ (.A1(_042_),
    .A2(_043_),
    .A3(_044_),
    .B1(_041_),
    .X(_046_));
 sky130_fd_sc_hd__xnor2_2 _297_ (.A(_018_),
    .B(_021_),
    .Y(_047_));
 sky130_fd_sc_hd__and2b_2 _298_ (.A_N(_047_),
    .B(_046_),
    .X(_048_));
 sky130_fd_sc_hd__xnor2_2 _299_ (.A(_046_),
    .B(_047_),
    .Y(_049_));
 sky130_fd_sc_hd__and3_2 _300_ (.A(\acc_ext[5] ),
    .B(_163_),
    .C(_049_),
    .X(_050_));
 sky130_fd_sc_hd__o21ai_2 _301_ (.A1(_048_),
    .A2(_050_),
    .B1(_033_),
    .Y(_051_));
 sky130_fd_sc_hd__or3_2 _302_ (.A(_033_),
    .B(_048_),
    .C(_050_),
    .X(_052_));
 sky130_fd_sc_hd__inv_2 _303_ (.A(_052_),
    .Y(_053_));
 sky130_fd_sc_hd__xor2_2 _304_ (.A(_043_),
    .B(_049_),
    .X(_054_));
 sky130_fd_sc_hd__and2b_2 _305_ (.A_N(net2),
    .B(net9),
    .X(_055_));
 sky130_fd_sc_hd__nand2_2 _306_ (.A(net8),
    .B(net3),
    .Y(_056_));
 sky130_fd_sc_hd__and3_2 _307_ (.A(net8),
    .B(net3),
    .C(_055_),
    .X(_057_));
 sky130_fd_sc_hd__nand2_2 _308_ (.A(net7),
    .B(net4),
    .Y(_058_));
 sky130_fd_sc_hd__xnor2_2 _309_ (.A(_055_),
    .B(_056_),
    .Y(_059_));
 sky130_fd_sc_hd__a31o_2 _310_ (.A1(net7),
    .A2(net4),
    .A3(_059_),
    .B1(_057_),
    .X(_060_));
 sky130_fd_sc_hd__xnor2_2 _311_ (.A(_168_),
    .B(_037_),
    .Y(_061_));
 sky130_fd_sc_hd__and2_2 _312_ (.A(_060_),
    .B(_061_),
    .X(_062_));
 sky130_fd_sc_hd__xor2_2 _313_ (.A(_060_),
    .B(_061_),
    .X(_063_));
 sky130_fd_sc_hd__and3_2 _314_ (.A(\acc_ext[4] ),
    .B(net17),
    .C(net5),
    .X(_064_));
 sky130_fd_sc_hd__nor2_2 _315_ (.A(\acc_ext[4] ),
    .B(_163_),
    .Y(_065_));
 sky130_fd_sc_hd__nor2_2 _316_ (.A(_064_),
    .B(_065_),
    .Y(_066_));
 sky130_fd_sc_hd__a21oi_2 _317_ (.A1(_063_),
    .A2(_066_),
    .B1(_062_),
    .Y(_067_));
 sky130_fd_sc_hd__xnor2_2 _318_ (.A(_042_),
    .B(_045_),
    .Y(_068_));
 sky130_fd_sc_hd__nand2b_2 _319_ (.A_N(_067_),
    .B(_068_),
    .Y(_069_));
 sky130_fd_sc_hd__xnor2_2 _320_ (.A(_067_),
    .B(_068_),
    .Y(_070_));
 sky130_fd_sc_hd__a21bo_2 _321_ (.A1(_064_),
    .A2(_070_),
    .B1_N(_069_),
    .X(_071_));
 sky130_fd_sc_hd__nand2b_2 _322_ (.A_N(_054_),
    .B(_071_),
    .Y(_072_));
 sky130_fd_sc_hd__xor2_2 _323_ (.A(_054_),
    .B(_071_),
    .X(_073_));
 sky130_fd_sc_hd__xnor2_2 _324_ (.A(_064_),
    .B(_070_),
    .Y(_074_));
 sky130_fd_sc_hd__xnor2_2 _325_ (.A(_058_),
    .B(_059_),
    .Y(_075_));
 sky130_fd_sc_hd__and4_2 _326_ (.A(net8),
    .B(net7),
    .C(net3),
    .D(net2),
    .X(_076_));
 sky130_fd_sc_hd__inv_2 _327_ (.A(_076_),
    .Y(_077_));
 sky130_fd_sc_hd__nand2_2 _328_ (.A(_075_),
    .B(_076_),
    .Y(_078_));
 sky130_fd_sc_hd__xnor2_2 _329_ (.A(_075_),
    .B(_076_),
    .Y(_079_));
 sky130_fd_sc_hd__nand2_2 _330_ (.A(_161_),
    .B(_164_),
    .Y(_080_));
 sky130_fd_sc_hd__nand2_2 _331_ (.A(net9),
    .B(_163_),
    .Y(_081_));
 sky130_fd_sc_hd__and3_2 _332_ (.A(\acc_ext[3] ),
    .B(_080_),
    .C(_081_),
    .X(_082_));
 sky130_fd_sc_hd__a21oi_2 _333_ (.A1(_080_),
    .A2(_081_),
    .B1(\acc_ext[3] ),
    .Y(_083_));
 sky130_fd_sc_hd__nor2_2 _334_ (.A(_082_),
    .B(_083_),
    .Y(_084_));
 sky130_fd_sc_hd__o31ai_2 _335_ (.A1(_079_),
    .A2(_082_),
    .A3(_083_),
    .B1(_078_),
    .Y(_085_));
 sky130_fd_sc_hd__xor2_2 _336_ (.A(_063_),
    .B(_066_),
    .X(_086_));
 sky130_fd_sc_hd__and2_2 _337_ (.A(_085_),
    .B(_086_),
    .X(_087_));
 sky130_fd_sc_hd__a21o_2 _338_ (.A1(net9),
    .A2(_163_),
    .B1(_082_),
    .X(_088_));
 sky130_fd_sc_hd__xor2_2 _339_ (.A(_085_),
    .B(_086_),
    .X(_089_));
 sky130_fd_sc_hd__a21oi_2 _340_ (.A1(_088_),
    .A2(_089_),
    .B1(_087_),
    .Y(_090_));
 sky130_fd_sc_hd__nand2_2 _341_ (.A(_074_),
    .B(_090_),
    .Y(_091_));
 sky130_fd_sc_hd__or2_2 _342_ (.A(_074_),
    .B(_090_),
    .X(_092_));
 sky130_fd_sc_hd__xnor2_2 _343_ (.A(_088_),
    .B(_089_),
    .Y(_093_));
 sky130_fd_sc_hd__and3_2 _344_ (.A(\acc_ext[0] ),
    .B(net17),
    .C(net2),
    .X(_094_));
 sky130_fd_sc_hd__and3_2 _345_ (.A(\acc_ext[1] ),
    .B(net17),
    .C(net3),
    .X(_095_));
 sky130_fd_sc_hd__nand3_2 _346_ (.A(\acc_ext[1] ),
    .B(net18),
    .C(net3),
    .Y(_096_));
 sky130_fd_sc_hd__a21oi_2 _347_ (.A1(net18),
    .A2(net3),
    .B1(\acc_ext[1] ),
    .Y(_097_));
 sky130_fd_sc_hd__or4bb_2 _348_ (.A(_095_),
    .B(_097_),
    .C_N(net7),
    .D_N(net2),
    .X(_098_));
 sky130_fd_sc_hd__a2bb2o_2 _349_ (.A1_N(_095_),
    .A2_N(_097_),
    .B1(net7),
    .B2(net2),
    .X(_099_));
 sky130_fd_sc_hd__and3_2 _350_ (.A(_094_),
    .B(_098_),
    .C(_099_),
    .X(_100_));
 sky130_fd_sc_hd__a22o_2 _351_ (.A1(net7),
    .A2(net3),
    .B1(net2),
    .B2(net8),
    .X(_101_));
 sky130_fd_sc_hd__and3_2 _352_ (.A(\acc_ext[2] ),
    .B(net18),
    .C(net4),
    .X(_102_));
 sky130_fd_sc_hd__a21oi_2 _353_ (.A1(net18),
    .A2(net4),
    .B1(\acc_ext[2] ),
    .Y(_103_));
 sky130_fd_sc_hd__nor2_2 _354_ (.A(_102_),
    .B(_103_),
    .Y(_104_));
 sky130_fd_sc_hd__and3_2 _355_ (.A(_077_),
    .B(_101_),
    .C(_104_),
    .X(_105_));
 sky130_fd_sc_hd__a21oi_2 _356_ (.A1(_077_),
    .A2(_101_),
    .B1(_104_),
    .Y(_106_));
 sky130_fd_sc_hd__a211oi_2 _357_ (.A1(_096_),
    .A2(_098_),
    .B1(_105_),
    .C1(_106_),
    .Y(_107_));
 sky130_fd_sc_hd__o211a_2 _358_ (.A1(_105_),
    .A2(_106_),
    .B1(_096_),
    .C1(_098_),
    .X(_108_));
 sky130_fd_sc_hd__nor2_2 _359_ (.A(_107_),
    .B(_108_),
    .Y(_109_));
 sky130_fd_sc_hd__xnor2_2 _360_ (.A(_079_),
    .B(_084_),
    .Y(_110_));
 sky130_fd_sc_hd__or2_2 _361_ (.A(_102_),
    .B(_105_),
    .X(_111_));
 sky130_fd_sc_hd__and2_2 _362_ (.A(_110_),
    .B(_111_),
    .X(_112_));
 sky130_fd_sc_hd__xor2_2 _363_ (.A(_110_),
    .B(_111_),
    .X(_113_));
 sky130_fd_sc_hd__nand2_2 _364_ (.A(net14),
    .B(_113_),
    .Y(_114_));
 sky130_fd_sc_hd__or2_2 _365_ (.A(net14),
    .B(_113_),
    .X(_115_));
 sky130_fd_sc_hd__or4bb_2 _366_ (.A(net14),
    .B(_108_),
    .C_N(_113_),
    .D_N(_100_),
    .X(_116_));
 sky130_fd_sc_hd__a21oi_2 _367_ (.A1(net14),
    .A2(_113_),
    .B1(_112_),
    .Y(_117_));
 sky130_fd_sc_hd__a21oi_2 _368_ (.A1(_116_),
    .A2(_117_),
    .B1(_093_),
    .Y(_118_));
 sky130_fd_sc_hd__a221o_2 _369_ (.A1(_074_),
    .A2(_090_),
    .B1(_116_),
    .B2(_117_),
    .C1(_093_),
    .X(_119_));
 sky130_fd_sc_hd__a21oi_2 _370_ (.A1(_092_),
    .A2(_119_),
    .B1(_073_),
    .Y(_120_));
 sky130_fd_sc_hd__a21o_2 _371_ (.A1(_092_),
    .A2(_119_),
    .B1(_073_),
    .X(_121_));
 sky130_fd_sc_hd__and2_2 _372_ (.A(_072_),
    .B(_121_),
    .X(_122_));
 sky130_fd_sc_hd__a311oi_2 _373_ (.A1(_051_),
    .A2(_072_),
    .A3(_121_),
    .B1(_053_),
    .C1(_031_),
    .Y(_123_));
 sky130_fd_sc_hd__a311o_2 _374_ (.A1(_051_),
    .A2(_072_),
    .A3(_121_),
    .B1(_053_),
    .C1(_031_),
    .X(_124_));
 sky130_fd_sc_hd__o211ai_2 _375_ (.A1(_027_),
    .A2(_123_),
    .B1(_206_),
    .C1(_013_),
    .Y(_125_));
 sky130_fd_sc_hd__a31o_2 _376_ (.A1(_013_),
    .A2(_028_),
    .A3(_124_),
    .B1(_012_),
    .X(_126_));
 sky130_fd_sc_hd__a311o_2 _377_ (.A1(_013_),
    .A2(_028_),
    .A3(_124_),
    .B1(_012_),
    .C1(_196_),
    .X(_127_));
 sky130_fd_sc_hd__o21ba_2 _378_ (.A1(net15),
    .A2(_172_),
    .B1_N(_182_),
    .X(_128_));
 sky130_fd_sc_hd__a31o_2 _379_ (.A1(_184_),
    .A2(_194_),
    .A3(_127_),
    .B1(_128_),
    .X(_129_));
 sky130_fd_sc_hd__a21o_2 _380_ (.A1(_194_),
    .A2(_127_),
    .B1(_184_),
    .X(_130_));
 sky130_fd_sc_hd__nand2_2 _381_ (.A(_128_),
    .B(_130_),
    .Y(_131_));
 sky130_fd_sc_hd__nand2_2 _382_ (.A(net20),
    .B(_129_),
    .Y(_132_));
 sky130_fd_sc_hd__and4_2 _383_ (.A(_184_),
    .B(_194_),
    .C(_127_),
    .D(_128_),
    .X(_133_));
 sky130_fd_sc_hd__a21oi_2 _384_ (.A1(net18),
    .A2(net2),
    .B1(\acc_ext[0] ),
    .Y(_134_));
 sky130_fd_sc_hd__nor3_2 _385_ (.A(_094_),
    .B(net13),
    .C(_134_),
    .Y(_135_));
 sky130_fd_sc_hd__and2b_2 _386_ (.A_N(net11),
    .B(net1),
    .X(_136_));
 sky130_fd_sc_hd__o221a_2 _387_ (.A1(net20),
    .A2(net41),
    .B1(net12),
    .B2(_135_),
    .C1(net16),
    .X(_000_));
 sky130_fd_sc_hd__a21oi_2 _388_ (.A1(_098_),
    .A2(_099_),
    .B1(_094_),
    .Y(_137_));
 sky130_fd_sc_hd__nor3_2 _389_ (.A(_100_),
    .B(net13),
    .C(_137_),
    .Y(_138_));
 sky130_fd_sc_hd__o221a_2 _390_ (.A1(net20),
    .A2(net45),
    .B1(net12),
    .B2(_138_),
    .C1(net16),
    .X(_001_));
 sky130_fd_sc_hd__xnor2_2 _391_ (.A(_100_),
    .B(_109_),
    .Y(_139_));
 sky130_fd_sc_hd__nor2_2 _392_ (.A(net13),
    .B(_139_),
    .Y(_140_));
 sky130_fd_sc_hd__o221a_2 _393_ (.A1(net20),
    .A2(net44),
    .B1(net12),
    .B2(_140_),
    .C1(net16),
    .X(_002_));
 sky130_fd_sc_hd__a22o_2 _394_ (.A1(_100_),
    .A2(_109_),
    .B1(_114_),
    .B2(_115_),
    .X(_141_));
 sky130_fd_sc_hd__nand2_2 _395_ (.A(_116_),
    .B(_141_),
    .Y(_142_));
 sky130_fd_sc_hd__nor2_2 _396_ (.A(net13),
    .B(_142_),
    .Y(_143_));
 sky130_fd_sc_hd__o221a_2 _397_ (.A1(net10),
    .A2(net37),
    .B1(net12),
    .B2(_143_),
    .C1(net16),
    .X(_003_));
 sky130_fd_sc_hd__and3_2 _398_ (.A(_093_),
    .B(_116_),
    .C(_117_),
    .X(_144_));
 sky130_fd_sc_hd__nor3_2 _399_ (.A(_118_),
    .B(net13),
    .C(_144_),
    .Y(_145_));
 sky130_fd_sc_hd__o221a_2 _400_ (.A1(net10),
    .A2(net40),
    .B1(net12),
    .B2(_145_),
    .C1(_136_),
    .X(_004_));
 sky130_fd_sc_hd__nand2_2 _401_ (.A(_091_),
    .B(_092_),
    .Y(_146_));
 sky130_fd_sc_hd__xor2_2 _402_ (.A(_118_),
    .B(_146_),
    .X(_147_));
 sky130_fd_sc_hd__nor2_2 _403_ (.A(_133_),
    .B(_147_),
    .Y(_148_));
 sky130_fd_sc_hd__o221a_2 _404_ (.A1(net10),
    .A2(net43),
    .B1(_132_),
    .B2(_148_),
    .C1(_136_),
    .X(_005_));
 sky130_fd_sc_hd__and3_2 _405_ (.A(_073_),
    .B(_092_),
    .C(_119_),
    .X(_149_));
 sky130_fd_sc_hd__nor3_2 _406_ (.A(_120_),
    .B(net13),
    .C(_149_),
    .Y(_150_));
 sky130_fd_sc_hd__o221a_2 _407_ (.A1(net10),
    .A2(net38),
    .B1(net12),
    .B2(_150_),
    .C1(net16),
    .X(_006_));
 sky130_fd_sc_hd__nand2_2 _408_ (.A(_051_),
    .B(_052_),
    .Y(_151_));
 sky130_fd_sc_hd__xnor2_2 _409_ (.A(_122_),
    .B(_151_),
    .Y(_152_));
 sky130_fd_sc_hd__nor2_2 _410_ (.A(net13),
    .B(_152_),
    .Y(_153_));
 sky130_fd_sc_hd__o221a_2 _411_ (.A1(net20),
    .A2(net39),
    .B1(net12),
    .B2(_153_),
    .C1(net16),
    .X(_007_));
 sky130_fd_sc_hd__o211a_2 _412_ (.A1(_053_),
    .A2(_122_),
    .B1(_031_),
    .C1(_051_),
    .X(_154_));
 sky130_fd_sc_hd__nor3_2 _413_ (.A(_123_),
    .B(net13),
    .C(_154_),
    .Y(_155_));
 sky130_fd_sc_hd__o221a_2 _414_ (.A1(net20),
    .A2(net36),
    .B1(net12),
    .B2(_155_),
    .C1(net16),
    .X(_008_));
 sky130_fd_sc_hd__a211o_2 _415_ (.A1(_206_),
    .A2(_013_),
    .B1(_027_),
    .C1(_123_),
    .X(_156_));
 sky130_fd_sc_hd__and3b_2 _416_ (.A_N(net13),
    .B(_156_),
    .C(_125_),
    .X(_157_));
 sky130_fd_sc_hd__o221a_2 _417_ (.A1(net20),
    .A2(net35),
    .B1(net12),
    .B2(_157_),
    .C1(net16),
    .X(_009_));
 sky130_fd_sc_hd__xnor2_2 _418_ (.A(_196_),
    .B(_126_),
    .Y(_158_));
 sky130_fd_sc_hd__nor2_2 _419_ (.A(net13),
    .B(_158_),
    .Y(_159_));
 sky130_fd_sc_hd__o221a_2 _420_ (.A1(net20),
    .A2(net42),
    .B1(net12),
    .B2(_159_),
    .C1(net16),
    .X(_010_));
 sky130_fd_sc_hd__o21ai_2 _421_ (.A1(net15),
    .A2(net20),
    .B1(net16),
    .Y(_160_));
 sky130_fd_sc_hd__a21oi_2 _422_ (.A1(net20),
    .A2(_131_),
    .B1(_160_),
    .Y(_011_));
 sky130_fd_sc_hd__dfxtp_2 _423_ (.CLK(clknet_1_1__leaf_clk),
    .D(_000_),
    .Q(\acc_ext[0] ));
 sky130_fd_sc_hd__dfxtp_2 _424_ (.CLK(clknet_1_1__leaf_clk),
    .D(_001_),
    .Q(\acc_ext[1] ));
 sky130_fd_sc_hd__dfxtp_2 _425_ (.CLK(clknet_1_1__leaf_clk),
    .D(_002_),
    .Q(\acc_ext[2] ));
 sky130_fd_sc_hd__dfxtp_2 _426_ (.CLK(clknet_1_1__leaf_clk),
    .D(_003_),
    .Q(\acc_ext[3] ));
 sky130_fd_sc_hd__dfxtp_2 _427_ (.CLK(clknet_1_1__leaf_clk),
    .D(_004_),
    .Q(\acc_ext[4] ));
 sky130_fd_sc_hd__dfxtp_2 _428_ (.CLK(clknet_1_1__leaf_clk),
    .D(_005_),
    .Q(\acc_ext[5] ));
 sky130_fd_sc_hd__dfxtp_2 _429_ (.CLK(clknet_1_0__leaf_clk),
    .D(_006_),
    .Q(\acc_ext[6] ));
 sky130_fd_sc_hd__dfxtp_2 _430_ (.CLK(clknet_1_0__leaf_clk),
    .D(_007_),
    .Q(\acc_ext[7] ));
 sky130_fd_sc_hd__dfxtp_2 _431_ (.CLK(clknet_1_0__leaf_clk),
    .D(_008_),
    .Q(\acc_ext[8] ));
 sky130_fd_sc_hd__dfxtp_2 _432_ (.CLK(clknet_1_0__leaf_clk),
    .D(_009_),
    .Q(\acc_ext[9] ));
 sky130_fd_sc_hd__dfxtp_2 _433_ (.CLK(clknet_1_0__leaf_clk),
    .D(_010_),
    .Q(\acc_ext[10] ));
 sky130_fd_sc_hd__dfxtp_2 _434_ (.CLK(clknet_1_0__leaf_clk),
    .D(_011_),
    .Q(\acc_ext[11] ));
 sky130_fd_sc_hd__buf_2 _450_ (.A(acc_over_255),
    .X(uio_out[0]));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_0__f_clk (.A(clknet_0_clk),
    .X(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_1__f_clk (.A(clknet_0_clk),
    .X(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout12 (.A(_132_),
    .X(net12));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout13 (.A(_133_),
    .X(net13));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout15 (.A(\acc_ext[11] ),
    .X(net15));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout16 (.A(_136_),
    .X(net16));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout17 (.A(net6),
    .X(net17));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout18 (.A(net6),
    .X(net18));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout19 (.A(net5),
    .X(net19));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout20 (.A(net10),
    .X(net20));
 sky130_fd_sc_hd__dlygate4sd3_1 hold35 (.A(\acc_ext[9] ),
    .X(net35));
 sky130_fd_sc_hd__dlygate4sd3_1 hold36 (.A(\acc_ext[8] ),
    .X(net36));
 sky130_fd_sc_hd__dlygate4sd3_1 hold37 (.A(\acc_ext[3] ),
    .X(net37));
 sky130_fd_sc_hd__dlygate4sd3_1 hold38 (.A(\acc_ext[6] ),
    .X(net38));
 sky130_fd_sc_hd__dlygate4sd3_1 hold39 (.A(\acc_ext[7] ),
    .X(net39));
 sky130_fd_sc_hd__dlygate4sd3_1 hold40 (.A(\acc_ext[4] ),
    .X(net40));
 sky130_fd_sc_hd__dlygate4sd3_1 hold41 (.A(\acc_ext[0] ),
    .X(net41));
 sky130_fd_sc_hd__dlygate4sd3_1 hold42 (.A(\acc_ext[10] ),
    .X(net42));
 sky130_fd_sc_hd__dlygate4sd3_1 hold43 (.A(\acc_ext[5] ),
    .X(net43));
 sky130_fd_sc_hd__dlygate4sd3_1 hold44 (.A(\acc_ext[2] ),
    .X(net44));
 sky130_fd_sc_hd__dlygate4sd3_1 hold45 (.A(\acc_ext[1] ),
    .X(net45));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input1 (.A(rst_n),
    .X(net1));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input10 (.A(uio_in[0]),
    .X(net10));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input11 (.A(uio_in[1]),
    .X(net11));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input2 (.A(ui_in[0]),
    .X(net2));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input3 (.A(ui_in[1]),
    .X(net3));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input4 (.A(ui_in[2]),
    .X(net4));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input5 (.A(ui_in[3]),
    .X(net5));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input6 (.A(ui_in[4]),
    .X(net6));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input7 (.A(ui_in[5]),
    .X(net7));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input8 (.A(ui_in[6]),
    .X(net8));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input9 (.A(ui_in[7]),
    .X(net9));
 sky130_fd_sc_hd__clkbuf_2 max_cap14 (.A(_107_),
    .X(net14));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu (.LO(net));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu_21 (.LO(net21));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu_22 (.LO(net22));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu_23 (.LO(net23));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu_24 (.LO(net24));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu_25 (.LO(net25));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu_26 (.LO(net26));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu_27 (.LO(net27));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu_28 (.LO(net28));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu_29 (.LO(net29));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu_30 (.LO(net30));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu_31 (.LO(net31));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu_32 (.LO(net32));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu_33 (.LO(net33));
 sky130_fd_sc_hd__conb_1 tt_um_wontufree_mac_relu_34 (.HI(net34));
 assign uio_oe[0] = net34;
 assign uio_oe[1] = net;
 assign uio_oe[2] = net21;
 assign uio_oe[3] = net22;
 assign uio_oe[4] = net23;
 assign uio_oe[5] = net24;
 assign uio_oe[6] = net25;
 assign uio_oe[7] = net26;
 assign uio_out[1] = net27;
 assign uio_out[2] = net28;
 assign uio_out[3] = net29;
 assign uio_out[4] = net30;
 assign uio_out[5] = net31;
 assign uio_out[6] = net32;
 assign uio_out[7] = net33;
endmodule
