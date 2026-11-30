module

public import Book
public import CompactData.Offers249
public import CompactData.Offers250

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders68 : ℕ → Bids
  | 68 => [(183003955,offer3995)]
  | 69 => [(183003955,offer3996)]
  | 70 => [(183003955,offer3997)]
  | 71 => [(183003955,offer3998)]
  | 72 => [(183003955,offer3999)]
  | 73 => [(183003955,offer4000)]
  | 74 => [(183003955,offer4001)]
  | 75 => [(183003955,offer4002)]
  | 76 => [(183003955,offer4003)]
  | 77 => [(183003955,offer4004)]
  | 78 => [(183002801,offer4005),(1154,offer4006)]
  | 79 => [(183002803,offer4007),(1152,offer4006)]
  | 80 => [(183002779,offer4007),(1176,offer4006)]
  | 81 => [(183002768,offer4007),(1187,offer4006)]
  | 82 => [(183002803,offer4007),(1153,offer4006)]
  | 83 => [(183002803,offer4007),(1152,offer4006)]
  | 84 => [(183002808,offer4007),(1148,offer4006)]
  | 85 => [(183002801,offer4007),(1154,offer4006)]
  | 86 => [(183002801,offer4007),(1154,offer4006)]
  | 87 => [(183002801,offer4007),(1154,offer4006)]
  | 88 => [(183002758,offer4007),(1197,offer4006)]
  | 89 => [(183002787,offer4007),(1169,offer4006)]
  | 90 => [(183002802,offer4007),(1154,offer4006)]
  | 91 => [(183002804,offer4007),(1152,offer4006)]
  | 92 => [(183002802,offer4007),(1153,offer4006)]
  | 93 => [(183002790,offer4007),(1165,offer4006)]
  | 94 => [(183002802,offer4007),(1153,offer4006)]
  | 95 => [(183002802,offer4007),(1154,offer4006)]
  | _ => []
def cut68 : Cut := ⟨68,183003955,fun b => orders68 b.val⟩

end
end Frankl.Compact.Data
