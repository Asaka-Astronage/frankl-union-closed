module

public import Book
public import CompactData.Offers237
public import CompactData.Offers238

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders57 : ℕ → Bids
  | 57 => [(166395255,offer3799)]
  | 58 => [(166395255,offer3800)]
  | 59 => [(166395255,offer3801)]
  | 60 => [(166395255,offer3802)]
  | 61 => [(166395255,offer3803)]
  | 62 => [(166395255,offer3804)]
  | 63 => [(166395255,offer3805)]
  | 64 => [(166395255,offer3806)]
  | 65 => [(166395255,offer3807)]
  | 66 => [(166395255,offer3808)]
  | 67 => [(166395255,offer3809)]
  | 68 => [(166395255,offer3810)]
  | 69 => [(166395255,offer3811)]
  | 70 => [(166395255,offer3812)]
  | 71 => [(166395255,offer3813)]
  | 72 => [(166395255,offer3814)]
  | 73 => [(166395255,offer3815)]
  | 74 => [(166395255,offer3816)]
  | 75 => [(166395255,offer3817)]
  | 76 => [(166395255,offer3818)]
  | 77 => [(166395255,offer3819)]
  | 78 => [(166395255,offer3820)]
  | 79 => [(166395255,offer3820)]
  | 80 => [(166395255,offer3820)]
  | 81 => [(166395255,offer3820)]
  | 82 => [(166395255,offer3820)]
  | 83 => [(166395255,offer3820)]
  | 84 => [(166395255,offer3820)]
  | 85 => [(166395255,offer3820)]
  | 86 => [(166395255,offer3820)]
  | 87 => [(166395255,offer3820)]
  | 88 => [(166395255,offer3820)]
  | 89 => [(166395255,offer3820)]
  | 90 => [(166395255,offer3820)]
  | 91 => [(166395255,offer3820)]
  | 92 => [(166395255,offer3820)]
  | 93 => [(166395255,offer3820)]
  | 94 => [(166395255,offer3820)]
  | 95 => [(166395255,offer3820)]
  | _ => []
def cut57 : Cut := ⟨57,166395255,fun b => orders57 b.val⟩

end
end Frankl.Compact.Data
