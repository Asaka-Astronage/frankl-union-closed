module

public import Book
public import CompactData.Offers232
public import CompactData.Offers233
public import CompactData.Offers234

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders54 : ℕ → Bids
  | 54 => [(150776934,offer3727)]
  | 55 => [(150776934,offer3728)]
  | 56 => [(150776934,offer3729)]
  | 57 => [(150776934,offer3730)]
  | 58 => [(150776934,offer3731)]
  | 59 => [(150776934,offer3732)]
  | 60 => [(150776934,offer3733)]
  | 61 => [(150776934,offer3734)]
  | 62 => [(150776934,offer3735)]
  | 63 => [(150776934,offer3736)]
  | 64 => [(150776934,offer3737)]
  | 65 => [(150776934,offer3738)]
  | 66 => [(150776934,offer3739)]
  | 67 => [(150776934,offer3740)]
  | 68 => [(150776934,offer3741)]
  | 69 => [(150776934,offer3742)]
  | 70 => [(150776934,offer3743)]
  | 71 => [(150776934,offer3744)]
  | 72 => [(150776934,offer3745)]
  | 73 => [(150776934,offer3746)]
  | 74 => [(150776934,offer3747)]
  | 75 => [(150776934,offer3748)]
  | 76 => [(150776934,offer3749)]
  | 77 => [(150776934,offer3750)]
  | 78 => [(150776934,offer3751)]
  | 79 => [(150776934,offer3751)]
  | 80 => [(150776934,offer3751)]
  | 81 => [(150776934,offer3751)]
  | 82 => [(150776934,offer3751)]
  | 83 => [(150776934,offer3751)]
  | 84 => [(150776934,offer3751)]
  | 85 => [(150776934,offer3751)]
  | 86 => [(150776934,offer3751)]
  | 87 => [(150776934,offer3751)]
  | 88 => [(150776934,offer3751)]
  | 89 => [(150776934,offer3751)]
  | 90 => [(150776934,offer3751)]
  | 91 => [(150776934,offer3751)]
  | 92 => [(150776934,offer3751)]
  | 93 => [(150776934,offer3751)]
  | 94 => [(150776934,offer3751)]
  | 95 => [(150776934,offer3751)]
  | _ => []
def cut54 : Cut := ⟨54,150776934,fun b => orders54 b.val⟩

end
end Frankl.Compact.Data
