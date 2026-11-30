module

public import Book
public import CompactData.Offers244
public import CompactData.Offers245

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders62 : ℕ → Bids
  | 62 => [(187456975,offer3907)]
  | 63 => [(187456975,offer3908)]
  | 64 => [(187456975,offer3909)]
  | 65 => [(187456975,offer3910)]
  | 66 => [(187456975,offer3911)]
  | 67 => [(187456975,offer3912)]
  | 68 => [(187456975,offer3913)]
  | 69 => [(187456975,offer3914)]
  | 70 => [(187456975,offer3915)]
  | 71 => [(187456975,offer3916)]
  | 72 => [(187456975,offer3917)]
  | 73 => [(187456975,offer3918)]
  | 74 => [(187456975,offer3919)]
  | 75 => [(187456975,offer3920)]
  | 76 => [(187456975,offer3921)]
  | 77 => [(187456975,offer3922)]
  | 78 => [(187456975,offer3923)]
  | 79 => [(187456975,offer3923)]
  | 80 => [(187456975,offer3923)]
  | 81 => [(187456975,offer3923)]
  | 82 => [(187456975,offer3923)]
  | 83 => [(187456975,offer3923)]
  | 84 => [(187456975,offer3923)]
  | 85 => [(187456975,offer3923)]
  | 86 => [(187456975,offer3923)]
  | 87 => [(187456975,offer3923)]
  | 88 => [(187456975,offer3923)]
  | 89 => [(187456975,offer3923)]
  | 90 => [(187456975,offer3923)]
  | 91 => [(187456975,offer3923)]
  | 92 => [(187456975,offer3923)]
  | 93 => [(187456975,offer3923)]
  | 94 => [(187456975,offer3923)]
  | 95 => [(187456975,offer3923)]
  | _ => []
def cut62 : Cut := ⟨62,187456975,fun b => orders62 b.val⟩

end
end Frankl.Compact.Data
