module

public import Book
public import CompactData.Offers197
public import CompactData.Offers198
public import CompactData.Offers199
public import CompactData.Offers200

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders41 : ℕ → Bids
  | 41 => [(143445532,offer3160),(5322,offer3161)]
  | 42 => [(202,offer3162),(143442774,offer3163),(7879,offer3164)]
  | 43 => [(143432000,offer3165),(9979,offer3166),(8876,offer3167)]
  | 44 => [(143450854,offer3168)]
  | 45 => [(143450854,offer3169)]
  | 46 => [(74679517,offer3170),(68771337,offer3171)]
  | 47 => [(143444942,offer3172),(5912,offer3173)]
  | 48 => [(143450854,offer3174)]
  | 49 => [(143450854,offer3175)]
  | 50 => [(143450854,offer3176)]
  | 51 => [(143450854,offer3177)]
  | 52 => [(143450854,offer3178)]
  | 53 => [(143450854,offer3179)]
  | 54 => [(143450854,offer3180)]
  | 55 => [(143450854,offer3181)]
  | 56 => [(143450854,offer3182)]
  | 57 => [(143450854,offer3183)]
  | 58 => [(143450854,offer3184)]
  | 59 => [(143450854,offer3185)]
  | 60 => [(143450854,offer3186)]
  | 61 => [(143450854,offer3187)]
  | 62 => [(143450854,offer3188)]
  | 63 => [(143450854,offer3189)]
  | 64 => [(143450854,offer3190)]
  | 65 => [(143450854,offer3191)]
  | 66 => [(143450854,offer3192)]
  | 67 => [(143450854,offer3193)]
  | 68 => [(143450854,offer3194)]
  | 69 => [(143450854,offer3195)]
  | 70 => [(143450854,offer3196)]
  | 71 => [(143450854,offer3197)]
  | 72 => [(143450854,offer3198)]
  | 73 => [(143450854,offer3199)]
  | 74 => [(143450854,offer3200)]
  | 75 => [(143450854,offer3201)]
  | 76 => [(143450854,offer3202)]
  | 77 => [(143450854,offer3203)]
  | 78 => [(143450854,offer3204)]
  | 79 => [(143450854,offer3204)]
  | 80 => [(143450854,offer3204)]
  | 81 => [(143450854,offer3204)]
  | 82 => [(143450854,offer3204)]
  | 83 => [(143450854,offer3204)]
  | 84 => [(143450854,offer3204)]
  | 85 => [(143450854,offer3204)]
  | 86 => [(143435781,offer3204),(15074,offer3205)]
  | 87 => [(143435780,offer3204),(15075,offer3205)]
  | 88 => [(141732535,offer3204),(1718320,offer3205)]
  | 89 => [(143435792,offer3204),(15063,offer3205)]
  | 90 => [(141774318,offer3204),(1676536,offer3205)]
  | 91 => [(141840665,offer3204),(1610190,offer3205)]
  | 92 => [(141859969,offer3204),(1590886,offer3205)]
  | 93 => [(141867052,offer3204),(1583803,offer3205)]
  | 94 => [(141870357,offer3204),(1580497,offer3205)]
  | 95 => [(141859295,offer3204),(1591559,offer3205)]
  | _ => []
def cut41 : Cut := ⟨41,143450854,fun b => orders41 b.val⟩

end
end Frankl.Compact.Data
