module

public import Book
public import CompactData.Offers236
public import CompactData.Offers237

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders56 : ℕ → Bids
  | 56 => [(160917378,offer3776)]
  | 57 => [(160917378,offer3777)]
  | 58 => [(160917378,offer3778)]
  | 59 => [(160917378,offer3779)]
  | 60 => [(160917378,offer3780)]
  | 61 => [(160917378,offer3781)]
  | 62 => [(160917378,offer3782)]
  | 63 => [(160917378,offer3783)]
  | 64 => [(160917378,offer3784)]
  | 65 => [(160917378,offer3785)]
  | 66 => [(160917378,offer3786)]
  | 67 => [(160917378,offer3787)]
  | 68 => [(160917378,offer3788)]
  | 69 => [(160917378,offer3789)]
  | 70 => [(160917378,offer3790)]
  | 71 => [(160917378,offer3791)]
  | 72 => [(160917378,offer3792)]
  | 73 => [(160917378,offer3793)]
  | 74 => [(160917378,offer3794)]
  | 75 => [(160917378,offer3795)]
  | 76 => [(160917378,offer3796)]
  | 77 => [(160917378,offer3797)]
  | 78 => [(160917378,offer3798)]
  | 79 => [(160917378,offer3798)]
  | 80 => [(160917378,offer3798)]
  | 81 => [(160917378,offer3798)]
  | 82 => [(160917378,offer3798)]
  | 83 => [(160917378,offer3798)]
  | 84 => [(160917378,offer3798)]
  | 85 => [(160917378,offer3798)]
  | 86 => [(160917378,offer3798)]
  | 87 => [(160917378,offer3798)]
  | 88 => [(160917378,offer3798)]
  | 89 => [(160917378,offer3798)]
  | 90 => [(160917378,offer3798)]
  | 91 => [(160917378,offer3798)]
  | 92 => [(160917378,offer3798)]
  | 93 => [(160917378,offer3798)]
  | 94 => [(160917378,offer3798)]
  | 95 => [(160917378,offer3798)]
  | _ => []
def cut56 : Cut := ⟨56,160917378,fun b => orders56 b.val⟩

end
end Frankl.Compact.Data
