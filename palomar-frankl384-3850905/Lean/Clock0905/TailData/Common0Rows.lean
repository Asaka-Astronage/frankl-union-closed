module

public import Clock0905.TailData.Common0Part00
public import Clock0905.TailData.Common0Part01
public import Clock0905.TailData.Common0Part02
public import Clock0905.TailData.Common0Part03
public import Clock0905.TailData.Common0Part04
public import Clock0905.TailData.Common0Part05
public import Clock0905.TailData.Common0Part06
public import Clock0905.TailData.Common0Part07
public import Clock0905.TailData.Common0Part08
public import Clock0905.TailData.Common0Part09
public import Clock0905.TailData.Common0Part10
public import Clock0905.TailData.Common0Part11
public import Clock0905.TailData.Common0Part12
public import Clock0905.TailData.Common0Part13
public import Clock0905.TailData.Common0Part14
public import Clock0905.TailData.Common0Part15
public import Clock0905.TailData.Common0Part16
public import Clock0905.TailData.Common0Part17
public import Clock0905.TailData.Common0Part18
public import Clock0905.TailData.Common0Part19
public import Clock0905.TailData.Common0Part20
public import Clock0905.TailData.Common0Part21
public import Clock0905.TailData.Common0Part22
public import Clock0905.TailData.Common0Part23
public import Clock0905.TailData.Common0Part24
public import Clock0905.TailData.Common0Part25
public import Clock0905.TailData.Common0Part26
public import Clock0905.TailData.Common0Part27
public import Clock0905.TailData.Common0Part28
public import Clock0905.TailData.Common0Part29
public import Clock0905.TailData.Common0Part30
public import Clock0905.TailData.Common0Part31
public import Clock0905.TailData.Common0Part32
public import Clock0905.TailData.Common0Part33
public import Clock0905.TailData.Common0Part34
public import Clock0905.TailData.Common0Part35
public import Clock0905.TailData.Common0Part36
public import Clock0905.TailData.Common0Part37
public import Clock0905.TailData.Common0Part38
public import Clock0905.TailData.Common0Part39
public import Clock0905.TailData.Common0Part40
public import Clock0905.TailData.Common0Part41
public import Clock0905.TailData.Common0Part42
public import Clock0905.TailData.Common0Part43
public import Clock0905.TailData.Common0Part44
public import Clock0905.TailData.Common0Part45
public import Clock0905.TailData.Common0Part46
public import Clock0905.TailData.Common0Part47
public import Clock0905.TailData.Common0Part48
public import Clock0905.TailData.Common0Part49
public import Clock0905.TailData.Common0Part50
public import Clock0905.TailData.Common0Part51
public import Clock0905.TailData.Common0Part52
public import Clock0905.TailData.Common0Part53
public import Clock0905.TailData.Common0Part54
public import Clock0905.TailData.Common0Part55
public import Clock0905.TailData.Common0Part56
public import Clock0905.TailData.Common0Part57
public import Clock0905.TailData.Common0Part58

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def commons0 : Vector IntTable 233 := #v[common0r0,common0r1,common0r2,common0r3,common0r4,common0r5,common0r6,common0r7,common0r8,common0r9,common0r10,common0r11,common0r12,common0r13,common0r14,common0r15,common0r16,common0r17,common0r18,common0r19,common0r20,common0r21,common0r22,common0r23,common0r24,common0r25,common0r26,common0r27,common0r28,common0r29,common0r30,common0r31,common0r32,common0r33,common0r34,common0r35,common0r36,common0r37,common0r38,common0r39,common0r40,common0r41,common0r42,common0r43,common0r44,common0r45,common0r46,common0r47,common0r48,common0r49,common0r50,common0r51,common0r52,common0r53,common0r54,common0r55,common0r56,common0r57,common0r58,common0r59,common0r60,common0r61,common0r62,common0r63,common0r64,common0r65,common0r66,common0r67,common0r68,common0r69,common0r70,common0r71,common0r72,common0r73,common0r74,common0r75,common0r76,common0r77,common0r78,common0r79,common0r80,common0r81,common0r82,common0r83,common0r84,common0r85,common0r86,common0r87,common0r88,common0r89,common0r90,common0r91,common0r92,common0r93,common0r94,common0r95,common0r96,common0r97,common0r98,common0r99,common0r100,common0r101,common0r102,common0r103,common0r104,common0r105,common0r106,common0r107,common0r108,common0r109,common0r110,common0r111,common0r112,common0r113,common0r114,common0r115,common0r116,common0r117,common0r118,common0r119,common0r120,common0r121,common0r122,common0r123,common0r124,common0r125,common0r126,common0r127,common0r128,common0r129,common0r130,common0r131,common0r132,common0r133,common0r134,common0r135,common0r136,common0r137,common0r138,common0r139,common0r140,common0r141,common0r142,common0r143,common0r144,common0r145,common0r146,common0r147,common0r148,common0r149,common0r150,common0r151,common0r152,common0r153,common0r154,common0r155,common0r156,common0r157,common0r158,common0r159,common0r160,common0r161,common0r162,common0r163,common0r164,common0r165,common0r166,common0r167,common0r168,common0r169,common0r170,common0r171,common0r172,common0r173,common0r174,common0r175,common0r176,common0r177,common0r178,common0r179,common0r180,common0r181,common0r182,common0r183,common0r184,common0r185,common0r186,common0r187,common0r188,common0r189,common0r190,common0r191,common0r192,common0r193,common0r194,common0r195,common0r196,common0r197,common0r198,common0r199,common0r200,common0r201,common0r202,common0r203,common0r204,common0r205,common0r206,common0r207,common0r208,common0r209,common0r210,common0r211,common0r212,common0r213,common0r214,common0r215,common0r216,common0r217,common0r218,common0r219,common0r220,common0r221,common0r222,common0r223,common0r224,common0r225,common0r226,common0r227,common0r228,common0r229,common0r230,common0r231,common0r232]
theorem commons0Valid (i j : Fin 233) : (commons0[i].get j.val:ℚ) ≤ commonQ 0 i j := by
  fin_cases i
  · exact common0r0_le j
  · exact common0r1_le j
  · exact common0r2_le j
  · exact common0r3_le j
  · exact common0r4_le j
  · exact common0r5_le j
  · exact common0r6_le j
  · exact common0r7_le j
  · exact common0r8_le j
  · exact common0r9_le j
  · exact common0r10_le j
  · exact common0r11_le j
  · exact common0r12_le j
  · exact common0r13_le j
  · exact common0r14_le j
  · exact common0r15_le j
  · exact common0r16_le j
  · exact common0r17_le j
  · exact common0r18_le j
  · exact common0r19_le j
  · exact common0r20_le j
  · exact common0r21_le j
  · exact common0r22_le j
  · exact common0r23_le j
  · exact common0r24_le j
  · exact common0r25_le j
  · exact common0r26_le j
  · exact common0r27_le j
  · exact common0r28_le j
  · exact common0r29_le j
  · exact common0r30_le j
  · exact common0r31_le j
  · exact common0r32_le j
  · exact common0r33_le j
  · exact common0r34_le j
  · exact common0r35_le j
  · exact common0r36_le j
  · exact common0r37_le j
  · exact common0r38_le j
  · exact common0r39_le j
  · exact common0r40_le j
  · exact common0r41_le j
  · exact common0r42_le j
  · exact common0r43_le j
  · exact common0r44_le j
  · exact common0r45_le j
  · exact common0r46_le j
  · exact common0r47_le j
  · exact common0r48_le j
  · exact common0r49_le j
  · exact common0r50_le j
  · exact common0r51_le j
  · exact common0r52_le j
  · exact common0r53_le j
  · exact common0r54_le j
  · exact common0r55_le j
  · exact common0r56_le j
  · exact common0r57_le j
  · exact common0r58_le j
  · exact common0r59_le j
  · exact common0r60_le j
  · exact common0r61_le j
  · exact common0r62_le j
  · exact common0r63_le j
  · exact common0r64_le j
  · exact common0r65_le j
  · exact common0r66_le j
  · exact common0r67_le j
  · exact common0r68_le j
  · exact common0r69_le j
  · exact common0r70_le j
  · exact common0r71_le j
  · exact common0r72_le j
  · exact common0r73_le j
  · exact common0r74_le j
  · exact common0r75_le j
  · exact common0r76_le j
  · exact common0r77_le j
  · exact common0r78_le j
  · exact common0r79_le j
  · exact common0r80_le j
  · exact common0r81_le j
  · exact common0r82_le j
  · exact common0r83_le j
  · exact common0r84_le j
  · exact common0r85_le j
  · exact common0r86_le j
  · exact common0r87_le j
  · exact common0r88_le j
  · exact common0r89_le j
  · exact common0r90_le j
  · exact common0r91_le j
  · exact common0r92_le j
  · exact common0r93_le j
  · exact common0r94_le j
  · exact common0r95_le j
  · exact common0r96_le j
  · exact common0r97_le j
  · exact common0r98_le j
  · exact common0r99_le j
  · exact common0r100_le j
  · exact common0r101_le j
  · exact common0r102_le j
  · exact common0r103_le j
  · exact common0r104_le j
  · exact common0r105_le j
  · exact common0r106_le j
  · exact common0r107_le j
  · exact common0r108_le j
  · exact common0r109_le j
  · exact common0r110_le j
  · exact common0r111_le j
  · exact common0r112_le j
  · exact common0r113_le j
  · exact common0r114_le j
  · exact common0r115_le j
  · exact common0r116_le j
  · exact common0r117_le j
  · exact common0r118_le j
  · exact common0r119_le j
  · exact common0r120_le j
  · exact common0r121_le j
  · exact common0r122_le j
  · exact common0r123_le j
  · exact common0r124_le j
  · exact common0r125_le j
  · exact common0r126_le j
  · exact common0r127_le j
  · exact common0r128_le j
  · exact common0r129_le j
  · exact common0r130_le j
  · exact common0r131_le j
  · exact common0r132_le j
  · exact common0r133_le j
  · exact common0r134_le j
  · exact common0r135_le j
  · exact common0r136_le j
  · exact common0r137_le j
  · exact common0r138_le j
  · exact common0r139_le j
  · exact common0r140_le j
  · exact common0r141_le j
  · exact common0r142_le j
  · exact common0r143_le j
  · exact common0r144_le j
  · exact common0r145_le j
  · exact common0r146_le j
  · exact common0r147_le j
  · exact common0r148_le j
  · exact common0r149_le j
  · exact common0r150_le j
  · exact common0r151_le j
  · exact common0r152_le j
  · exact common0r153_le j
  · exact common0r154_le j
  · exact common0r155_le j
  · exact common0r156_le j
  · exact common0r157_le j
  · exact common0r158_le j
  · exact common0r159_le j
  · exact common0r160_le j
  · exact common0r161_le j
  · exact common0r162_le j
  · exact common0r163_le j
  · exact common0r164_le j
  · exact common0r165_le j
  · exact common0r166_le j
  · exact common0r167_le j
  · exact common0r168_le j
  · exact common0r169_le j
  · exact common0r170_le j
  · exact common0r171_le j
  · exact common0r172_le j
  · exact common0r173_le j
  · exact common0r174_le j
  · exact common0r175_le j
  · exact common0r176_le j
  · exact common0r177_le j
  · exact common0r178_le j
  · exact common0r179_le j
  · exact common0r180_le j
  · exact common0r181_le j
  · exact common0r182_le j
  · exact common0r183_le j
  · exact common0r184_le j
  · exact common0r185_le j
  · exact common0r186_le j
  · exact common0r187_le j
  · exact common0r188_le j
  · exact common0r189_le j
  · exact common0r190_le j
  · exact common0r191_le j
  · exact common0r192_le j
  · exact common0r193_le j
  · exact common0r194_le j
  · exact common0r195_le j
  · exact common0r196_le j
  · exact common0r197_le j
  · exact common0r198_le j
  · exact common0r199_le j
  · exact common0r200_le j
  · exact common0r201_le j
  · exact common0r202_le j
  · exact common0r203_le j
  · exact common0r204_le j
  · exact common0r205_le j
  · exact common0r206_le j
  · exact common0r207_le j
  · exact common0r208_le j
  · exact common0r209_le j
  · exact common0r210_le j
  · exact common0r211_le j
  · exact common0r212_le j
  · exact common0r213_le j
  · exact common0r214_le j
  · exact common0r215_le j
  · exact common0r216_le j
  · exact common0r217_le j
  · exact common0r218_le j
  · exact common0r219_le j
  · exact common0r220_le j
  · exact common0r221_le j
  · exact common0r222_le j
  · exact common0r223_le j
  · exact common0r224_le j
  · exact common0r225_le j
  · exact common0r226_le j
  · exact common0r227_le j
  · exact common0r228_le j
  · exact common0r229_le j
  · exact common0r230_le j
  · exact common0r231_le j
  · exact common0r232_le j

end Frankl.Clock0905.Data
