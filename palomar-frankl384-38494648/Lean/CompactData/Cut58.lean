module

public import Book
public import CompactData.Offers238
public import CompactData.Offers239
public import CompactData.Offers240

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders58 : ℕ → Bids
  | 58 => [(172167746,offer3821)]
  | 59 => [(172167746,offer3822)]
  | 60 => [(172167746,offer3823)]
  | 61 => [(172167746,offer3824)]
  | 62 => [(172167746,offer3825)]
  | 63 => [(172167746,offer3826)]
  | 64 => [(172167746,offer3827)]
  | 65 => [(172167746,offer3828)]
  | 66 => [(172167746,offer3829)]
  | 67 => [(172167746,offer3830)]
  | 68 => [(172167746,offer3831)]
  | 69 => [(172167746,offer3832)]
  | 70 => [(172167746,offer3833)]
  | 71 => [(172167746,offer3834)]
  | 72 => [(172167743,offer3835),(2,offer3836)]
  | 73 => [(172167236,offer3837),(509,offer3838)]
  | 74 => [(172167746,offer3839)]
  | 75 => [(172167746,offer3840)]
  | 76 => [(172167746,offer3841)]
  | 77 => [(172167746,offer3842)]
  | 78 => [(172167746,offer3843)]
  | 79 => [(172167746,offer3843)]
  | 80 => [(172167746,offer3843)]
  | 81 => [(172167746,offer3843)]
  | 82 => [(172167746,offer3843)]
  | 83 => [(172167746,offer3843)]
  | 84 => [(172167746,offer3843)]
  | 85 => [(172167746,offer3843)]
  | 86 => [(172167746,offer3843)]
  | 87 => [(172167746,offer3843)]
  | 88 => [(172167746,offer3843)]
  | 89 => [(172167746,offer3843)]
  | 90 => [(172167746,offer3843)]
  | 91 => [(172167746,offer3843)]
  | 92 => [(172167746,offer3843)]
  | 93 => [(172167746,offer3843)]
  | 94 => [(172167746,offer3843)]
  | 95 => [(172167746,offer3843)]
  | _ => []
def cut58 : Cut := ⟨58,172167746,fun b => orders58 b.val⟩

end
end Frankl.Compact.Data
