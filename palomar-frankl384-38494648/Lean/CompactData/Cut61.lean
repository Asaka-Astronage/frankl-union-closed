module

public import Book
public import CompactData.Offers242
public import CompactData.Offers243
public import CompactData.Offers244

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders61 : ℕ → Bids
  | 61 => [(191508062,offer3887)]
  | 62 => [(191508062,offer3888)]
  | 63 => [(191508062,offer3889)]
  | 64 => [(191508062,offer3890)]
  | 65 => [(191508062,offer3891)]
  | 66 => [(191508062,offer3892)]
  | 67 => [(191508062,offer3893)]
  | 68 => [(191508062,offer3894)]
  | 69 => [(191508062,offer3895)]
  | 70 => [(191508062,offer3896)]
  | 71 => [(191508062,offer3897)]
  | 72 => [(191508060,offer3898),(2,offer3899)]
  | 73 => [(191507695,offer3900),(367,offer3901)]
  | 74 => [(191508062,offer3902)]
  | 75 => [(191508062,offer3903)]
  | 76 => [(191508062,offer3904)]
  | 77 => [(191508062,offer3905)]
  | 78 => [(191508062,offer3906)]
  | 79 => [(191508062,offer3906)]
  | 80 => [(191508062,offer3906)]
  | 81 => [(191508062,offer3906)]
  | 82 => [(191508062,offer3906)]
  | 83 => [(191508062,offer3906)]
  | 84 => [(191508062,offer3906)]
  | 85 => [(191508062,offer3906)]
  | 86 => [(191508062,offer3906)]
  | 87 => [(191508062,offer3906)]
  | 88 => [(191508062,offer3906)]
  | 89 => [(191508062,offer3906)]
  | 90 => [(191508062,offer3906)]
  | 91 => [(191508062,offer3906)]
  | 92 => [(191508062,offer3906)]
  | 93 => [(191508062,offer3906)]
  | 94 => [(191508062,offer3906)]
  | 95 => [(191508062,offer3906)]
  | _ => []
def cut61 : Cut := ⟨61,191508062,fun b => orders61 b.val⟩

end
end Frankl.Compact.Data
