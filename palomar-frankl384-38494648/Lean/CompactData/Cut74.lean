module

public import Book
public import CompactData.Offers253

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders74 : ℕ → Bids
  | 74 => [(77646248,offer4054)]
  | 75 => [(77646248,offer4055)]
  | 76 => [(77646190,offer4056),(58,offer4057)]
  | 77 => [(77646135,offer4058),(114,offer4059)]
  | 78 => [(77646248,offer4060)]
  | 79 => [(77646248,offer4060)]
  | 80 => [(77646248,offer4060)]
  | 81 => [(77646248,offer4060)]
  | 82 => [(77646248,offer4060)]
  | 83 => [(77646248,offer4060)]
  | 84 => [(77646248,offer4060)]
  | 85 => [(77646248,offer4060)]
  | 86 => [(77646248,offer4060)]
  | 87 => [(77646248,offer4060)]
  | 88 => [(77646248,offer4060)]
  | 89 => [(77646248,offer4060)]
  | 90 => [(77646248,offer4060)]
  | 91 => [(77646248,offer4060)]
  | 92 => [(77646248,offer4060)]
  | 93 => [(77646248,offer4060)]
  | 94 => [(77646248,offer4060)]
  | 95 => [(77646248,offer4060)]
  | _ => []
def cut74 : Cut := ⟨74,77646248,fun b => orders74 b.val⟩

end
end Frankl.Compact.Data
