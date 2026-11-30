module

public import Book
public import CompactData.Offers234
public import CompactData.Offers235

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders55 : ℕ → Bids
  | 55 => [(155717395,offer3752)]
  | 56 => [(155717395,offer3753)]
  | 57 => [(155717395,offer3754)]
  | 58 => [(155717395,offer3755)]
  | 59 => [(155717395,offer3756)]
  | 60 => [(155717395,offer3757)]
  | 61 => [(155717395,offer3758)]
  | 62 => [(155717395,offer3759)]
  | 63 => [(155717395,offer3760)]
  | 64 => [(155717395,offer3761)]
  | 65 => [(155717395,offer3762)]
  | 66 => [(155717395,offer3763)]
  | 67 => [(155717395,offer3764)]
  | 68 => [(155717395,offer3765)]
  | 69 => [(155717395,offer3766)]
  | 70 => [(155717395,offer3767)]
  | 71 => [(155717395,offer3768)]
  | 72 => [(155717395,offer3769)]
  | 73 => [(155717395,offer3770)]
  | 74 => [(155717395,offer3771)]
  | 75 => [(155717395,offer3772)]
  | 76 => [(155717395,offer3773)]
  | 77 => [(155717395,offer3774)]
  | 78 => [(155717395,offer3775)]
  | 79 => [(155717395,offer3775)]
  | 80 => [(155717395,offer3775)]
  | 81 => [(155717395,offer3775)]
  | 82 => [(155717395,offer3775)]
  | 83 => [(155717395,offer3775)]
  | 84 => [(155717395,offer3775)]
  | 85 => [(155717395,offer3775)]
  | 86 => [(155717395,offer3775)]
  | 87 => [(155717395,offer3775)]
  | 88 => [(155717395,offer3775)]
  | 89 => [(155717395,offer3775)]
  | 90 => [(155717395,offer3775)]
  | 91 => [(155717395,offer3775)]
  | 92 => [(155717395,offer3775)]
  | 93 => [(155717395,offer3775)]
  | 94 => [(155717395,offer3775)]
  | 95 => [(155717395,offer3775)]
  | _ => []
def cut55 : Cut := ⟨55,155717395,fun b => orders55 b.val⟩

end
end Frankl.Compact.Data
