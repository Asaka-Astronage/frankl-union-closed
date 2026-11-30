module

public import Book
public import CompactData.Offers248
public import CompactData.Offers249

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders67 : ℕ → Bids
  | 67 => [(176387823,offer3982)]
  | 68 => [(176387823,offer3983)]
  | 69 => [(176387823,offer3984)]
  | 70 => [(176387823,offer3985)]
  | 71 => [(176387823,offer3986)]
  | 72 => [(176387823,offer3987)]
  | 73 => [(176387823,offer3988)]
  | 74 => [(176387823,offer3989)]
  | 75 => [(176387823,offer3990)]
  | 76 => [(176387823,offer3991)]
  | 77 => [(176387823,offer3992)]
  | 78 => [(176387823,offer3993)]
  | 79 => [(176387823,offer3994)]
  | 80 => [(176387823,offer3994)]
  | 81 => [(176387823,offer3994)]
  | 82 => [(176387823,offer3994)]
  | 83 => [(176387823,offer3994)]
  | 84 => [(176387823,offer3994)]
  | 85 => [(176387823,offer3994)]
  | 86 => [(176387823,offer3994)]
  | 87 => [(176387823,offer3994)]
  | 88 => [(176387823,offer3994)]
  | 89 => [(176387823,offer3994)]
  | 90 => [(176387823,offer3994)]
  | 91 => [(176387823,offer3994)]
  | 92 => [(176387823,offer3994)]
  | 93 => [(176387823,offer3994)]
  | 94 => [(176387823,offer3994)]
  | 95 => [(176387823,offer3994)]
  | _ => []
def cut67 : Cut := ⟨67,176387823,fun b => orders67 b.val⟩

end
end Frankl.Compact.Data
