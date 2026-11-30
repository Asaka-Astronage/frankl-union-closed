module

public import Book
public import CompactData.Offers247
public import CompactData.Offers248

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders65 : ℕ → Bids
  | 65 => [(164174160,offer3955)]
  | 66 => [(164174160,offer3956)]
  | 67 => [(164174160,offer3957)]
  | 68 => [(164174160,offer3958)]
  | 69 => [(164174160,offer3959)]
  | 70 => [(164174160,offer3960)]
  | 71 => [(164174160,offer3961)]
  | 72 => [(164174160,offer3962)]
  | 73 => [(164174160,offer3963)]
  | 74 => [(164174160,offer3964)]
  | 75 => [(164174160,offer3965)]
  | 76 => [(164174160,offer3966)]
  | 77 => [(164174160,offer3967)]
  | 78 => [(164174160,offer3968)]
  | 79 => [(164174160,offer3968)]
  | 80 => [(164174160,offer3968)]
  | 81 => [(164174160,offer3968)]
  | 82 => [(164174160,offer3968)]
  | 83 => [(164174160,offer3968)]
  | 84 => [(164174160,offer3968)]
  | 85 => [(164174160,offer3968)]
  | 86 => [(164174160,offer3968)]
  | 87 => [(164174160,offer3968)]
  | 88 => [(164174160,offer3968)]
  | 89 => [(164174160,offer3968)]
  | 90 => [(164174160,offer3968)]
  | 91 => [(164174160,offer3968)]
  | 92 => [(164174160,offer3968)]
  | 93 => [(164174160,offer3968)]
  | 94 => [(164174160,offer3968)]
  | 95 => [(164174160,offer3968)]
  | _ => []
def cut65 : Cut := ⟨65,164174160,fun b => orders65 b.val⟩

end
end Frankl.Compact.Data
