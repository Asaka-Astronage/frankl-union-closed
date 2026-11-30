module

public import Book
public import CompactData.Offers194
public import CompactData.Offers195
public import CompactData.Offers196
public import CompactData.Offers197

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders40 : ℕ → Bids
  | 40 => [(139539456,offer3112),(4395,offer3113)]
  | 41 => [(139537618,offer3114),(6232,offer3115)]
  | 42 => [(202,offer3116),(99470547,offer3117),(40073101,offer3118)]
  | 43 => [(139523899,offer3119),(8428,offer3120),(11523,offer3121)]
  | 44 => [(139543850,offer3122)]
  | 45 => [(139543850,offer3123)]
  | 46 => [(139538849,offer3124),(5001,offer3125)]
  | 47 => [(139538683,offer3126),(5167,offer3127)]
  | 48 => [(139543850,offer3128)]
  | 49 => [(139543850,offer3129)]
  | 50 => [(139543850,offer3130)]
  | 51 => [(139543850,offer3131)]
  | 52 => [(139543850,offer3132)]
  | 53 => [(139543850,offer3133)]
  | 54 => [(139543850,offer3134)]
  | 55 => [(139543850,offer3135)]
  | 56 => [(139543850,offer3136)]
  | 57 => [(139543850,offer3137)]
  | 58 => [(139543850,offer3138)]
  | 59 => [(139543850,offer3139)]
  | 60 => [(139543850,offer3140)]
  | 61 => [(139543850,offer3141)]
  | 62 => [(139543850,offer3142)]
  | 63 => [(139543850,offer3143)]
  | 64 => [(139543850,offer3144)]
  | 65 => [(139543850,offer3145)]
  | 66 => [(139543850,offer3146)]
  | 67 => [(139543850,offer3147)]
  | 68 => [(139543850,offer3148)]
  | 69 => [(139543850,offer3149)]
  | 70 => [(139543850,offer3150)]
  | 71 => [(139543850,offer3151)]
  | 72 => [(139543850,offer3152)]
  | 73 => [(139543850,offer3153)]
  | 74 => [(139543850,offer3154)]
  | 75 => [(139543850,offer3155)]
  | 76 => [(139543850,offer3156)]
  | 77 => [(139543850,offer3157)]
  | 78 => [(139543850,offer3158)]
  | 79 => [(139543850,offer3158)]
  | 80 => [(139543850,offer3158)]
  | 81 => [(139543850,offer3158)]
  | 82 => [(139543850,offer3158)]
  | 83 => [(139543850,offer3158)]
  | 84 => [(139543850,offer3158)]
  | 85 => [(139543850,offer3158)]
  | 86 => [(139531082,offer3158),(12768,offer3159)]
  | 87 => [(139531081,offer3158),(12769,offer3159)]
  | 88 => [(139153735,offer3158),(390115,offer3159)]
  | 89 => [(139531091,offer3158),(12759,offer3159)]
  | 90 => [(139157506,offer3158),(386344,offer3159)]
  | 91 => [(139160364,offer3158),(383486,offer3159)]
  | 92 => [(139161182,offer3158),(382668,offer3159)]
  | 93 => [(139161872,offer3158),(381978,offer3159)]
  | 94 => [(139161650,offer3158),(382200,offer3159)]
  | 95 => [(139161106,offer3158),(382744,offer3159)]
  | _ => []
def cut40 : Cut := ⟨40,139543850,fun b => orders40 b.val⟩

end
end Frankl.Compact.Data
