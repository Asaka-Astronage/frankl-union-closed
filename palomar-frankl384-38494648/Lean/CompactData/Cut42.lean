module

public import Book
public import CompactData.Offers200
public import CompactData.Offers201
public import CompactData.Offers202
public import CompactData.Offers203

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders42 : ℕ → Bids
  | 42 => [(201,offer3206),(118844227,offer3207),(28687277,offer3208)]
  | 43 => [(147511856,offer3209),(11841,offer3210),(8008,offer3211)]
  | 44 => [(147527650,offer3212),(4055,offer3213)]
  | 45 => [(64233119,offer3214),(83298586,offer3215)]
  | 46 => [(147525112,offer3216),(6593,offer3217)]
  | 47 => [(147524866,offer3218),(6839,offer3219)]
  | 48 => [(147531705,offer3220)]
  | 49 => [(147531705,offer3221)]
  | 50 => [(55491333,offer3222),(92040372,offer3223)]
  | 51 => [(10547,offer3224),(147521158,offer3225)]
  | 52 => [(10043,offer3226),(147521662,offer3227)]
  | 53 => [(9219,offer3228),(147522486,offer3229)]
  | 54 => [(8753,offer3230),(147522952,offer3231)]
  | 55 => [(8452,offer3232),(147523253,offer3233)]
  | 56 => [(147531705,offer3234)]
  | 57 => [(147531705,offer3235)]
  | 58 => [(147531705,offer3236)]
  | 59 => [(147531705,offer3237)]
  | 60 => [(4567,offer3238),(147527138,offer3239)]
  | 61 => [(147531699,offer3240),(5,offer3241)]
  | 62 => [(147531704,offer3242),(1,offer3243)]
  | 63 => [(147531704,offer3244),(1,offer3245)]
  | 64 => [(147531705,offer3246)]
  | 65 => [(147531705,offer3247)]
  | 66 => [(147531705,offer3248)]
  | 67 => [(147531705,offer3249)]
  | 68 => [(147531705,offer3250)]
  | 69 => [(147531705,offer3251)]
  | 70 => [(147531705,offer3252)]
  | 71 => [(147531705,offer3253)]
  | 72 => [(147531705,offer3254)]
  | 73 => [(147531705,offer3255)]
  | 74 => [(147531705,offer3256)]
  | 75 => [(147531705,offer3257)]
  | 76 => [(147531705,offer3258)]
  | 77 => [(147531705,offer3259)]
  | 78 => [(146432159,offer3260),(1099546,offer3261)]
  | 79 => [(146484552,offer3260),(1047153,offer3261)]
  | 80 => [(146452924,offer3260),(1078781,offer3261)]
  | 81 => [(146462520,offer3260),(1069185,offer3261)]
  | 82 => [(146466755,offer3260),(1064950,offer3261)]
  | 83 => [(144783951,offer3260),(2747754,offer3261)]
  | 84 => [(144794280,offer3260),(2737425,offer3261)]
  | 85 => [(146466488,offer3260),(1065217,offer3261)]
  | 86 => [(147513207,offer3260),(18498,offer3261)]
  | 87 => [(147513206,offer3260),(18499,offer3261)]
  | 88 => [(144445451,offer3260),(3086254,offer3261)]
  | 89 => [(147513222,offer3260),(18483,offer3261)]
  | 90 => [(144513872,offer3260),(3017833,offer3261)]
  | 91 => [(144555315,offer3260),(2976390,offer3261)]
  | 92 => [(144562741,offer3260),(2968963,offer3261)]
  | 93 => [(144572088,offer3260),(2959617,offer3261)]
  | 94 => [(144565273,offer3260),(2966432,offer3261)]
  | 95 => [(144558700,offer3260),(2973005,offer3261)]
  | _ => []
def cut42 : Cut := ⟨42,147531705,fun b => orders42 b.val⟩

end
end Frankl.Compact.Data
