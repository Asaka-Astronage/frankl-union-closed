module

public import Book
public import CompactData.Offers245
public import CompactData.Offers246

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders63 : ℕ → Bids
  | 63 => [(194024336,offer3924)]
  | 64 => [(194024336,offer3925)]
  | 65 => [(194024336,offer3926)]
  | 66 => [(194024336,offer3927)]
  | 67 => [(194024336,offer3928)]
  | 68 => [(194024336,offer3929)]
  | 69 => [(194024336,offer3930)]
  | 70 => [(194024336,offer3931)]
  | 71 => [(194024336,offer3932)]
  | 72 => [(194024336,offer3933)]
  | 73 => [(194024336,offer3934)]
  | 74 => [(194024336,offer3935)]
  | 75 => [(194024336,offer3936)]
  | 76 => [(194024336,offer3937)]
  | 77 => [(194024336,offer3938)]
  | 78 => [(194024336,offer3939)]
  | 79 => [(194024336,offer3939)]
  | 80 => [(194024336,offer3939)]
  | 81 => [(194024336,offer3939)]
  | 82 => [(194024336,offer3939)]
  | 83 => [(194024336,offer3939)]
  | 84 => [(194024336,offer3939)]
  | 85 => [(194024336,offer3939)]
  | 86 => [(194024336,offer3939)]
  | 87 => [(194024336,offer3939)]
  | 88 => [(194024336,offer3939)]
  | 89 => [(194024336,offer3939)]
  | 90 => [(194024336,offer3939)]
  | 91 => [(194024336,offer3939)]
  | 92 => [(194024336,offer3939)]
  | 93 => [(194024336,offer3939)]
  | 94 => [(194024336,offer3939)]
  | 95 => [(194024336,offer3939)]
  | _ => []
def cut63 : Cut := ⟨63,194024336,fun b => orders63 b.val⟩

end
end Frankl.Compact.Data
