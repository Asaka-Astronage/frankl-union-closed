module

public import Book
public import CompactData.Offers252
public import CompactData.Offers253

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders73 : ℕ → Bids
  | 73 => [(92738144,offer4047)]
  | 74 => [(92738144,offer4048)]
  | 75 => [(92738144,offer4049)]
  | 76 => [(92738144,offer4050)]
  | 77 => [(92738144,offer4051)]
  | 78 => [(92734300,offer4052),(3844,offer4053)]
  | 79 => [(92734285,offer4052),(3859,offer4053)]
  | 80 => [(92734099,offer4052),(4045,offer4053)]
  | 81 => [(92733946,offer4052),(4198,offer4053)]
  | 82 => [(92734285,offer4052),(3859,offer4053)]
  | 83 => [(92734288,offer4052),(3856,offer4053)]
  | 84 => [(92734319,offer4052),(3825,offer4053)]
  | 85 => [(92734299,offer4052),(3845,offer4053)]
  | 86 => [(92734302,offer4052),(3842,offer4053)]
  | 87 => [(92734303,offer4052),(3841,offer4053)]
  | 88 => [(92733565,offer4052),(4579,offer4053)]
  | 89 => [(92734189,offer4052),(3955,offer4053)]
  | 90 => [(92734309,offer4052),(3835,offer4053)]
  | 91 => [(92734295,offer4052),(3849,offer4053)]
  | 92 => [(92734309,offer4052),(3835,offer4053)]
  | 93 => [(92734230,offer4052),(3914,offer4053)]
  | 94 => [(92734309,offer4052),(3835,offer4053)]
  | 95 => [(92734309,offer4052),(3836,offer4053)]
  | _ => []
def cut73 : Cut := ⟨73,92738144,fun b => orders73 b.val⟩

end
end Frankl.Compact.Data
