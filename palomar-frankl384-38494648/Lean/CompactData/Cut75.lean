module

public import Book
public import CompactData.Offers253
public import CompactData.Offers254

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders75 : ℕ → Bids
  | 75 => [(70830429,offer4061)]
  | 76 => [(70830372,offer4062),(57,offer4063)]
  | 77 => [(70830324,offer4064),(105,offer4065)]
  | 78 => [(70830429,offer4066)]
  | 79 => [(70830429,offer4066)]
  | 80 => [(70830429,offer4066)]
  | 81 => [(70830429,offer4066)]
  | 82 => [(70830429,offer4066)]
  | 83 => [(70830429,offer4066)]
  | 84 => [(70830429,offer4066)]
  | 85 => [(70830429,offer4066)]
  | 86 => [(70830429,offer4066)]
  | 87 => [(70830429,offer4066)]
  | 88 => [(70830429,offer4066)]
  | 89 => [(70830429,offer4066)]
  | 90 => [(70830429,offer4066)]
  | 91 => [(70830429,offer4066)]
  | 92 => [(70830429,offer4066)]
  | 93 => [(70830429,offer4066)]
  | 94 => [(70830429,offer4066)]
  | 95 => [(70830429,offer4066)]
  | _ => []
def cut75 : Cut := ⟨75,70830429,fun b => orders75 b.val⟩

end
end Frankl.Compact.Data
