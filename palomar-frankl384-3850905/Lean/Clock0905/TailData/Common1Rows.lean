module

public import Clock0905.TailData.Common1Part00
public import Clock0905.TailData.Common1Part01
public import Clock0905.TailData.Common1Part02
public import Clock0905.TailData.Common1Part03
public import Clock0905.TailData.Common1Part04
public import Clock0905.TailData.Common1Part05
public import Clock0905.TailData.Common1Part06
public import Clock0905.TailData.Common1Part07
public import Clock0905.TailData.Common1Part08
public import Clock0905.TailData.Common1Part09
public import Clock0905.TailData.Common1Part10
public import Clock0905.TailData.Common1Part11
public import Clock0905.TailData.Common1Part12
public import Clock0905.TailData.Common1Part13
public import Clock0905.TailData.Common1Part14
public import Clock0905.TailData.Common1Part15
public import Clock0905.TailData.Common1Part16
public import Clock0905.TailData.Common1Part17
public import Clock0905.TailData.Common1Part18
public import Clock0905.TailData.Common1Part19
public import Clock0905.TailData.Common1Part20
public import Clock0905.TailData.Common1Part21
public import Clock0905.TailData.Common1Part22
public import Clock0905.TailData.Common1Part23
public import Clock0905.TailData.Common1Part24
public import Clock0905.TailData.Common1Part25
public import Clock0905.TailData.Common1Part26
public import Clock0905.TailData.Common1Part27
public import Clock0905.TailData.Common1Part28
public import Clock0905.TailData.Common1Part29
public import Clock0905.TailData.Common1Part30
public import Clock0905.TailData.Common1Part31
public import Clock0905.TailData.Common1Part32
public import Clock0905.TailData.Common1Part33
public import Clock0905.TailData.Common1Part34
public import Clock0905.TailData.Common1Part35
public import Clock0905.TailData.Common1Part36
public import Clock0905.TailData.Common1Part37
public import Clock0905.TailData.Common1Part38
public import Clock0905.TailData.Common1Part39
public import Clock0905.TailData.Common1Part40
public import Clock0905.TailData.Common1Part41
public import Clock0905.TailData.Common1Part42
public import Clock0905.TailData.Common1Part43
public import Clock0905.TailData.Common1Part44
public import Clock0905.TailData.Common1Part45
public import Clock0905.TailData.Common1Part46
public import Clock0905.TailData.Common1Part47
public import Clock0905.TailData.Common1Part48
public import Clock0905.TailData.Common1Part49
public import Clock0905.TailData.Common1Part50
public import Clock0905.TailData.Common1Part51
public import Clock0905.TailData.Common1Part52
public import Clock0905.TailData.Common1Part53
public import Clock0905.TailData.Common1Part54
public import Clock0905.TailData.Common1Part55
public import Clock0905.TailData.Common1Part56
public import Clock0905.TailData.Common1Part57
public import Clock0905.TailData.Common1Part58

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def commons1 : Vector IntTable 233 := #v[common1r0,common1r1,common1r2,common1r3,common1r4,common1r5,common1r6,common1r7,common1r8,common1r9,common1r10,common1r11,common1r12,common1r13,common1r14,common1r15,common1r16,common1r17,common1r18,common1r19,common1r20,common1r21,common1r22,common1r23,common1r24,common1r25,common1r26,common1r27,common1r28,common1r29,common1r30,common1r31,common1r32,common1r33,common1r34,common1r35,common1r36,common1r37,common1r38,common1r39,common1r40,common1r41,common1r42,common1r43,common1r44,common1r45,common1r46,common1r47,common1r48,common1r49,common1r50,common1r51,common1r52,common1r53,common1r54,common1r55,common1r56,common1r57,common1r58,common1r59,common1r60,common1r61,common1r62,common1r63,common1r64,common1r65,common1r66,common1r67,common1r68,common1r69,common1r70,common1r71,common1r72,common1r73,common1r74,common1r75,common1r76,common1r77,common1r78,common1r79,common1r80,common1r81,common1r82,common1r83,common1r84,common1r85,common1r86,common1r87,common1r88,common1r89,common1r90,common1r91,common1r92,common1r93,common1r94,common1r95,common1r96,common1r97,common1r98,common1r99,common1r100,common1r101,common1r102,common1r103,common1r104,common1r105,common1r106,common1r107,common1r108,common1r109,common1r110,common1r111,common1r112,common1r113,common1r114,common1r115,common1r116,common1r117,common1r118,common1r119,common1r120,common1r121,common1r122,common1r123,common1r124,common1r125,common1r126,common1r127,common1r128,common1r129,common1r130,common1r131,common1r132,common1r133,common1r134,common1r135,common1r136,common1r137,common1r138,common1r139,common1r140,common1r141,common1r142,common1r143,common1r144,common1r145,common1r146,common1r147,common1r148,common1r149,common1r150,common1r151,common1r152,common1r153,common1r154,common1r155,common1r156,common1r157,common1r158,common1r159,common1r160,common1r161,common1r162,common1r163,common1r164,common1r165,common1r166,common1r167,common1r168,common1r169,common1r170,common1r171,common1r172,common1r173,common1r174,common1r175,common1r176,common1r177,common1r178,common1r179,common1r180,common1r181,common1r182,common1r183,common1r184,common1r185,common1r186,common1r187,common1r188,common1r189,common1r190,common1r191,common1r192,common1r193,common1r194,common1r195,common1r196,common1r197,common1r198,common1r199,common1r200,common1r201,common1r202,common1r203,common1r204,common1r205,common1r206,common1r207,common1r208,common1r209,common1r210,common1r211,common1r212,common1r213,common1r214,common1r215,common1r216,common1r217,common1r218,common1r219,common1r220,common1r221,common1r222,common1r223,common1r224,common1r225,common1r226,common1r227,common1r228,common1r229,common1r230,common1r231,common1r232]
theorem commons1Valid (i j : Fin 233) : (commons1[i].get j.val:ℚ) ≤ commonQ 32 i j := by
  fin_cases i
  · exact common1r0_le j
  · exact common1r1_le j
  · exact common1r2_le j
  · exact common1r3_le j
  · exact common1r4_le j
  · exact common1r5_le j
  · exact common1r6_le j
  · exact common1r7_le j
  · exact common1r8_le j
  · exact common1r9_le j
  · exact common1r10_le j
  · exact common1r11_le j
  · exact common1r12_le j
  · exact common1r13_le j
  · exact common1r14_le j
  · exact common1r15_le j
  · exact common1r16_le j
  · exact common1r17_le j
  · exact common1r18_le j
  · exact common1r19_le j
  · exact common1r20_le j
  · exact common1r21_le j
  · exact common1r22_le j
  · exact common1r23_le j
  · exact common1r24_le j
  · exact common1r25_le j
  · exact common1r26_le j
  · exact common1r27_le j
  · exact common1r28_le j
  · exact common1r29_le j
  · exact common1r30_le j
  · exact common1r31_le j
  · exact common1r32_le j
  · exact common1r33_le j
  · exact common1r34_le j
  · exact common1r35_le j
  · exact common1r36_le j
  · exact common1r37_le j
  · exact common1r38_le j
  · exact common1r39_le j
  · exact common1r40_le j
  · exact common1r41_le j
  · exact common1r42_le j
  · exact common1r43_le j
  · exact common1r44_le j
  · exact common1r45_le j
  · exact common1r46_le j
  · exact common1r47_le j
  · exact common1r48_le j
  · exact common1r49_le j
  · exact common1r50_le j
  · exact common1r51_le j
  · exact common1r52_le j
  · exact common1r53_le j
  · exact common1r54_le j
  · exact common1r55_le j
  · exact common1r56_le j
  · exact common1r57_le j
  · exact common1r58_le j
  · exact common1r59_le j
  · exact common1r60_le j
  · exact common1r61_le j
  · exact common1r62_le j
  · exact common1r63_le j
  · exact common1r64_le j
  · exact common1r65_le j
  · exact common1r66_le j
  · exact common1r67_le j
  · exact common1r68_le j
  · exact common1r69_le j
  · exact common1r70_le j
  · exact common1r71_le j
  · exact common1r72_le j
  · exact common1r73_le j
  · exact common1r74_le j
  · exact common1r75_le j
  · exact common1r76_le j
  · exact common1r77_le j
  · exact common1r78_le j
  · exact common1r79_le j
  · exact common1r80_le j
  · exact common1r81_le j
  · exact common1r82_le j
  · exact common1r83_le j
  · exact common1r84_le j
  · exact common1r85_le j
  · exact common1r86_le j
  · exact common1r87_le j
  · exact common1r88_le j
  · exact common1r89_le j
  · exact common1r90_le j
  · exact common1r91_le j
  · exact common1r92_le j
  · exact common1r93_le j
  · exact common1r94_le j
  · exact common1r95_le j
  · exact common1r96_le j
  · exact common1r97_le j
  · exact common1r98_le j
  · exact common1r99_le j
  · exact common1r100_le j
  · exact common1r101_le j
  · exact common1r102_le j
  · exact common1r103_le j
  · exact common1r104_le j
  · exact common1r105_le j
  · exact common1r106_le j
  · exact common1r107_le j
  · exact common1r108_le j
  · exact common1r109_le j
  · exact common1r110_le j
  · exact common1r111_le j
  · exact common1r112_le j
  · exact common1r113_le j
  · exact common1r114_le j
  · exact common1r115_le j
  · exact common1r116_le j
  · exact common1r117_le j
  · exact common1r118_le j
  · exact common1r119_le j
  · exact common1r120_le j
  · exact common1r121_le j
  · exact common1r122_le j
  · exact common1r123_le j
  · exact common1r124_le j
  · exact common1r125_le j
  · exact common1r126_le j
  · exact common1r127_le j
  · exact common1r128_le j
  · exact common1r129_le j
  · exact common1r130_le j
  · exact common1r131_le j
  · exact common1r132_le j
  · exact common1r133_le j
  · exact common1r134_le j
  · exact common1r135_le j
  · exact common1r136_le j
  · exact common1r137_le j
  · exact common1r138_le j
  · exact common1r139_le j
  · exact common1r140_le j
  · exact common1r141_le j
  · exact common1r142_le j
  · exact common1r143_le j
  · exact common1r144_le j
  · exact common1r145_le j
  · exact common1r146_le j
  · exact common1r147_le j
  · exact common1r148_le j
  · exact common1r149_le j
  · exact common1r150_le j
  · exact common1r151_le j
  · exact common1r152_le j
  · exact common1r153_le j
  · exact common1r154_le j
  · exact common1r155_le j
  · exact common1r156_le j
  · exact common1r157_le j
  · exact common1r158_le j
  · exact common1r159_le j
  · exact common1r160_le j
  · exact common1r161_le j
  · exact common1r162_le j
  · exact common1r163_le j
  · exact common1r164_le j
  · exact common1r165_le j
  · exact common1r166_le j
  · exact common1r167_le j
  · exact common1r168_le j
  · exact common1r169_le j
  · exact common1r170_le j
  · exact common1r171_le j
  · exact common1r172_le j
  · exact common1r173_le j
  · exact common1r174_le j
  · exact common1r175_le j
  · exact common1r176_le j
  · exact common1r177_le j
  · exact common1r178_le j
  · exact common1r179_le j
  · exact common1r180_le j
  · exact common1r181_le j
  · exact common1r182_le j
  · exact common1r183_le j
  · exact common1r184_le j
  · exact common1r185_le j
  · exact common1r186_le j
  · exact common1r187_le j
  · exact common1r188_le j
  · exact common1r189_le j
  · exact common1r190_le j
  · exact common1r191_le j
  · exact common1r192_le j
  · exact common1r193_le j
  · exact common1r194_le j
  · exact common1r195_le j
  · exact common1r196_le j
  · exact common1r197_le j
  · exact common1r198_le j
  · exact common1r199_le j
  · exact common1r200_le j
  · exact common1r201_le j
  · exact common1r202_le j
  · exact common1r203_le j
  · exact common1r204_le j
  · exact common1r205_le j
  · exact common1r206_le j
  · exact common1r207_le j
  · exact common1r208_le j
  · exact common1r209_le j
  · exact common1r210_le j
  · exact common1r211_le j
  · exact common1r212_le j
  · exact common1r213_le j
  · exact common1r214_le j
  · exact common1r215_le j
  · exact common1r216_le j
  · exact common1r217_le j
  · exact common1r218_le j
  · exact common1r219_le j
  · exact common1r220_le j
  · exact common1r221_le j
  · exact common1r222_le j
  · exact common1r223_le j
  · exact common1r224_le j
  · exact common1r225_le j
  · exact common1r226_le j
  · exact common1r227_le j
  · exact common1r228_le j
  · exact common1r229_le j
  · exact common1r230_le j
  · exact common1r231_le j
  · exact common1r232_le j

end Frankl.Clock0905.Data
