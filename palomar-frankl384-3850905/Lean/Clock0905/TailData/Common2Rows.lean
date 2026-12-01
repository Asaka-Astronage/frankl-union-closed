module

public import Clock0905.TailData.Common2Part00
public import Clock0905.TailData.Common2Part01
public import Clock0905.TailData.Common2Part02
public import Clock0905.TailData.Common2Part03
public import Clock0905.TailData.Common2Part04
public import Clock0905.TailData.Common2Part05
public import Clock0905.TailData.Common2Part06
public import Clock0905.TailData.Common2Part07
public import Clock0905.TailData.Common2Part08
public import Clock0905.TailData.Common2Part09
public import Clock0905.TailData.Common2Part10
public import Clock0905.TailData.Common2Part11
public import Clock0905.TailData.Common2Part12
public import Clock0905.TailData.Common2Part13
public import Clock0905.TailData.Common2Part14
public import Clock0905.TailData.Common2Part15
public import Clock0905.TailData.Common2Part16
public import Clock0905.TailData.Common2Part17
public import Clock0905.TailData.Common2Part18
public import Clock0905.TailData.Common2Part19
public import Clock0905.TailData.Common2Part20
public import Clock0905.TailData.Common2Part21
public import Clock0905.TailData.Common2Part22
public import Clock0905.TailData.Common2Part23
public import Clock0905.TailData.Common2Part24
public import Clock0905.TailData.Common2Part25
public import Clock0905.TailData.Common2Part26
public import Clock0905.TailData.Common2Part27
public import Clock0905.TailData.Common2Part28
public import Clock0905.TailData.Common2Part29
public import Clock0905.TailData.Common2Part30
public import Clock0905.TailData.Common2Part31
public import Clock0905.TailData.Common2Part32
public import Clock0905.TailData.Common2Part33
public import Clock0905.TailData.Common2Part34
public import Clock0905.TailData.Common2Part35
public import Clock0905.TailData.Common2Part36
public import Clock0905.TailData.Common2Part37
public import Clock0905.TailData.Common2Part38
public import Clock0905.TailData.Common2Part39
public import Clock0905.TailData.Common2Part40
public import Clock0905.TailData.Common2Part41
public import Clock0905.TailData.Common2Part42
public import Clock0905.TailData.Common2Part43
public import Clock0905.TailData.Common2Part44
public import Clock0905.TailData.Common2Part45
public import Clock0905.TailData.Common2Part46
public import Clock0905.TailData.Common2Part47
public import Clock0905.TailData.Common2Part48
public import Clock0905.TailData.Common2Part49
public import Clock0905.TailData.Common2Part50
public import Clock0905.TailData.Common2Part51
public import Clock0905.TailData.Common2Part52
public import Clock0905.TailData.Common2Part53
public import Clock0905.TailData.Common2Part54
public import Clock0905.TailData.Common2Part55
public import Clock0905.TailData.Common2Part56
public import Clock0905.TailData.Common2Part57
public import Clock0905.TailData.Common2Part58

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def commons2 : Vector IntTable 233 := #v[common2r0,common2r1,common2r2,common2r3,common2r4,common2r5,common2r6,common2r7,common2r8,common2r9,common2r10,common2r11,common2r12,common2r13,common2r14,common2r15,common2r16,common2r17,common2r18,common2r19,common2r20,common2r21,common2r22,common2r23,common2r24,common2r25,common2r26,common2r27,common2r28,common2r29,common2r30,common2r31,common2r32,common2r33,common2r34,common2r35,common2r36,common2r37,common2r38,common2r39,common2r40,common2r41,common2r42,common2r43,common2r44,common2r45,common2r46,common2r47,common2r48,common2r49,common2r50,common2r51,common2r52,common2r53,common2r54,common2r55,common2r56,common2r57,common2r58,common2r59,common2r60,common2r61,common2r62,common2r63,common2r64,common2r65,common2r66,common2r67,common2r68,common2r69,common2r70,common2r71,common2r72,common2r73,common2r74,common2r75,common2r76,common2r77,common2r78,common2r79,common2r80,common2r81,common2r82,common2r83,common2r84,common2r85,common2r86,common2r87,common2r88,common2r89,common2r90,common2r91,common2r92,common2r93,common2r94,common2r95,common2r96,common2r97,common2r98,common2r99,common2r100,common2r101,common2r102,common2r103,common2r104,common2r105,common2r106,common2r107,common2r108,common2r109,common2r110,common2r111,common2r112,common2r113,common2r114,common2r115,common2r116,common2r117,common2r118,common2r119,common2r120,common2r121,common2r122,common2r123,common2r124,common2r125,common2r126,common2r127,common2r128,common2r129,common2r130,common2r131,common2r132,common2r133,common2r134,common2r135,common2r136,common2r137,common2r138,common2r139,common2r140,common2r141,common2r142,common2r143,common2r144,common2r145,common2r146,common2r147,common2r148,common2r149,common2r150,common2r151,common2r152,common2r153,common2r154,common2r155,common2r156,common2r157,common2r158,common2r159,common2r160,common2r161,common2r162,common2r163,common2r164,common2r165,common2r166,common2r167,common2r168,common2r169,common2r170,common2r171,common2r172,common2r173,common2r174,common2r175,common2r176,common2r177,common2r178,common2r179,common2r180,common2r181,common2r182,common2r183,common2r184,common2r185,common2r186,common2r187,common2r188,common2r189,common2r190,common2r191,common2r192,common2r193,common2r194,common2r195,common2r196,common2r197,common2r198,common2r199,common2r200,common2r201,common2r202,common2r203,common2r204,common2r205,common2r206,common2r207,common2r208,common2r209,common2r210,common2r211,common2r212,common2r213,common2r214,common2r215,common2r216,common2r217,common2r218,common2r219,common2r220,common2r221,common2r222,common2r223,common2r224,common2r225,common2r226,common2r227,common2r228,common2r229,common2r230,common2r231,common2r232]
theorem commons2Valid (i j : Fin 233) : (commons2[i].get j.val:ℚ) ≤ commonQ 64 i j := by
  fin_cases i
  · exact common2r0_le j
  · exact common2r1_le j
  · exact common2r2_le j
  · exact common2r3_le j
  · exact common2r4_le j
  · exact common2r5_le j
  · exact common2r6_le j
  · exact common2r7_le j
  · exact common2r8_le j
  · exact common2r9_le j
  · exact common2r10_le j
  · exact common2r11_le j
  · exact common2r12_le j
  · exact common2r13_le j
  · exact common2r14_le j
  · exact common2r15_le j
  · exact common2r16_le j
  · exact common2r17_le j
  · exact common2r18_le j
  · exact common2r19_le j
  · exact common2r20_le j
  · exact common2r21_le j
  · exact common2r22_le j
  · exact common2r23_le j
  · exact common2r24_le j
  · exact common2r25_le j
  · exact common2r26_le j
  · exact common2r27_le j
  · exact common2r28_le j
  · exact common2r29_le j
  · exact common2r30_le j
  · exact common2r31_le j
  · exact common2r32_le j
  · exact common2r33_le j
  · exact common2r34_le j
  · exact common2r35_le j
  · exact common2r36_le j
  · exact common2r37_le j
  · exact common2r38_le j
  · exact common2r39_le j
  · exact common2r40_le j
  · exact common2r41_le j
  · exact common2r42_le j
  · exact common2r43_le j
  · exact common2r44_le j
  · exact common2r45_le j
  · exact common2r46_le j
  · exact common2r47_le j
  · exact common2r48_le j
  · exact common2r49_le j
  · exact common2r50_le j
  · exact common2r51_le j
  · exact common2r52_le j
  · exact common2r53_le j
  · exact common2r54_le j
  · exact common2r55_le j
  · exact common2r56_le j
  · exact common2r57_le j
  · exact common2r58_le j
  · exact common2r59_le j
  · exact common2r60_le j
  · exact common2r61_le j
  · exact common2r62_le j
  · exact common2r63_le j
  · exact common2r64_le j
  · exact common2r65_le j
  · exact common2r66_le j
  · exact common2r67_le j
  · exact common2r68_le j
  · exact common2r69_le j
  · exact common2r70_le j
  · exact common2r71_le j
  · exact common2r72_le j
  · exact common2r73_le j
  · exact common2r74_le j
  · exact common2r75_le j
  · exact common2r76_le j
  · exact common2r77_le j
  · exact common2r78_le j
  · exact common2r79_le j
  · exact common2r80_le j
  · exact common2r81_le j
  · exact common2r82_le j
  · exact common2r83_le j
  · exact common2r84_le j
  · exact common2r85_le j
  · exact common2r86_le j
  · exact common2r87_le j
  · exact common2r88_le j
  · exact common2r89_le j
  · exact common2r90_le j
  · exact common2r91_le j
  · exact common2r92_le j
  · exact common2r93_le j
  · exact common2r94_le j
  · exact common2r95_le j
  · exact common2r96_le j
  · exact common2r97_le j
  · exact common2r98_le j
  · exact common2r99_le j
  · exact common2r100_le j
  · exact common2r101_le j
  · exact common2r102_le j
  · exact common2r103_le j
  · exact common2r104_le j
  · exact common2r105_le j
  · exact common2r106_le j
  · exact common2r107_le j
  · exact common2r108_le j
  · exact common2r109_le j
  · exact common2r110_le j
  · exact common2r111_le j
  · exact common2r112_le j
  · exact common2r113_le j
  · exact common2r114_le j
  · exact common2r115_le j
  · exact common2r116_le j
  · exact common2r117_le j
  · exact common2r118_le j
  · exact common2r119_le j
  · exact common2r120_le j
  · exact common2r121_le j
  · exact common2r122_le j
  · exact common2r123_le j
  · exact common2r124_le j
  · exact common2r125_le j
  · exact common2r126_le j
  · exact common2r127_le j
  · exact common2r128_le j
  · exact common2r129_le j
  · exact common2r130_le j
  · exact common2r131_le j
  · exact common2r132_le j
  · exact common2r133_le j
  · exact common2r134_le j
  · exact common2r135_le j
  · exact common2r136_le j
  · exact common2r137_le j
  · exact common2r138_le j
  · exact common2r139_le j
  · exact common2r140_le j
  · exact common2r141_le j
  · exact common2r142_le j
  · exact common2r143_le j
  · exact common2r144_le j
  · exact common2r145_le j
  · exact common2r146_le j
  · exact common2r147_le j
  · exact common2r148_le j
  · exact common2r149_le j
  · exact common2r150_le j
  · exact common2r151_le j
  · exact common2r152_le j
  · exact common2r153_le j
  · exact common2r154_le j
  · exact common2r155_le j
  · exact common2r156_le j
  · exact common2r157_le j
  · exact common2r158_le j
  · exact common2r159_le j
  · exact common2r160_le j
  · exact common2r161_le j
  · exact common2r162_le j
  · exact common2r163_le j
  · exact common2r164_le j
  · exact common2r165_le j
  · exact common2r166_le j
  · exact common2r167_le j
  · exact common2r168_le j
  · exact common2r169_le j
  · exact common2r170_le j
  · exact common2r171_le j
  · exact common2r172_le j
  · exact common2r173_le j
  · exact common2r174_le j
  · exact common2r175_le j
  · exact common2r176_le j
  · exact common2r177_le j
  · exact common2r178_le j
  · exact common2r179_le j
  · exact common2r180_le j
  · exact common2r181_le j
  · exact common2r182_le j
  · exact common2r183_le j
  · exact common2r184_le j
  · exact common2r185_le j
  · exact common2r186_le j
  · exact common2r187_le j
  · exact common2r188_le j
  · exact common2r189_le j
  · exact common2r190_le j
  · exact common2r191_le j
  · exact common2r192_le j
  · exact common2r193_le j
  · exact common2r194_le j
  · exact common2r195_le j
  · exact common2r196_le j
  · exact common2r197_le j
  · exact common2r198_le j
  · exact common2r199_le j
  · exact common2r200_le j
  · exact common2r201_le j
  · exact common2r202_le j
  · exact common2r203_le j
  · exact common2r204_le j
  · exact common2r205_le j
  · exact common2r206_le j
  · exact common2r207_le j
  · exact common2r208_le j
  · exact common2r209_le j
  · exact common2r210_le j
  · exact common2r211_le j
  · exact common2r212_le j
  · exact common2r213_le j
  · exact common2r214_le j
  · exact common2r215_le j
  · exact common2r216_le j
  · exact common2r217_le j
  · exact common2r218_le j
  · exact common2r219_le j
  · exact common2r220_le j
  · exact common2r221_le j
  · exact common2r222_le j
  · exact common2r223_le j
  · exact common2r224_le j
  · exact common2r225_le j
  · exact common2r226_le j
  · exact common2r227_le j
  · exact common2r228_le j
  · exact common2r229_le j
  · exact common2r230_le j
  · exact common2r231_le j
  · exact common2r232_le j

end Frankl.Clock0905.Data
