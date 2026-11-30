module

public import Book
public import CompactData.Offers185
public import CompactData.Offers186
public import CompactData.Offers187
public import CompactData.Offers188

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders37 : ℕ → Bids
  | 37 => [(128782712,offer2967)]
  | 38 => [(128782712,offer2968)]
  | 39 => [(128782712,offer2969)]
  | 40 => [(128775268,offer2970),(7443,offer2971)]
  | 41 => [(128768995,offer2972),(13717,offer2973)]
  | 42 => [(205,offer2974),(59901466,offer2975),(68881041,offer2976)]
  | 43 => [(128335947,offer2977),(5686,offer2978),(441078,offer2979)]
  | 44 => [(128782712,offer2980)]
  | 45 => [(128782712,offer2981)]
  | 46 => [(128782712,offer2982)]
  | 47 => [(128782712,offer2983)]
  | 48 => [(128782712,offer2984)]
  | 49 => [(128782712,offer2985)]
  | 50 => [(128782712,offer2986)]
  | 51 => [(128782712,offer2987)]
  | 52 => [(128782712,offer2988)]
  | 53 => [(128782712,offer2989)]
  | 54 => [(128782712,offer2990)]
  | 55 => [(128782712,offer2991)]
  | 56 => [(128782712,offer2992)]
  | 57 => [(128782712,offer2993)]
  | 58 => [(128782712,offer2994)]
  | 59 => [(128782712,offer2995)]
  | 60 => [(128782712,offer2996)]
  | 61 => [(128782712,offer2997)]
  | 62 => [(128782712,offer2998)]
  | 63 => [(128782712,offer2999)]
  | 64 => [(128782712,offer3000)]
  | 65 => [(128782712,offer3001)]
  | 66 => [(128782712,offer3002)]
  | 67 => [(128782712,offer3003)]
  | 68 => [(128782712,offer3004)]
  | 69 => [(128782712,offer3005)]
  | 70 => [(128782712,offer3006)]
  | 71 => [(128782712,offer3007)]
  | 72 => [(128782712,offer3008)]
  | 73 => [(128782712,offer3009)]
  | 74 => [(128780109,offer3010),(1256,offer3011),(1347,offer3012)]
  | 75 => [(4078,offer3013),(7656,offer3014),(128770977,offer3015)]
  | 76 => [(128782712,offer3016)]
  | 77 => [(128782712,offer3017)]
  | 78 => [(128782712,offer3018)]
  | 79 => [(128782712,offer3018)]
  | 80 => [(128782712,offer3018)]
  | 81 => [(128782712,offer3018)]
  | 82 => [(128782712,offer3018)]
  | 83 => [(128782712,offer3018)]
  | 84 => [(128782712,offer3018)]
  | 85 => [(128782712,offer3018)]
  | 86 => [(128782712,offer3018)]
  | 87 => [(128782712,offer3018)]
  | 88 => [(128782712,offer3018)]
  | 89 => [(128782712,offer3018)]
  | 90 => [(128782712,offer3018)]
  | 91 => [(128782712,offer3018)]
  | 92 => [(128782712,offer3018)]
  | 93 => [(128782712,offer3018)]
  | 94 => [(128782712,offer3018)]
  | 95 => [(128782712,offer3018)]
  | _ => []
def cut37 : Cut := ⟨37,128782712,fun b => orders37 b.val⟩

end
end Frankl.Compact.Data
