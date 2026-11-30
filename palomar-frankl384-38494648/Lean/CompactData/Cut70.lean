module

public import Book
public import CompactData.Offers251

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders70 : ℕ → Bids
  | 70 => [(197341312,offer4020)]
  | 71 => [(197341312,offer4021)]
  | 72 => [(197341312,offer4022)]
  | 73 => [(197341312,offer4023)]
  | 74 => [(197341312,offer4024)]
  | 75 => [(197341312,offer4025)]
  | 76 => [(197341312,offer4026)]
  | 77 => [(197341312,offer4027)]
  | 78 => [(197339788,offer4028),(1524,offer4029)]
  | 79 => [(197339792,offer4028),(1521,offer4029)]
  | 80 => [(197339749,offer4028),(1563,offer4029)]
  | 81 => [(197339730,offer4028),(1582,offer4029)]
  | 82 => [(197339791,offer4028),(1521,offer4029)]
  | 83 => [(197339792,offer4028),(1521,offer4029)]
  | 84 => [(197339802,offer4028),(1510,offer4029)]
  | 85 => [(197339788,offer4028),(1524,offer4029)]
  | 86 => [(197339788,offer4028),(1524,offer4029)]
  | 87 => [(197339788,offer4028),(1524,offer4029)]
  | 88 => [(197339712,offer4028),(1600,offer4029)]
  | 89 => [(197339763,offer4028),(1550,offer4029)]
  | 90 => [(197339789,offer4028),(1523,offer4029)]
  | 91 => [(197339792,offer4028),(1520,offer4029)]
  | 92 => [(197339789,offer4028),(1523,offer4029)]
  | 93 => [(197339769,offer4028),(1543,offer4029)]
  | 94 => [(197339789,offer4028),(1523,offer4029)]
  | 95 => [(197339789,offer4028),(1523,offer4029)]
  | _ => []
def cut70 : Cut := ⟨70,197341312,fun b => orders70 b.val⟩

end
end Frankl.Compact.Data
