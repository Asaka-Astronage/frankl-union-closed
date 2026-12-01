module

public import Clock0905.TailData.Cash00
public import Clock0905.TailData.Cash01
public import Clock0905.TailData.Cash02
public import Clock0905.TailData.Cash03
public import Clock0905.TailData.Cash04
public import Clock0905.TailData.Cash05
public import Clock0905.TailData.Cash06
public import Clock0905.TailData.Cash07
public import Clock0905.TailData.Cash08
public import Clock0905.TailData.Cash09
public import Clock0905.TailData.Cash10
public import Clock0905.TailData.Cash11
public import Clock0905.TailData.Cash12
public import Clock0905.TailData.Cash13
public import Clock0905.TailData.Cash14
public import Clock0905.TailData.Cash15
public import Clock0905.TailData.Cash16
public import Clock0905.TailData.Cash17
public import Clock0905.TailData.Cash18
public import Clock0905.TailData.Cash19
public import Clock0905.TailData.Cash20
public import Clock0905.TailData.Cash21
public import Clock0905.TailData.Cash22
public import Clock0905.TailData.Cash23
public import Clock0905.TailData.Cash24
public import Clock0905.TailData.Cash25
public import Clock0905.TailData.Cash26
public import Clock0905.TailData.Cash27
public import Clock0905.TailData.Cash28
public import Clock0905.TailData.Cash29
public import Clock0905.TailData.Cash30
public import Clock0905.TailData.Cash31
public import Clock0905.TailData.Cash32
public import Clock0905.TailData.Cash33
public import Clock0905.TailData.Cash34
public import Clock0905.TailData.Cash35
public import Clock0905.TailData.Cash36
public import Clock0905.TailData.Cash37
public import Clock0905.TailData.Cash38
public import Clock0905.TailData.Cash39
public import Clock0905.TailData.Cash40
public import Clock0905.TailData.Cash41
public import Clock0905.TailData.Cash42
public import Clock0905.TailData.Cash43
public import Clock0905.TailData.Cash44
public import Clock0905.TailData.Cash45
public import Clock0905.TailData.Cash46
public import Clock0905.TailData.Cash47
public import Clock0905.TailData.Cash48
public import Clock0905.TailData.Cash49
public import Clock0905.TailData.Cash50
public import Clock0905.TailData.Cash51
public import Clock0905.TailData.Cash52
public import Clock0905.TailData.Cash53
public import Clock0905.TailData.Cash54
public import Clock0905.TailData.Cash55
public import Clock0905.TailData.Cash56
public import Clock0905.TailData.Cash57
public import Clock0905.TailData.Cash58
public import Clock0905.TailData.Cash59
public import Clock0905.TailData.Cash60
public import Clock0905.TailData.Cash61
public import Clock0905.TailData.Cash62
public import Clock0905.TailData.Cash63
public import Clock0905.TailData.Cash64
public import Clock0905.TailData.Cash65
public import Clock0905.TailData.Cash66
public import Clock0905.TailData.Cash67
public import Clock0905.TailData.Cash68
public import Clock0905.TailData.Cash69
public import Clock0905.TailData.Cash70
public import Clock0905.TailData.Cash71
public import Clock0905.TailData.Cash72
public import Clock0905.TailData.Cash73
public import Clock0905.TailData.Cash74
public import Clock0905.TailData.Cash75
public import Clock0905.TailData.Cash76
public import Clock0905.TailData.Cash77
public import Clock0905.TailData.Cash78

@[expose] public section

