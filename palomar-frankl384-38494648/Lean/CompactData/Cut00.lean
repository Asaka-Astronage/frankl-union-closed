module

public import Book
public import CompactData.Candidates000
public import CompactData.Candidates001
public import CompactData.Candidates002
public import CompactData.Candidates003
public import CompactData.Candidates004

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders0 : ℕ → Bids
  | 0 => [(1214371096,(Offer.plain cand2)),(537,(Offer.plain cand6)),(230,(Offer.plain cand9))]
  | 1 => [(6805,(Offer.plain cand36)),(1212508758,(Offer.plain cand40)),(1856300,(Offer.plain cand43))]
  | 2 => [(1214371864,(Offer.plain cand52))]
  | 3 => [(1214371864,(Offer.plain cand64))]
  | 4 => [(1214371864,(Offer.plain cand76))]
  | 5 => [(1214371864,(Offer.plain cand88))]
  | 6 => [(1214371864,(Offer.plain cand100))]
  | 7 => [(1214371864,(Offer.plain cand112))]
  | 8 => [(1214371864,(Offer.plain cand124))]
  | 9 => [(1214371864,(Offer.plain cand136))]
  | 10 => [(1214371864,(Offer.plain cand148))]
  | 11 => [(1214371864,(Offer.plain cand160))]
  | 12 => [(1214371864,(Offer.plain cand172))]
  | 13 => [(1214371864,(Offer.plain cand184))]
  | 14 => [(1214366404,(Offer.plain cand196)),(3829,(Offer.plain cand197)),(1631,(Offer.plain cand199))]
  | 15 => [(1208850134,(Offer.plain cand208)),(10125,(Offer.plain cand209)),(5511604,(Offer.plain cand211))]
  | 16 => [(1214371864,(Offer.plain cand220))]
  | 17 => [(1214371864,(Offer.plain cand232))]
  | 18 => [(1214371864,(Offer.plain cand244))]
  | 19 => [(1214371864,(Offer.plain cand256))]
  | 20 => [(1214371864,(Offer.plain cand268))]
  | 21 => [(1214371864,(Offer.plain cand280))]
  | 22 => [(1214371864,(Offer.plain cand292))]
  | 23 => [(1214371864,(Offer.plain cand304))]
  | 24 => [(1214367163,(Offer.plain cand316)),(4701,(Offer.plain cand317))]
  | 25 => [(1214365939,(Offer.plain cand328)),(5924,(Offer.plain cand329))]
  | 26 => [(1214361724,(Offer.plain cand340)),(10140,(Offer.plain cand341))]
  | 27 => [(1209599335,(Offer.plain cand352)),(4772528,(Offer.plain cand353))]
  | 28 => [(1111723678,(Offer.plain cand364)),(102648186,(Offer.plain cand365))]
  | 29 => [(1148576418,(Offer.plain cand376)),(65795445,(Offer.plain cand377))]
  | 30 => [(1130893839,(Offer.plain cand388)),(83478025,(Offer.plain cand389))]
  | 31 => [(1189402605,(Offer.plain cand400)),(24969258,(Offer.plain cand401))]
  | 32 => [(1090918815,(Offer.plain cand412)),(123453049,(Offer.plain cand413))]
  | 33 => [(1061671857,(Offer.plain cand424)),(152700006,(Offer.plain cand425))]
  | 34 => [(1033098643,(Offer.plain cand436)),(181273220,(Offer.plain cand439))]
  | 35 => [(1214361609,(Offer.plain cand448)),(10255,(Offer.plain cand451))]
  | 36 => [(1214371864,(Offer.plain cand460))]
  | 37 => [(1214371864,(Offer.plain cand472))]
  | 38 => [(1214371864,(Offer.plain cand484))]
  | 39 => [(1214371864,(Offer.plain cand496))]
  | 40 => [(1214371864,(Offer.plain cand508))]
  | 41 => [(1214371864,(Offer.plain cand520))]
  | 42 => [(1214371864,(Offer.plain cand536))]
  | 43 => [(1214371864,(Offer.plain cand548))]
  | 44 => [(1214371864,(Offer.plain cand560))]
  | 45 => [(1214371864,(Offer.plain cand572))]
  | 46 => [(1214371864,(Offer.plain cand584))]
  | 47 => [(1214371864,(Offer.plain cand596))]
  | 48 => [(1214371864,(Offer.plain cand608))]
  | 49 => [(1214371864,(Offer.plain cand620))]
  | 50 => [(1214371864,(Offer.plain cand632))]
  | 51 => [(1214371864,(Offer.plain cand644))]
  | 52 => [(1214371864,(Offer.plain cand656))]
  | 53 => [(1214371864,(Offer.plain cand668))]
  | 54 => [(1214371864,(Offer.plain cand680))]
  | 55 => [(1214371864,(Offer.plain cand692))]
  | 56 => [(1214371864,(Offer.plain cand704))]
  | 57 => [(1214371864,(Offer.plain cand716))]
  | 58 => [(1214371864,(Offer.plain cand728))]
  | 59 => [(1214371864,(Offer.plain cand740))]
  | 60 => [(1214371864,(Offer.plain cand752))]
  | 61 => [(1214371864,(Offer.plain cand764))]
  | 62 => [(1214371864,(Offer.plain cand776))]
  | 63 => [(1214371864,(Offer.plain cand788))]
  | 64 => [(1214371864,(Offer.plain cand800))]
  | 65 => [(1214371864,(Offer.plain cand812))]
  | 66 => [(1214371864,(Offer.plain cand824))]
  | 67 => [(1214371864,(Offer.plain cand836))]
  | 68 => [(1214371864,(Offer.plain cand848))]
  | 69 => [(1214371864,(Offer.plain cand860))]
  | 70 => [(1214371864,(Offer.plain cand866))]
  | 71 => [(1214371864,(Offer.plain cand878))]
  | 72 => [(1214371861,(Offer.plain cand887)),(3,(Offer.plain cand897))]
  | 73 => [(1214367504,(Offer.plain cand899)),(4359,(Offer.plain cand909))]
  | 74 => [(5975,(Offer.plain cand918)),(1214365889,(Offer.plain cand921))]
  | 75 => [(14798,(Offer.plain cand930)),(1214357066,(Offer.plain cand933))]
  | 76 => [(1214371864,(Offer.plain cand945))]
  | 77 => [(1214371864,(Offer.plain cand957))]
  | 78 => [(1214371864,(Offer.plain cand959))]
  | 79 => [(1214371864,(Offer.plain cand959))]
  | 80 => [(1214371864,(Offer.plain cand959))]
  | 81 => [(1214371864,(Offer.plain cand959))]
  | 82 => [(1214371864,(Offer.plain cand959))]
  | 83 => [(1214371864,(Offer.plain cand959))]
  | 84 => [(1214371864,(Offer.plain cand959))]
  | 85 => [(1214371864,(Offer.plain cand959))]
  | 86 => [(1214371864,(Offer.plain cand959))]
  | 87 => [(1214371864,(Offer.plain cand959))]
  | 88 => [(1214371864,(Offer.plain cand959))]
  | 89 => [(1214371864,(Offer.plain cand959))]
  | 90 => [(1214371864,(Offer.plain cand959))]
  | 91 => [(1214371864,(Offer.plain cand959))]
  | 92 => [(1214371864,(Offer.plain cand959))]
  | 93 => [(1214371864,(Offer.plain cand959))]
  | 94 => [(1214371864,(Offer.plain cand959))]
  | 95 => [(1214371864,(Offer.plain cand959))]
  | _ => []
def cut0 : Cut := ⟨0,1214371864,fun b => orders0 b.val⟩

end
end Frankl.Compact.Data
