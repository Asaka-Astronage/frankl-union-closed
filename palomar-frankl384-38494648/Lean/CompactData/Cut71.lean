module

public import Book
public import CompactData.Offers251
public import CompactData.Offers252

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders71 : ℕ → Bids
  | 71 => [(167868147,offer4030)]
  | 72 => [(167868147,offer4031)]
  | 73 => [(167868147,offer4032)]
  | 74 => [(167868147,offer4033)]
  | 75 => [(167868147,offer4034)]
  | 76 => [(167868147,offer4035)]
  | 77 => [(167868147,offer4036)]
  | 78 => [(167868139,offer4037),(8,offer4038)]
  | 79 => [(167868139,offer4037),(8,offer4038)]
  | 80 => [(167868139,offer4037),(8,offer4038)]
  | 81 => [(167868139,offer4037),(8,offer4038)]
  | 82 => [(167868139,offer4037),(8,offer4038)]
  | 83 => [(167868139,offer4037),(8,offer4038)]
  | 84 => [(167868139,offer4037),(8,offer4038)]
  | 85 => [(167868139,offer4037),(8,offer4038)]
  | 86 => [(167868139,offer4037),(8,offer4038)]
  | 87 => [(167868139,offer4037),(8,offer4038)]
  | 88 => [(167868139,offer4037),(8,offer4038)]
  | 89 => [(167868139,offer4037),(8,offer4038)]
  | 90 => [(167868139,offer4037),(8,offer4038)]
  | 91 => [(167868139,offer4037),(8,offer4038)]
  | 92 => [(167868139,offer4037),(8,offer4038)]
  | 93 => [(167868139,offer4037),(8,offer4038)]
  | 94 => [(167868139,offer4037),(8,offer4038)]
  | 95 => [(167868139,offer4037),(8,offer4038)]
  | _ => []
def cut71 : Cut := ⟨71,167868147,fun b => orders71 b.val⟩

end
end Frankl.Compact.Data
