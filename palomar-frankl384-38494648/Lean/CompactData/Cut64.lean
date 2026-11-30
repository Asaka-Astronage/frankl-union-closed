module

public import Book
public import CompactData.Offers246
public import CompactData.Offers247

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders64 : ℕ → Bids
  | 64 => [(201023616,offer3940)]
  | 65 => [(201023616,offer3941)]
  | 66 => [(201023616,offer3942)]
  | 67 => [(201023616,offer3943)]
  | 68 => [(201023616,offer3944)]
  | 69 => [(201023616,offer3945)]
  | 70 => [(201023616,offer3946)]
  | 71 => [(201023616,offer3947)]
  | 72 => [(201023616,offer3948)]
  | 73 => [(201023616,offer3949)]
  | 74 => [(201023616,offer3950)]
  | 75 => [(201023616,offer3951)]
  | 76 => [(201023616,offer3952)]
  | 77 => [(201023616,offer3953)]
  | 78 => [(201023616,offer3954)]
  | 79 => [(201023616,offer3954)]
  | 80 => [(201023616,offer3954)]
  | 81 => [(201023616,offer3954)]
  | 82 => [(201023616,offer3954)]
  | 83 => [(201023616,offer3954)]
  | 84 => [(201023616,offer3954)]
  | 85 => [(201023616,offer3954)]
  | 86 => [(201023616,offer3954)]
  | 87 => [(201023616,offer3954)]
  | 88 => [(201023616,offer3954)]
  | 89 => [(201023616,offer3954)]
  | 90 => [(201023616,offer3954)]
  | 91 => [(201023616,offer3954)]
  | 92 => [(201023616,offer3954)]
  | 93 => [(201023616,offer3954)]
  | 94 => [(201023616,offer3954)]
  | 95 => [(201023616,offer3954)]
  | _ => []
def cut64 : Cut := ⟨64,201023616,fun b => orders64 b.val⟩

end
end Frankl.Compact.Data
