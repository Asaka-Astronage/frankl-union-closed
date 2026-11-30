module

public import Book
public import CompactData.Offers241
public import CompactData.Offers242

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders60 : ℕ → Bids
  | 60 => [(184701116,offer3866)]
  | 61 => [(184701116,offer3867)]
  | 62 => [(184701116,offer3868)]
  | 63 => [(184701116,offer3869)]
  | 64 => [(184701116,offer3870)]
  | 65 => [(184701116,offer3871)]
  | 66 => [(184701116,offer3872)]
  | 67 => [(184701116,offer3873)]
  | 68 => [(184701116,offer3874)]
  | 69 => [(184701116,offer3875)]
  | 70 => [(184701116,offer3876)]
  | 71 => [(184701116,offer3877)]
  | 72 => [(184701113,offer3878),(2,offer3879)]
  | 73 => [(184700711,offer3880),(405,offer3881)]
  | 74 => [(184701116,offer3882)]
  | 75 => [(184701116,offer3883)]
  | 76 => [(184701116,offer3884)]
  | 77 => [(184701116,offer3885)]
  | 78 => [(184701116,offer3886)]
  | 79 => [(184701116,offer3886)]
  | 80 => [(184701116,offer3886)]
  | 81 => [(184701116,offer3886)]
  | 82 => [(184701116,offer3886)]
  | 83 => [(184701116,offer3886)]
  | 84 => [(184701116,offer3886)]
  | 85 => [(184701116,offer3886)]
  | 86 => [(184701116,offer3886)]
  | 87 => [(184701116,offer3886)]
  | 88 => [(184701116,offer3886)]
  | 89 => [(184701116,offer3886)]
  | 90 => [(184701116,offer3886)]
  | 91 => [(184701116,offer3886)]
  | 92 => [(184701116,offer3886)]
  | 93 => [(184701116,offer3886)]
  | 94 => [(184701116,offer3886)]
  | 95 => [(184701116,offer3886)]
  | _ => []
def cut60 : Cut := ⟨60,184701116,fun b => orders60 b.val⟩

end
end Frankl.Compact.Data