namespace Clock0905Private.TailData.Cash
end Clock0905Private.TailData.Cash
open Clock0905Private.TailData.Cash

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def _root_.Clock0905Private.TailData.Cash.boundaryBids : Vector (Vector (List (Fin 8886)) 122) 2 := #v[bids0,bids1]
def _root_.Clock0905Private.TailData.Cash.insideBids : Vector (Vector (List (Fin 8886)) 122) 77 := #v[bids2,bids3,bids4,bids5,bids6,bids7,bids8,bids9,bids10,bids11,bids12,bids13,bids14,bids15,bids16,bids17,bids18,bids19,bids20,bids21,bids22,bids23,bids24,bids25,bids26,bids27,bids28,bids29,bids30,bids31,bids32,bids33,bids34,bids35,bids36,bids37,bids38,bids39,bids40,bids41,bids42,bids43,bids44,bids45,bids46,bids47,bids48,bids49,bids50,bids51,bids52,bids53,bids54,bids55,bids56,bids57,bids58,bids59,bids60,bids61,bids62,bids63,bids64,bids65,bids66,bids67,bids68,bids69,bids70,bids71,bids72,bids73,bids74,bids75,bids76,bids77,bids78]
def bidIndex : Cut → Fin 122 → List (Fin 8886)
  | .boundary i,b => boundaryBids[i][b]
  | .inside i,b => insideBids[i][b]
theorem bidIndex_valid (c : Cut) (b : Fin 122) : cashOK clockTail c b (bidIndex c b) = true := by
  cases c with
  | boundary i =>
    fin_cases i
    · exact bids0_ok b
    · exact bids1_ok b
  | inside i =>
    fin_cases i
    · exact bids2_ok b
    · exact bids3_ok b
    · exact bids4_ok b
    · exact bids5_ok b
    · exact bids6_ok b
    · exact bids7_ok b
    · exact bids8_ok b
    · exact bids9_ok b
    · exact bids10_ok b
    · exact bids11_ok b
    · exact bids12_ok b
    · exact bids13_ok b
    · exact bids14_ok b
    · exact bids15_ok b
    · exact bids16_ok b
    · exact bids17_ok b
    · exact bids18_ok b
    · exact bids19_ok b
    · exact bids20_ok b
    · exact bids21_ok b
    · exact bids22_ok b
    · exact bids23_ok b
    · exact bids24_ok b
    · exact bids25_ok b
    · exact bids26_ok b
    · exact bids27_ok b
    · exact bids28_ok b
    · exact bids29_ok b
    · exact bids30_ok b
    · exact bids31_ok b
    · exact bids32_ok b
    · exact bids33_ok b
    · exact bids34_ok b
    · exact bids35_ok b
    · exact bids36_ok b
    · exact bids37_ok b
    · exact bids38_ok b
    · exact bids39_ok b
    · exact bids40_ok b
    · exact bids41_ok b
    · exact bids42_ok b
    · exact bids43_ok b
    · exact bids44_ok b
    · exact bids45_ok b
    · exact bids46_ok b
    · exact bids47_ok b
    · exact bids48_ok b
    · exact bids49_ok b
    · exact bids50_ok b
    · exact bids51_ok b
    · exact bids52_ok b
    · exact bids53_ok b
    · exact bids54_ok b
    · exact bids55_ok b
    · exact bids56_ok b
    · exact bids57_ok b
    · exact bids58_ok b
    · exact bids59_ok b
    · exact bids60_ok b
    · exact bids61_ok b
    · exact bids62_ok b
    · exact bids63_ok b
    · exact bids64_ok b
    · exact bids65_ok b
    · exact bids66_ok b
    · exact bids67_ok b
    · exact bids68_ok b
    · exact bids69_ok b
    · exact bids70_ok b
    · exact bids71_ok b
    · exact bids72_ok b
    · exact bids73_ok b
    · exact bids74_ok b
    · exact bids75_ok b
    · exact bids76_ok b
    · exact bids77_ok b
    · exact bids78_ok b
theorem certificate_cash {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)
    (closed : Closed F) (failure : ∀ i, ¬Frequent (770181/2000000) F i) (c : Cut) :
    cashLeft clockTail F G c (bidIndex c) ≤ 0 := closed_cash clockTail F G closed failure c _ (bidIndex_valid c)

end Frankl.Clock0905.Data
