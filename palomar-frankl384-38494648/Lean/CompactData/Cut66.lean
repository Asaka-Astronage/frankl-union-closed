module

public import Book
public import CompactData.Offers248

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders66 : ℕ → Bids
  | 66 => [(170118730,offer3969)]
  | 67 => [(170118730,offer3970)]
  | 68 => [(170118730,offer3971)]
  | 69 => [(170118730,offer3972)]
  | 70 => [(170118730,offer3973)]
  | 71 => [(170118730,offer3974)]
  | 72 => [(170118730,offer3975)]
  | 73 => [(170118730,offer3976)]
  | 74 => [(170118730,offer3977)]
  | 75 => [(170118730,offer3978)]
  | 76 => [(170118730,offer3979)]
  | 77 => [(170118730,offer3980)]
  | 78 => [(170118730,offer3981)]
  | 79 => [(170118730,offer3981)]
  | 80 => [(170118730,offer3981)]
  | 81 => [(170118730,offer3981)]
  | 82 => [(170118730,offer3981)]
  | 83 => [(170118730,offer3981)]
  | 84 => [(170118730,offer3981)]
  | 85 => [(170118730,offer3981)]
  | 86 => [(170118730,offer3981)]
  | 87 => [(170118730,offer3981)]
  | 88 => [(170118730,offer3981)]
  | 89 => [(170118730,offer3981)]
  | 90 => [(170118730,offer3981)]
  | 91 => [(170118730,offer3981)]
  | 92 => [(170118730,offer3981)]
  | 93 => [(170118730,offer3981)]
  | 94 => [(170118730,offer3981)]
  | 95 => [(170118730,offer3981)]
  | _ => []
def cut66 : Cut := ⟨66,170118730,fun b => orders66 b.val⟩

end
end Frankl.Compact.Data
