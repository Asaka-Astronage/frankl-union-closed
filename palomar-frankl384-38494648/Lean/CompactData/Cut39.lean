module

public import Book
public import CompactData.Offers191
public import CompactData.Offers192
public import CompactData.Offers193
public import CompactData.Offers194

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders39 : ℕ → Bids
  | 39 => [(135802569,offer3066)]
  | 40 => [(135797476,offer3067),(5093,offer3068)]
  | 41 => [(135794946,offer3069),(7622,offer3070)]
  | 42 => [(203,offer3071),(91856829,offer3072),(43945537,offer3073)]
  | 43 => [(135782740,offer3074),(7553,offer3075),(12276,offer3076)]
  | 44 => [(135802569,offer3077)]
  | 45 => [(135802569,offer3078)]
  | 46 => [(135802569,offer3079)]
  | 47 => [(135802569,offer3080)]
  | 48 => [(135802569,offer3081)]
  | 49 => [(135802569,offer3082)]
  | 50 => [(135802569,offer3083)]
  | 51 => [(135802569,offer3084)]
  | 52 => [(135802569,offer3085)]
  | 53 => [(135802569,offer3086)]
  | 54 => [(135802569,offer3087)]
  | 55 => [(135802569,offer3088)]
  | 56 => [(135802569,offer3089)]
  | 57 => [(135802569,offer3090)]
  | 58 => [(135802569,offer3091)]
  | 59 => [(135802569,offer3092)]
  | 60 => [(135802569,offer3093)]
  | 61 => [(135802569,offer3094)]
  | 62 => [(135802569,offer3095)]
  | 63 => [(135802569,offer3096)]
  | 64 => [(135802569,offer3097)]
  | 65 => [(135802569,offer3098)]
  | 66 => [(135802569,offer3099)]
  | 67 => [(135802569,offer3100)]
  | 68 => [(135802569,offer3101)]
  | 69 => [(135802569,offer3102)]
  | 70 => [(135802569,offer3103)]
  | 71 => [(135802569,offer3104)]
  | 72 => [(135802569,offer3105)]
  | 73 => [(135802569,offer3106)]
  | 74 => [(135802569,offer3107)]
  | 75 => [(135802569,offer3108)]
  | 76 => [(135802569,offer3109)]
  | 77 => [(135802569,offer3110)]
  | 78 => [(135802569,offer3111)]
  | 79 => [(135802569,offer3111)]
  | 80 => [(135802569,offer3111)]
  | 81 => [(135802569,offer3111)]
  | 82 => [(135802569,offer3111)]
  | 83 => [(135802569,offer3111)]
  | 84 => [(135802569,offer3111)]
  | 85 => [(135802569,offer3111)]
  | 86 => [(135802569,offer3111)]
  | 87 => [(135802569,offer3111)]
  | 88 => [(135802569,offer3111)]
  | 89 => [(135802569,offer3111)]
  | 90 => [(135802569,offer3111)]
  | 91 => [(135802569,offer3111)]
  | 92 => [(135802569,offer3111)]
  | 93 => [(135802569,offer3111)]
  | 94 => [(135802569,offer3111)]
  | 95 => [(135802569,offer3111)]
  | _ => []
def cut39 : Cut := ⟨39,135802569,fun b => orders39 b.val⟩

end
end Frankl.Compact.Data
