module

public import Book
public import CompactData.Offers227
public import CompactData.Offers228
public import CompactData.Offers229

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders51 : ℕ → Bids
  | 51 => [(171050707,offer3639)]
  | 52 => [(171050707,offer3640)]
  | 53 => [(171050707,offer3641)]
  | 54 => [(171050707,offer3642)]
  | 55 => [(171050707,offer3643)]
  | 56 => [(171050707,offer3644)]
  | 57 => [(171050707,offer3645)]
  | 58 => [(171050707,offer3646)]
  | 59 => [(171050707,offer3647)]
  | 60 => [(171050707,offer3648)]
  | 61 => [(171050707,offer3649)]
  | 62 => [(171050707,offer3650)]
  | 63 => [(171050707,offer3651)]
  | 64 => [(171050707,offer3652)]
  | 65 => [(171050707,offer3653)]
  | 66 => [(171050707,offer3654)]
  | 67 => [(171050707,offer3655)]
  | 68 => [(171050707,offer3656)]
  | 69 => [(171050707,offer3657)]
  | 70 => [(171050707,offer3658)]
  | 71 => [(171050707,offer3659)]
  | 72 => [(171050707,offer3660)]
  | 73 => [(171050707,offer3661)]
  | 74 => [(171050707,offer3662)]
  | 75 => [(171050707,offer3663)]
  | 76 => [(171050707,offer3664)]
  | 77 => [(171050707,offer3665)]
  | 78 => [(3678,offer3666),(5406,offer3667),(171041623,offer3668)]
  | 79 => [(3675,offer3669),(5400,offer3667),(171041632,offer3668)]
  | 80 => [(3674,offer3669),(5404,offer3667),(171041629,offer3668)]
  | 81 => [(3676,offer3669),(5402,offer3667),(171041629,offer3668)]
  | 82 => [(3675,offer3669),(5403,offer3667),(171041629,offer3668)]
  | 83 => [(3675,offer3669),(6043,offer3667),(171040989,offer3668)]
  | 84 => [(3678,offer3669),(6046,offer3667),(171040983,offer3668)]
  | 85 => [(3675,offer3669),(5404,offer3667),(171041628,offer3668)]
  | 86 => [(3687,offer3669),(5073,offer3667),(171041947,offer3668)]
  | 87 => [(3687,offer3669),(5073,offer3667),(171041947,offer3668)]
  | 88 => [(3694,offer3669),(6158,offer3667),(171040855,offer3668)]
  | 89 => [(3687,offer3669),(5073,offer3667),(171041947,offer3668)]
  | 90 => [(3692,offer3669),(6151,offer3667),(171040864,offer3668)]
  | 91 => [(3692,offer3669),(6147,offer3667),(171040868,offer3668)]
  | 92 => [(3692,offer3669),(6146,offer3667),(171040869,offer3668)]
  | 93 => [(3691,offer3669),(6144,offer3667),(171040871,offer3668)]
  | 94 => [(3692,offer3669),(6145,offer3667),(171040870,offer3668)]
  | 95 => [(3692,offer3669),(6146,offer3667),(171040869,offer3668)]
  | _ => []
def cut51 : Cut := ⟨51,171050707,fun b => orders51 b.val⟩

end
end Frankl.Compact.Data
