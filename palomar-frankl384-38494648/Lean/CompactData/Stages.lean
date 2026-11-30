module

public import CompactData.Stage00
public import CompactData.Stage01
public import CompactData.Stage02
public import CompactData.Stage03
public import CompactData.Stage04
public import CompactData.Stage05
public import CompactData.Stage06
public import CompactData.Stage07
public import CompactData.Stage08
public import CompactData.Stage09
public import CompactData.Stage10
public import CompactData.Stage11
public import CompactData.Stage12
public import CompactData.Stage13
public import CompactData.Stage14
public import CompactData.Stage15
public import CompactData.Stage16
public import CompactData.Stage17
public import CompactData.Stage18
public import CompactData.Stage19
public import CompactData.Stage20
public import CompactData.Stage21
public import CompactData.Stage22
public import CompactData.Stage23
public import CompactData.Stage24
public import CompactData.Stage25
public import CompactData.Stage26
public import CompactData.Stage27
public import CompactData.Stage28
public import CompactData.Stage29
public import CompactData.Stage30
public import CompactData.Stage31
public import CompactData.Stage32
public import CompactData.Stage33
public import CompactData.Stage34
public import CompactData.Stage35
public import CompactData.Stage36
public import CompactData.Stage37
public import CompactData.Stage38
public import CompactData.Stage39
public import CompactData.Stage40
public import CompactData.Stage41
public import CompactData.Stage42
public import CompactData.Stage43
public import CompactData.Stage44
public import CompactData.Stage45
public import CompactData.Stage46
public import CompactData.Stage47
public import CompactData.Stage48
public import CompactData.Stage49
public import CompactData.Stage50
public import CompactData.Stage51
public import CompactData.Stage52
public import CompactData.Stage53
public import CompactData.Stage54
public import CompactData.Stage55
public import CompactData.Stage56
public import CompactData.Stage57
public import CompactData.Stage58
public import CompactData.Stage59
public import CompactData.Stage60
public import CompactData.Stage61
public import CompactData.Stage62
public import CompactData.Stage63
public import CompactData.Stage64
public import CompactData.Stage65
public import CompactData.Stage66
public import CompactData.Stage67
public import CompactData.Stage68
public import CompactData.Stage69
public import CompactData.Stage70
public import CompactData.Stage71
public import CompactData.Stage72
public import CompactData.Stage73
public import CompactData.Stage74
public import CompactData.Stage75
public import CompactData.Stage76
public import CompactData.Stage77
public import CompactData.Stage78
public import CompactData.Stage79
public import CompactData.Stage80
public import CompactData.Stage81
public import CompactData.Stage82
public import CompactData.Stage83
public import CompactData.Stage84
public import CompactData.Stage85
public import CompactData.Stage86
public import CompactData.Stage87
public import CompactData.Stage88
public import CompactData.Stage89
public import CompactData.Stage90
public import CompactData.Stage91
public import CompactData.Stage92
public import CompactData.Stage93
public import CompactData.Stage94
public import CompactData.Stage95
public import CompactData.Stage96

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def stageData (b : Frankl.Reduction.Stage) : StageData := (if b.val<48 then (if b.val<24 then (if b.val<12 then (if b.val<6 then (if b.val<3 then (if b.val<1 then stage0 else (if b.val<2 then stage1 else stage2)) else (if b.val<4 then stage3 else (if b.val<5 then stage4 else stage5))) else (if b.val<9 then (if b.val<7 then stage6 else (if b.val<8 then stage7 else stage8)) else (if b.val<10 then stage9 else (if b.val<11 then stage10 else stage11)))) else (if b.val<18 then (if b.val<15 then (if b.val<13 then stage12 else (if b.val<14 then stage13 else stage14)) else (if b.val<16 then stage15 else (if b.val<17 then stage16 else stage17))) else (if b.val<21 then (if b.val<19 then stage18 else (if b.val<20 then stage19 else stage20)) else (if b.val<22 then stage21 else (if b.val<23 then stage22 else stage23))))) else (if b.val<36 then (if b.val<30 then (if b.val<27 then (if b.val<25 then stage24 else (if b.val<26 then stage25 else stage26)) else (if b.val<28 then stage27 else (if b.val<29 then stage28 else stage29))) else (if b.val<33 then (if b.val<31 then stage30 else (if b.val<32 then stage31 else stage32)) else (if b.val<34 then stage33 else (if b.val<35 then stage34 else stage35)))) else (if b.val<42 then (if b.val<39 then (if b.val<37 then stage36 else (if b.val<38 then stage37 else stage38)) else (if b.val<40 then stage39 else (if b.val<41 then stage40 else stage41))) else (if b.val<45 then (if b.val<43 then stage42 else (if b.val<44 then stage43 else stage44)) else (if b.val<46 then stage45 else (if b.val<47 then stage46 else stage47)))))) else (if b.val<72 then (if b.val<60 then (if b.val<54 then (if b.val<51 then (if b.val<49 then stage48 else (if b.val<50 then stage49 else stage50)) else (if b.val<52 then stage51 else (if b.val<53 then stage52 else stage53))) else (if b.val<57 then (if b.val<55 then stage54 else (if b.val<56 then stage55 else stage56)) else (if b.val<58 then stage57 else (if b.val<59 then stage58 else stage59)))) else (if b.val<66 then (if b.val<63 then (if b.val<61 then stage60 else (if b.val<62 then stage61 else stage62)) else (if b.val<64 then stage63 else (if b.val<65 then stage64 else stage65))) else (if b.val<69 then (if b.val<67 then stage66 else (if b.val<68 then stage67 else stage68)) else (if b.val<70 then stage69 else (if b.val<71 then stage70 else stage71))))) else (if b.val<84 then (if b.val<78 then (if b.val<75 then (if b.val<73 then stage72 else (if b.val<74 then stage73 else stage74)) else (if b.val<76 then stage75 else (if b.val<77 then stage76 else stage77))) else (if b.val<81 then (if b.val<79 then stage78 else (if b.val<80 then stage79 else stage80)) else (if b.val<82 then stage81 else (if b.val<83 then stage82 else stage83)))) else (if b.val<90 then (if b.val<87 then (if b.val<85 then stage84 else (if b.val<86 then stage85 else stage86)) else (if b.val<88 then stage87 else (if b.val<89 then stage88 else stage89))) else (if b.val<93 then (if b.val<91 then stage90 else (if b.val<92 then stage91 else stage92)) else (if b.val<95 then (if b.val<94 then stage93 else stage94) else (if b.val<96 then stage95 else stage96)))))))
theorem stageId : ∀ b, (stageData b).stage=b := by decide +kernel

end
end Frankl.Compact.Data
