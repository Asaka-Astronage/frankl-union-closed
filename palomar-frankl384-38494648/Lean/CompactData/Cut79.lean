module

public import Book
public import CompactData.Offers255

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders79 : ℕ → Bids
  | 79 => [(1,offer4080),(1,offer4081),(1,offer4082)]
  | 80 => [(1,offer4080),(1,offer4081),(1,offer4082)]
  | 81 => [(1,offer4080),(1,offer4083),(1,offer4081)]
  | 82 => [(1,offer4080),(1,offer4083),(1,offer4081)]
  | 83 => [(1,offer4080),(1,offer4083),(1,offer4081)]
  | 84 => [(1,offer4080),(1,offer4083),(1,offer4081)]
  | 85 => [(1,offer4080),(1,offer4083),(1,offer4081)]
  | 86 => [(1,offer4080),(1,offer4083),(1,offer4081),(1,offer4082)]
  | 87 => [(1,offer4080),(1,offer4083),(1,offer4081)]
  | 88 => [(1,offer4080),(1,offer4083),(1,offer4081)]
  | 89 => [(1,offer4080),(1,offer4083),(1,offer4081)]
  | 90 => [(1,offer4080),(1,offer4083),(1,offer4081)]
  | 91 => [(1,offer4080),(1,offer4083),(1,offer4081)]
  | 92 => [(1,offer4080),(1,offer4083),(1,offer4081)]
  | 93 => [(1,offer4080),(1,offer4083),(1,offer4081)]
  | 94 => [(1,offer4080),(1,offer4083),(1,offer4081)]
  | 95 => [(1,offer4080),(1,offer4083),(1,offer4081)]
  | _ => []
def cut79 : Cut := ⟨79,0,fun b => orders79 b.val⟩

end
end Frankl.Compact.Data
