module

public import Clock0905.TailData.Common3Part00
public import Clock0905.TailData.Common3Part01
public import Clock0905.TailData.Common3Part02
public import Clock0905.TailData.Common3Part03
public import Clock0905.TailData.Common3Part04
public import Clock0905.TailData.Common3Part05
public import Clock0905.TailData.Common3Part06
public import Clock0905.TailData.Common3Part07
public import Clock0905.TailData.Common3Part08
public import Clock0905.TailData.Common3Part09
public import Clock0905.TailData.Common3Part10
public import Clock0905.TailData.Common3Part11
public import Clock0905.TailData.Common3Part12
public import Clock0905.TailData.Common3Part13
public import Clock0905.TailData.Common3Part14
public import Clock0905.TailData.Common3Part15
public import Clock0905.TailData.Common3Part16
public import Clock0905.TailData.Common3Part17
public import Clock0905.TailData.Common3Part18
public import Clock0905.TailData.Common3Part19
public import Clock0905.TailData.Common3Part20
public import Clock0905.TailData.Common3Part21
public import Clock0905.TailData.Common3Part22
public import Clock0905.TailData.Common3Part23
public import Clock0905.TailData.Common3Part24
public import Clock0905.TailData.Common3Part25
public import Clock0905.TailData.Common3Part26
public import Clock0905.TailData.Common3Part27
public import Clock0905.TailData.Common3Part28
public import Clock0905.TailData.Common3Part29
public import Clock0905.TailData.Common3Part30
public import Clock0905.TailData.Common3Part31
public import Clock0905.TailData.Common3Part32
public import Clock0905.TailData.Common3Part33
public import Clock0905.TailData.Common3Part34
public import Clock0905.TailData.Common3Part35
public import Clock0905.TailData.Common3Part36
public import Clock0905.TailData.Common3Part37
public import Clock0905.TailData.Common3Part38
public import Clock0905.TailData.Common3Part39
public import Clock0905.TailData.Common3Part40
public import Clock0905.TailData.Common3Part41
public import Clock0905.TailData.Common3Part42
public import Clock0905.TailData.Common3Part43
public import Clock0905.TailData.Common3Part44
public import Clock0905.TailData.Common3Part45
public import Clock0905.TailData.Common3Part46
public import Clock0905.TailData.Common3Part47
public import Clock0905.TailData.Common3Part48
public import Clock0905.TailData.Common3Part49
public import Clock0905.TailData.Common3Part50
public import Clock0905.TailData.Common3Part51
public import Clock0905.TailData.Common3Part52
public import Clock0905.TailData.Common3Part53
public import Clock0905.TailData.Common3Part54
public import Clock0905.TailData.Common3Part55
public import Clock0905.TailData.Common3Part56
public import Clock0905.TailData.Common3Part57
public import Clock0905.TailData.Common3Part58

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def commons3 : Vector IntTable 233 := #v[common3r0,common3r1,common3r2,common3r3,common3r4,common3r5,common3r6,common3r7,common3r8,common3r9,common3r10,common3r11,common3r12,common3r13,common3r14,common3r15,common3r16,common3r17,common3r18,common3r19,common3r20,common3r21,common3r22,common3r23,common3r24,common3r25,common3r26,common3r27,common3r28,common3r29,common3r30,common3r31,common3r32,common3r33,common3r34,common3r35,common3r36,common3r37,common3r38,common3r39,common3r40,common3r41,common3r42,common3r43,common3r44,common3r45,common3r46,common3r47,common3r48,common3r49,common3r50,common3r51,common3r52,common3r53,common3r54,common3r55,common3r56,common3r57,common3r58,common3r59,common3r60,common3r61,common3r62,common3r63,common3r64,common3r65,common3r66,common3r67,common3r68,common3r69,common3r70,common3r71,common3r72,common3r73,common3r74,common3r75,common3r76,common3r77,common3r78,common3r79,common3r80,common3r81,common3r82,common3r83,common3r84,common3r85,common3r86,common3r87,common3r88,common3r89,common3r90,common3r91,common3r92,common3r93,common3r94,common3r95,common3r96,common3r97,common3r98,common3r99,common3r100,common3r101,common3r102,common3r103,common3r104,common3r105,common3r106,common3r107,common3r108,common3r109,common3r110,common3r111,common3r112,common3r113,common3r114,common3r115,common3r116,common3r117,common3r118,common3r119,common3r120,common3r121,common3r122,common3r123,common3r124,common3r125,common3r126,common3r127,common3r128,common3r129,common3r130,common3r131,common3r132,common3r133,common3r134,common3r135,common3r136,common3r137,common3r138,common3r139,common3r140,common3r141,common3r142,common3r143,common3r144,common3r145,common3r146,common3r147,common3r148,common3r149,common3r150,common3r151,common3r152,common3r153,common3r154,common3r155,common3r156,common3r157,common3r158,common3r159,common3r160,common3r161,common3r162,common3r163,common3r164,common3r165,common3r166,common3r167,common3r168,common3r169,common3r170,common3r171,common3r172,common3r173,common3r174,common3r175,common3r176,common3r177,common3r178,common3r179,common3r180,common3r181,common3r182,common3r183,common3r184,common3r185,common3r186,common3r187,common3r188,common3r189,common3r190,common3r191,common3r192,common3r193,common3r194,common3r195,common3r196,common3r197,common3r198,common3r199,common3r200,common3r201,common3r202,common3r203,common3r204,common3r205,common3r206,common3r207,common3r208,common3r209,common3r210,common3r211,common3r212,common3r213,common3r214,common3r215,common3r216,common3r217,common3r218,common3r219,common3r220,common3r221,common3r222,common3r223,common3r224,common3r225,common3r226,common3r227,common3r228,common3r229,common3r230,common3r231,common3r232]
theorem commons3Valid (i j : Fin 233) : (commons3[i].get j.val:ℚ) ≤ commonQ 122 i j := by
  fin_cases i
  · exact common3r0_le j
  · exact common3r1_le j
  · exact common3r2_le j
  · exact common3r3_le j
  · exact common3r4_le j
  · exact common3r5_le j
  · exact common3r6_le j
  · exact common3r7_le j
  · exact common3r8_le j
  · exact common3r9_le j
  · exact common3r10_le j
  · exact common3r11_le j
  · exact common3r12_le j
  · exact common3r13_le j
  · exact common3r14_le j
  · exact common3r15_le j
  · exact common3r16_le j
  · exact common3r17_le j
  · exact common3r18_le j
  · exact common3r19_le j
  · exact common3r20_le j
  · exact common3r21_le j
  · exact common3r22_le j
  · exact common3r23_le j
  · exact common3r24_le j
  · exact common3r25_le j
  · exact common3r26_le j
  · exact common3r27_le j
  · exact common3r28_le j
  · exact common3r29_le j
  · exact common3r30_le j
  · exact common3r31_le j
  · exact common3r32_le j
  · exact common3r33_le j
  · exact common3r34_le j
  · exact common3r35_le j
  · exact common3r36_le j
  · exact common3r37_le j
  · exact common3r38_le j
  · exact common3r39_le j
  · exact common3r40_le j
  · exact common3r41_le j
  · exact common3r42_le j
  · exact common3r43_le j
  · exact common3r44_le j
  · exact common3r45_le j
  · exact common3r46_le j
  · exact common3r47_le j
  · exact common3r48_le j
  · exact common3r49_le j
  · exact common3r50_le j
  · exact common3r51_le j
  · exact common3r52_le j
  · exact common3r53_le j
  · exact common3r54_le j
  · exact common3r55_le j
  · exact common3r56_le j
  · exact common3r57_le j
  · exact common3r58_le j
  · exact common3r59_le j
  · exact common3r60_le j
  · exact common3r61_le j
  · exact common3r62_le j
  · exact common3r63_le j
  · exact common3r64_le j
  · exact common3r65_le j
  · exact common3r66_le j
  · exact common3r67_le j
  · exact common3r68_le j
  · exact common3r69_le j
  · exact common3r70_le j
  · exact common3r71_le j
  · exact common3r72_le j
  · exact common3r73_le j
  · exact common3r74_le j
  · exact common3r75_le j
  · exact common3r76_le j
  · exact common3r77_le j
  · exact common3r78_le j
  · exact common3r79_le j
  · exact common3r80_le j
  · exact common3r81_le j
  · exact common3r82_le j
  · exact common3r83_le j
  · exact common3r84_le j
  · exact common3r85_le j
  · exact common3r86_le j
  · exact common3r87_le j
  · exact common3r88_le j
  · exact common3r89_le j
  · exact common3r90_le j
  · exact common3r91_le j
  · exact common3r92_le j
  · exact common3r93_le j
  · exact common3r94_le j
  · exact common3r95_le j
  · exact common3r96_le j
  · exact common3r97_le j
  · exact common3r98_le j
  · exact common3r99_le j
  · exact common3r100_le j
  · exact common3r101_le j
  · exact common3r102_le j
  · exact common3r103_le j
  · exact common3r104_le j
  · exact common3r105_le j
  · exact common3r106_le j
  · exact common3r107_le j
  · exact common3r108_le j
  · exact common3r109_le j
  · exact common3r110_le j
  · exact common3r111_le j
  · exact common3r112_le j
  · exact common3r113_le j
  · exact common3r114_le j
  · exact common3r115_le j
  · exact common3r116_le j
  · exact common3r117_le j
  · exact common3r118_le j
  · exact common3r119_le j
  · exact common3r120_le j
  · exact common3r121_le j
  · exact common3r122_le j
  · exact common3r123_le j
  · exact common3r124_le j
  · exact common3r125_le j
  · exact common3r126_le j
  · exact common3r127_le j
  · exact common3r128_le j
  · exact common3r129_le j
  · exact common3r130_le j
  · exact common3r131_le j
  · exact common3r132_le j
  · exact common3r133_le j
  · exact common3r134_le j
  · exact common3r135_le j
  · exact common3r136_le j
  · exact common3r137_le j
  · exact common3r138_le j
  · exact common3r139_le j
  · exact common3r140_le j
  · exact common3r141_le j
  · exact common3r142_le j
  · exact common3r143_le j
  · exact common3r144_le j
  · exact common3r145_le j
  · exact common3r146_le j
  · exact common3r147_le j
  · exact common3r148_le j
  · exact common3r149_le j
  · exact common3r150_le j
  · exact common3r151_le j
  · exact common3r152_le j
  · exact common3r153_le j
  · exact common3r154_le j
  · exact common3r155_le j
  · exact common3r156_le j
  · exact common3r157_le j
  · exact common3r158_le j
  · exact common3r159_le j
  · exact common3r160_le j
  · exact common3r161_le j
  · exact common3r162_le j
  · exact common3r163_le j
  · exact common3r164_le j
  · exact common3r165_le j
  · exact common3r166_le j
  · exact common3r167_le j
  · exact common3r168_le j
  · exact common3r169_le j
  · exact common3r170_le j
  · exact common3r171_le j
  · exact common3r172_le j
  · exact common3r173_le j
  · exact common3r174_le j
  · exact common3r175_le j
  · exact common3r176_le j
  · exact common3r177_le j
  · exact common3r178_le j
  · exact common3r179_le j
  · exact common3r180_le j
  · exact common3r181_le j
  · exact common3r182_le j
  · exact common3r183_le j
  · exact common3r184_le j
  · exact common3r185_le j
  · exact common3r186_le j
  · exact common3r187_le j
  · exact common3r188_le j
  · exact common3r189_le j
  · exact common3r190_le j
  · exact common3r191_le j
  · exact common3r192_le j
  · exact common3r193_le j
  · exact common3r194_le j
  · exact common3r195_le j
  · exact common3r196_le j
  · exact common3r197_le j
  · exact common3r198_le j
  · exact common3r199_le j
  · exact common3r200_le j
  · exact common3r201_le j
  · exact common3r202_le j
  · exact common3r203_le j
  · exact common3r204_le j
  · exact common3r205_le j
  · exact common3r206_le j
  · exact common3r207_le j
  · exact common3r208_le j
  · exact common3r209_le j
  · exact common3r210_le j
  · exact common3r211_le j
  · exact common3r212_le j
  · exact common3r213_le j
  · exact common3r214_le j
  · exact common3r215_le j
  · exact common3r216_le j
  · exact common3r217_le j
  · exact common3r218_le j
  · exact common3r219_le j
  · exact common3r220_le j
  · exact common3r221_le j
  · exact common3r222_le j
  · exact common3r223_le j
  · exact common3r224_le j
  · exact common3r225_le j
  · exact common3r226_le j
  · exact common3r227_le j
  · exact common3r228_le j
  · exact common3r229_le j
  · exact common3r230_le j
  · exact common3r231_le j
  · exact common3r232_le j

end Frankl.Clock0905.Data
