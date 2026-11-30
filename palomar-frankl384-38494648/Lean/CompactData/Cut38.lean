module

public import Book
public import CompactData.Offers188
public import CompactData.Offers189
public import CompactData.Offers190
public import CompactData.Offers191

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders38 : ℕ → Bids
  | 38 => [(132218260,offer3019)]
  | 39 => [(132218260,offer3020)]
  | 40 => [(132212219,offer3021),(6041,offer3022)]
  | 41 => [(132208482,offer3023),(9779,offer3024)]
  | 42 => [(204,offer3025),(87419844,offer3026),(44798212,offer3027)]
  | 43 => [(132195884,offer3028),(6706,offer3029),(15670,offer3030)]
  | 44 => [(132218260,offer3031)]
  | 45 => [(132218260,offer3032)]
  | 46 => [(132218260,offer3033)]
  | 47 => [(132218260,offer3034)]
  | 48 => [(132218260,offer3035)]
  | 49 => [(132218260,offer3036)]
  | 50 => [(132218260,offer3037)]
  | 51 => [(132218260,offer3038)]
  | 52 => [(132218260,offer3039)]
  | 53 => [(132218260,offer3040)]
  | 54 => [(132218260,offer3041)]
  | 55 => [(132218260,offer3042)]
  | 56 => [(132218260,offer3043)]
  | 57 => [(132218260,offer3044)]
  | 58 => [(132218260,offer3045)]
  | 59 => [(132218260,offer3046)]
  | 60 => [(132218260,offer3047)]
  | 61 => [(132218260,offer3048)]
  | 62 => [(132218260,offer3049)]
  | 63 => [(132218260,offer3050)]
  | 64 => [(132218260,offer3051)]
  | 65 => [(132218260,offer3052)]
  | 66 => [(132218260,offer3053)]
  | 67 => [(132218260,offer3054)]
  | 68 => [(132218260,offer3055)]
  | 69 => [(132218260,offer3056)]
  | 70 => [(132218260,offer3057)]
  | 71 => [(132218260,offer3058)]
  | 72 => [(132218260,offer3059)]
  | 73 => [(132218260,offer3060)]
  | 74 => [(132218260,offer3061)]
  | 75 => [(132218260,offer3062)]
  | 76 => [(132218260,offer3063)]
  | 77 => [(132218260,offer3064)]
  | 78 => [(132218260,offer3065)]
  | 79 => [(132218260,offer3065)]
  | 80 => [(132218260,offer3065)]
  | 81 => [(132218260,offer3065)]
  | 82 => [(132218260,offer3065)]
  | 83 => [(132218260,offer3065)]
  | 84 => [(132218260,offer3065)]
  | 85 => [(132218260,offer3065)]
  | 86 => [(132218260,offer3065)]
  | 87 => [(132218260,offer3065)]
  | 88 => [(132218260,offer3065)]
  | 89 => [(132218260,offer3065)]
  | 90 => [(132218260,offer3065)]
  | 91 => [(132218260,offer3065)]
  | 92 => [(132218260,offer3065)]
  | 93 => [(132218260,offer3065)]
  | 94 => [(132218260,offer3065)]
  | 95 => [(132218260,offer3065)]
  | _ => []
def cut38 : Cut := ⟨38,132218260,fun b => orders38 b.val⟩

end
end Frankl.Compact.Data
