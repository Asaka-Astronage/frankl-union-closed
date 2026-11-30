module

public import CompactData.Common0_000
public import CompactData.Common0_006
public import CompactData.Common0_012
public import CompactData.Common0_018
public import CompactData.Common0_024
public import CompactData.Common0_030
public import CompactData.Common0_036
public import CompactData.Common0_042
public import CompactData.Common0_048
public import CompactData.Common0_054
public import CompactData.Common0_060
public import CompactData.Common0_066
public import CompactData.Common0_072
public import CompactData.Common0_078
public import CompactData.Common0_084
public import CompactData.Common0_090
public import CompactData.Common0_096
public import CompactData.Common0_102
public import CompactData.Common0_108
public import CompactData.Common0_114
public import CompactData.Common0_120
public import CompactData.Common0_126
public import CompactData.Common0_132
public import CompactData.Common0_138
public import CompactData.Common1_000
public import CompactData.Common1_006
public import CompactData.Common1_012
public import CompactData.Common1_018
public import CompactData.Common1_024
public import CompactData.Common1_030
public import CompactData.Common1_036
public import CompactData.Common1_042
public import CompactData.Common1_048
public import CompactData.Common1_054
public import CompactData.Common1_060
public import CompactData.Common1_066
public import CompactData.Common1_072
public import CompactData.Common1_078
public import CompactData.Common1_084
public import CompactData.Common1_090
public import CompactData.Common1_096
public import CompactData.Common1_102
public import CompactData.Common1_108
public import CompactData.Common1_114
public import CompactData.Common1_120
public import CompactData.Common1_126
public import CompactData.Common1_132
public import CompactData.Common1_138
public import CompactData.Common2_000
public import CompactData.Common2_006
public import CompactData.Common2_012
public import CompactData.Common2_018
public import CompactData.Common2_024
public import CompactData.Common2_030
public import CompactData.Common2_036
public import CompactData.Common2_042
public import CompactData.Common2_048
public import CompactData.Common2_054
public import CompactData.Common2_060
public import CompactData.Common2_066
public import CompactData.Common2_072
public import CompactData.Common2_078
public import CompactData.Common2_084
public import CompactData.Common2_090
public import CompactData.Common2_096
public import CompactData.Common2_102
public import CompactData.Common2_108
public import CompactData.Common2_114
public import CompactData.Common2_120
public import CompactData.Common2_126
public import CompactData.Common2_132
public import CompactData.Common2_138
public import CompactData.Common3_000
public import CompactData.Common3_006
public import CompactData.Common3_012
public import CompactData.Common3_018
public import CompactData.Common3_024
public import CompactData.Common3_030
public import CompactData.Common3_036
public import CompactData.Common3_042
public import CompactData.Common3_048
public import CompactData.Common3_054
public import CompactData.Common3_060
public import CompactData.Common3_066
public import CompactData.Common3_072
public import CompactData.Common3_078
public import CompactData.Common3_084
public import CompactData.Common3_090
public import CompactData.Common3_096
public import CompactData.Common3_102
public import CompactData.Common3_108
public import CompactData.Common3_114
public import CompactData.Common3_120
public import CompactData.Common3_126
public import CompactData.Common3_132
public import CompactData.Common3_138

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def select0 (i : ℕ) : CommonRow := (if i<70 then (if i<35 then (if i<17 then (if i<8 then (if i<4 then (if i<2 then (if i<1 then row0_0 else row0_1) else (if i<3 then row0_2 else row0_3)) else (if i<6 then (if i<5 then row0_4 else row0_5) else (if i<7 then row0_6 else row0_7))) else (if i<12 then (if i<10 then (if i<9 then row0_8 else row0_9) else (if i<11 then row0_10 else row0_11)) else (if i<14 then (if i<13 then row0_12 else row0_13) else (if i<15 then row0_14 else (if i<16 then row0_15 else row0_16))))) else (if i<26 then (if i<21 then (if i<19 then (if i<18 then row0_17 else row0_18) else (if i<20 then row0_19 else row0_20)) else (if i<23 then (if i<22 then row0_21 else row0_22) else (if i<24 then row0_23 else (if i<25 then row0_24 else row0_25)))) else (if i<30 then (if i<28 then (if i<27 then row0_26 else row0_27) else (if i<29 then row0_28 else row0_29)) else (if i<32 then (if i<31 then row0_30 else row0_31) else (if i<33 then row0_32 else (if i<34 then row0_33 else row0_34)))))) else (if i<52 then (if i<43 then (if i<39 then (if i<37 then (if i<36 then row0_35 else row0_36) else (if i<38 then row0_37 else row0_38)) else (if i<41 then (if i<40 then row0_39 else row0_40) else (if i<42 then row0_41 else row0_42))) else (if i<47 then (if i<45 then (if i<44 then row0_43 else row0_44) else (if i<46 then row0_45 else row0_46)) else (if i<49 then (if i<48 then row0_47 else row0_48) else (if i<50 then row0_49 else (if i<51 then row0_50 else row0_51))))) else (if i<61 then (if i<56 then (if i<54 then (if i<53 then row0_52 else row0_53) else (if i<55 then row0_54 else row0_55)) else (if i<58 then (if i<57 then row0_56 else row0_57) else (if i<59 then row0_58 else (if i<60 then row0_59 else row0_60)))) else (if i<65 then (if i<63 then (if i<62 then row0_61 else row0_62) else (if i<64 then row0_63 else row0_64)) else (if i<67 then (if i<66 then row0_65 else row0_66) else (if i<68 then row0_67 else (if i<69 then row0_68 else row0_69))))))) else (if i<105 then (if i<87 then (if i<78 then (if i<74 then (if i<72 then (if i<71 then row0_70 else row0_71) else (if i<73 then row0_72 else row0_73)) else (if i<76 then (if i<75 then row0_74 else row0_75) else (if i<77 then row0_76 else row0_77))) else (if i<82 then (if i<80 then (if i<79 then row0_78 else row0_79) else (if i<81 then row0_80 else row0_81)) else (if i<84 then (if i<83 then row0_82 else row0_83) else (if i<85 then row0_84 else (if i<86 then row0_85 else row0_86))))) else (if i<96 then (if i<91 then (if i<89 then (if i<88 then row0_87 else row0_88) else (if i<90 then row0_89 else row0_90)) else (if i<93 then (if i<92 then row0_91 else row0_92) else (if i<94 then row0_93 else (if i<95 then row0_94 else row0_95)))) else (if i<100 then (if i<98 then (if i<97 then row0_96 else row0_97) else (if i<99 then row0_98 else row0_99)) else (if i<102 then (if i<101 then row0_100 else row0_101) else (if i<103 then row0_102 else (if i<104 then row0_103 else row0_104)))))) else (if i<123 then (if i<114 then (if i<109 then (if i<107 then (if i<106 then row0_105 else row0_106) else (if i<108 then row0_107 else row0_108)) else (if i<111 then (if i<110 then row0_109 else row0_110) else (if i<112 then row0_111 else (if i<113 then row0_112 else row0_113)))) else (if i<118 then (if i<116 then (if i<115 then row0_114 else row0_115) else (if i<117 then row0_116 else row0_117)) else (if i<120 then (if i<119 then row0_118 else row0_119) else (if i<121 then row0_120 else (if i<122 then row0_121 else row0_122))))) else (if i<132 then (if i<127 then (if i<125 then (if i<124 then row0_123 else row0_124) else (if i<126 then row0_125 else row0_126)) else (if i<129 then (if i<128 then row0_127 else row0_128) else (if i<130 then row0_129 else (if i<131 then row0_130 else row0_131)))) else (if i<136 then (if i<134 then (if i<133 then row0_132 else row0_133) else (if i<135 then row0_134 else row0_135)) else (if i<138 then (if i<137 then row0_136 else row0_137) else (if i<139 then row0_138 else (if i<140 then row0_139 else row0_140))))))))
def select1 (i : ℕ) : CommonRow := (if i<70 then (if i<35 then (if i<17 then (if i<8 then (if i<4 then (if i<2 then (if i<1 then row1_0 else row1_1) else (if i<3 then row1_2 else row1_3)) else (if i<6 then (if i<5 then row1_4 else row1_5) else (if i<7 then row1_6 else row1_7))) else (if i<12 then (if i<10 then (if i<9 then row1_8 else row1_9) else (if i<11 then row1_10 else row1_11)) else (if i<14 then (if i<13 then row1_12 else row1_13) else (if i<15 then row1_14 else (if i<16 then row1_15 else row1_16))))) else (if i<26 then (if i<21 then (if i<19 then (if i<18 then row1_17 else row1_18) else (if i<20 then row1_19 else row1_20)) else (if i<23 then (if i<22 then row1_21 else row1_22) else (if i<24 then row1_23 else (if i<25 then row1_24 else row1_25)))) else (if i<30 then (if i<28 then (if i<27 then row1_26 else row1_27) else (if i<29 then row1_28 else row1_29)) else (if i<32 then (if i<31 then row1_30 else row1_31) else (if i<33 then row1_32 else (if i<34 then row1_33 else row1_34)))))) else (if i<52 then (if i<43 then (if i<39 then (if i<37 then (if i<36 then row1_35 else row1_36) else (if i<38 then row1_37 else row1_38)) else (if i<41 then (if i<40 then row1_39 else row1_40) else (if i<42 then row1_41 else row1_42))) else (if i<47 then (if i<45 then (if i<44 then row1_43 else row1_44) else (if i<46 then row1_45 else row1_46)) else (if i<49 then (if i<48 then row1_47 else row1_48) else (if i<50 then row1_49 else (if i<51 then row1_50 else row1_51))))) else (if i<61 then (if i<56 then (if i<54 then (if i<53 then row1_52 else row1_53) else (if i<55 then row1_54 else row1_55)) else (if i<58 then (if i<57 then row1_56 else row1_57) else (if i<59 then row1_58 else (if i<60 then row1_59 else row1_60)))) else (if i<65 then (if i<63 then (if i<62 then row1_61 else row1_62) else (if i<64 then row1_63 else row1_64)) else (if i<67 then (if i<66 then row1_65 else row1_66) else (if i<68 then row1_67 else (if i<69 then row1_68 else row1_69))))))) else (if i<105 then (if i<87 then (if i<78 then (if i<74 then (if i<72 then (if i<71 then row1_70 else row1_71) else (if i<73 then row1_72 else row1_73)) else (if i<76 then (if i<75 then row1_74 else row1_75) else (if i<77 then row1_76 else row1_77))) else (if i<82 then (if i<80 then (if i<79 then row1_78 else row1_79) else (if i<81 then row1_80 else row1_81)) else (if i<84 then (if i<83 then row1_82 else row1_83) else (if i<85 then row1_84 else (if i<86 then row1_85 else row1_86))))) else (if i<96 then (if i<91 then (if i<89 then (if i<88 then row1_87 else row1_88) else (if i<90 then row1_89 else row1_90)) else (if i<93 then (if i<92 then row1_91 else row1_92) else (if i<94 then row1_93 else (if i<95 then row1_94 else row1_95)))) else (if i<100 then (if i<98 then (if i<97 then row1_96 else row1_97) else (if i<99 then row1_98 else row1_99)) else (if i<102 then (if i<101 then row1_100 else row1_101) else (if i<103 then row1_102 else (if i<104 then row1_103 else row1_104)))))) else (if i<123 then (if i<114 then (if i<109 then (if i<107 then (if i<106 then row1_105 else row1_106) else (if i<108 then row1_107 else row1_108)) else (if i<111 then (if i<110 then row1_109 else row1_110) else (if i<112 then row1_111 else (if i<113 then row1_112 else row1_113)))) else (if i<118 then (if i<116 then (if i<115 then row1_114 else row1_115) else (if i<117 then row1_116 else row1_117)) else (if i<120 then (if i<119 then row1_118 else row1_119) else (if i<121 then row1_120 else (if i<122 then row1_121 else row1_122))))) else (if i<132 then (if i<127 then (if i<125 then (if i<124 then row1_123 else row1_124) else (if i<126 then row1_125 else row1_126)) else (if i<129 then (if i<128 then row1_127 else row1_128) else (if i<130 then row1_129 else (if i<131 then row1_130 else row1_131)))) else (if i<136 then (if i<134 then (if i<133 then row1_132 else row1_133) else (if i<135 then row1_134 else row1_135)) else (if i<138 then (if i<137 then row1_136 else row1_137) else (if i<139 then row1_138 else (if i<140 then row1_139 else row1_140))))))))
def select2 (i : ℕ) : CommonRow := (if i<70 then (if i<35 then (if i<17 then (if i<8 then (if i<4 then (if i<2 then (if i<1 then row2_0 else row2_1) else (if i<3 then row2_2 else row2_3)) else (if i<6 then (if i<5 then row2_4 else row2_5) else (if i<7 then row2_6 else row2_7))) else (if i<12 then (if i<10 then (if i<9 then row2_8 else row2_9) else (if i<11 then row2_10 else row2_11)) else (if i<14 then (if i<13 then row2_12 else row2_13) else (if i<15 then row2_14 else (if i<16 then row2_15 else row2_16))))) else (if i<26 then (if i<21 then (if i<19 then (if i<18 then row2_17 else row2_18) else (if i<20 then row2_19 else row2_20)) else (if i<23 then (if i<22 then row2_21 else row2_22) else (if i<24 then row2_23 else (if i<25 then row2_24 else row2_25)))) else (if i<30 then (if i<28 then (if i<27 then row2_26 else row2_27) else (if i<29 then row2_28 else row2_29)) else (if i<32 then (if i<31 then row2_30 else row2_31) else (if i<33 then row2_32 else (if i<34 then row2_33 else row2_34)))))) else (if i<52 then (if i<43 then (if i<39 then (if i<37 then (if i<36 then row2_35 else row2_36) else (if i<38 then row2_37 else row2_38)) else (if i<41 then (if i<40 then row2_39 else row2_40) else (if i<42 then row2_41 else row2_42))) else (if i<47 then (if i<45 then (if i<44 then row2_43 else row2_44) else (if i<46 then row2_45 else row2_46)) else (if i<49 then (if i<48 then row2_47 else row2_48) else (if i<50 then row2_49 else (if i<51 then row2_50 else row2_51))))) else (if i<61 then (if i<56 then (if i<54 then (if i<53 then row2_52 else row2_53) else (if i<55 then row2_54 else row2_55)) else (if i<58 then (if i<57 then row2_56 else row2_57) else (if i<59 then row2_58 else (if i<60 then row2_59 else row2_60)))) else (if i<65 then (if i<63 then (if i<62 then row2_61 else row2_62) else (if i<64 then row2_63 else row2_64)) else (if i<67 then (if i<66 then row2_65 else row2_66) else (if i<68 then row2_67 else (if i<69 then row2_68 else row2_69))))))) else (if i<105 then (if i<87 then (if i<78 then (if i<74 then (if i<72 then (if i<71 then row2_70 else row2_71) else (if i<73 then row2_72 else row2_73)) else (if i<76 then (if i<75 then row2_74 else row2_75) else (if i<77 then row2_76 else row2_77))) else (if i<82 then (if i<80 then (if i<79 then row2_78 else row2_79) else (if i<81 then row2_80 else row2_81)) else (if i<84 then (if i<83 then row2_82 else row2_83) else (if i<85 then row2_84 else (if i<86 then row2_85 else row2_86))))) else (if i<96 then (if i<91 then (if i<89 then (if i<88 then row2_87 else row2_88) else (if i<90 then row2_89 else row2_90)) else (if i<93 then (if i<92 then row2_91 else row2_92) else (if i<94 then row2_93 else (if i<95 then row2_94 else row2_95)))) else (if i<100 then (if i<98 then (if i<97 then row2_96 else row2_97) else (if i<99 then row2_98 else row2_99)) else (if i<102 then (if i<101 then row2_100 else row2_101) else (if i<103 then row2_102 else (if i<104 then row2_103 else row2_104)))))) else (if i<123 then (if i<114 then (if i<109 then (if i<107 then (if i<106 then row2_105 else row2_106) else (if i<108 then row2_107 else row2_108)) else (if i<111 then (if i<110 then row2_109 else row2_110) else (if i<112 then row2_111 else (if i<113 then row2_112 else row2_113)))) else (if i<118 then (if i<116 then (if i<115 then row2_114 else row2_115) else (if i<117 then row2_116 else row2_117)) else (if i<120 then (if i<119 then row2_118 else row2_119) else (if i<121 then row2_120 else (if i<122 then row2_121 else row2_122))))) else (if i<132 then (if i<127 then (if i<125 then (if i<124 then row2_123 else row2_124) else (if i<126 then row2_125 else row2_126)) else (if i<129 then (if i<128 then row2_127 else row2_128) else (if i<130 then row2_129 else (if i<131 then row2_130 else row2_131)))) else (if i<136 then (if i<134 then (if i<133 then row2_132 else row2_133) else (if i<135 then row2_134 else row2_135)) else (if i<138 then (if i<137 then row2_136 else row2_137) else (if i<139 then row2_138 else (if i<140 then row2_139 else row2_140))))))))
def select3 (i : ℕ) : CommonRow := (if i<70 then (if i<35 then (if i<17 then (if i<8 then (if i<4 then (if i<2 then (if i<1 then row3_0 else row3_1) else (if i<3 then row3_2 else row3_3)) else (if i<6 then (if i<5 then row3_4 else row3_5) else (if i<7 then row3_6 else row3_7))) else (if i<12 then (if i<10 then (if i<9 then row3_8 else row3_9) else (if i<11 then row3_10 else row3_11)) else (if i<14 then (if i<13 then row3_12 else row3_13) else (if i<15 then row3_14 else (if i<16 then row3_15 else row3_16))))) else (if i<26 then (if i<21 then (if i<19 then (if i<18 then row3_17 else row3_18) else (if i<20 then row3_19 else row3_20)) else (if i<23 then (if i<22 then row3_21 else row3_22) else (if i<24 then row3_23 else (if i<25 then row3_24 else row3_25)))) else (if i<30 then (if i<28 then (if i<27 then row3_26 else row3_27) else (if i<29 then row3_28 else row3_29)) else (if i<32 then (if i<31 then row3_30 else row3_31) else (if i<33 then row3_32 else (if i<34 then row3_33 else row3_34)))))) else (if i<52 then (if i<43 then (if i<39 then (if i<37 then (if i<36 then row3_35 else row3_36) else (if i<38 then row3_37 else row3_38)) else (if i<41 then (if i<40 then row3_39 else row3_40) else (if i<42 then row3_41 else row3_42))) else (if i<47 then (if i<45 then (if i<44 then row3_43 else row3_44) else (if i<46 then row3_45 else row3_46)) else (if i<49 then (if i<48 then row3_47 else row3_48) else (if i<50 then row3_49 else (if i<51 then row3_50 else row3_51))))) else (if i<61 then (if i<56 then (if i<54 then (if i<53 then row3_52 else row3_53) else (if i<55 then row3_54 else row3_55)) else (if i<58 then (if i<57 then row3_56 else row3_57) else (if i<59 then row3_58 else (if i<60 then row3_59 else row3_60)))) else (if i<65 then (if i<63 then (if i<62 then row3_61 else row3_62) else (if i<64 then row3_63 else row3_64)) else (if i<67 then (if i<66 then row3_65 else row3_66) else (if i<68 then row3_67 else (if i<69 then row3_68 else row3_69))))))) else (if i<105 then (if i<87 then (if i<78 then (if i<74 then (if i<72 then (if i<71 then row3_70 else row3_71) else (if i<73 then row3_72 else row3_73)) else (if i<76 then (if i<75 then row3_74 else row3_75) else (if i<77 then row3_76 else row3_77))) else (if i<82 then (if i<80 then (if i<79 then row3_78 else row3_79) else (if i<81 then row3_80 else row3_81)) else (if i<84 then (if i<83 then row3_82 else row3_83) else (if i<85 then row3_84 else (if i<86 then row3_85 else row3_86))))) else (if i<96 then (if i<91 then (if i<89 then (if i<88 then row3_87 else row3_88) else (if i<90 then row3_89 else row3_90)) else (if i<93 then (if i<92 then row3_91 else row3_92) else (if i<94 then row3_93 else (if i<95 then row3_94 else row3_95)))) else (if i<100 then (if i<98 then (if i<97 then row3_96 else row3_97) else (if i<99 then row3_98 else row3_99)) else (if i<102 then (if i<101 then row3_100 else row3_101) else (if i<103 then row3_102 else (if i<104 then row3_103 else row3_104)))))) else (if i<123 then (if i<114 then (if i<109 then (if i<107 then (if i<106 then row3_105 else row3_106) else (if i<108 then row3_107 else row3_108)) else (if i<111 then (if i<110 then row3_109 else row3_110) else (if i<112 then row3_111 else (if i<113 then row3_112 else row3_113)))) else (if i<118 then (if i<116 then (if i<115 then row3_114 else row3_115) else (if i<117 then row3_116 else row3_117)) else (if i<120 then (if i<119 then row3_118 else row3_119) else (if i<121 then row3_120 else (if i<122 then row3_121 else row3_122))))) else (if i<132 then (if i<127 then (if i<125 then (if i<124 then row3_123 else row3_124) else (if i<126 then row3_125 else row3_126)) else (if i<129 then (if i<128 then row3_127 else row3_128) else (if i<130 then row3_129 else (if i<131 then row3_130 else row3_131)))) else (if i<136 then (if i<134 then (if i<133 then row3_132 else row3_133) else (if i<135 then row3_134 else row3_135)) else (if i<138 then (if i<137 then row3_136 else row3_137) else (if i<139 then row3_138 else (if i<140 then row3_139 else row3_140))))))))
def commonRow (b i : ℕ) : CommonRow := (if b<2 then (if b<1 then select0 i else select1 i) else (if b<3 then select2 i else select3 i))
theorem common_indices : ∀ (b : Fin 4) (i : N), (commonRow b i).block=b.val ∧ (commonRow b i).index=i.val := by decide +kernel

end
end Frankl.Compact.Data
