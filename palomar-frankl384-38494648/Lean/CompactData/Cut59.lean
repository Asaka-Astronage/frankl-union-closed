module

public import Book
public import CompactData.Offers240
public import CompactData.Offers241

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders59 : ℕ → Bids
  | 59 => [(178262876,offer3844)]
  | 60 => [(178262876,offer3845)]
  | 61 => [(178262876,offer3846)]
  | 62 => [(178262876,offer3847)]
  | 63 => [(178262876,offer3848)]
  | 64 => [(178262876,offer3849)]
  | 65 => [(178262876,offer3850)]
  | 66 => [(178262876,offer3851)]
  | 67 => [(178262876,offer3852)]
  | 68 => [(178262876,offer3853)]
  | 69 => [(178262876,offer3854)]
  | 70 => [(178262876,offer3855)]
  | 71 => [(178262876,offer3856)]
  | 72 => [(178262874,offer3857),(2,offer3858)]
  | 73 => [(178262424,offer3859),(452,offer3860)]
  | 74 => [(178262876,offer3861)]
  | 75 => [(178262876,offer3862)]
  | 76 => [(178262876,offer3863)]
  | 77 => [(178262876,offer3864)]
  | 78 => [(178262876,offer3865)]
  | 79 => [(178262876,offer3865)]
  | 80 => [(178262876,offer3865)]
  | 81 => [(178262876,offer3865)]
  | 82 => [(178262876,offer3865)]
  | 83 => [(178262876,offer3865)]
  | 84 => [(178262876,offer3865)]
  | 85 => [(178262876,offer3865)]
  | 86 => [(178262876,offer3865)]
  | 87 => [(178262876,offer3865)]
  | 88 => [(178262876,offer3865)]
  | 89 => [(178262876,offer3865)]
  | 90 => [(178262876,offer3865)]
  | 91 => [(178262876,offer3865)]
  | 92 => [(178262876,offer3865)]
  | 93 => [(178262876,offer3865)]
  | 94 => [(178262876,offer3865)]
  | 95 => [(178262876,offer3865)]
  | _ => []
def cut59 : Cut := ⟨59,178262876,fun b => orders59 b.val⟩

end
end Frankl.Compact.Data
