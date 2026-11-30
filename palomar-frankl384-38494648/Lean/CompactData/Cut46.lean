module

public import Book
public import CompactData.Offers214
public import CompactData.Offers215
public import CompactData.Offers216
public import CompactData.Offers217

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders46 : ℕ → Bids
  | 46 => [(27900186,offer3432),(118785858,offer3433)]
  | 47 => [(26568491,offer3434),(120117552,offer3435)]
  | 48 => [(36639887,offer3436),(110046156,offer3437)]
  | 49 => [(54622946,offer3438),(92063098,offer3439)]
  | 50 => [(146677970,offer3440),(4811,offer3441),(3263,offer3442)]
  | 51 => [(7594,offer3443),(146666438,offer3444),(12011,offer3445)]
  | 52 => [(146674399,offer3446),(11644,offer3447)]
  | 53 => [(146675307,offer3448),(10736,offer3449)]
  | 54 => [(146675638,offer3450),(10405,offer3451)]
  | 55 => [(146676230,offer3452),(9813,offer3453)]
  | 56 => [(146676921,offer3454),(9122,offer3455)]
  | 57 => [(146677248,offer3456),(8796,offer3457)]
  | 58 => [(145773276,offer3458),(912768,offer3459)]
  | 59 => [(146669881,offer3460),(16163,offer3461)]
  | 60 => [(146686043,offer3462)]
  | 61 => [(146686043,offer3463)]
  | 62 => [(146686043,offer3464)]
  | 63 => [(146686043,offer3465)]
  | 64 => [(146686043,offer3466)]
  | 65 => [(146686043,offer3467)]
  | 66 => [(146686043,offer3468)]
  | 67 => [(146686043,offer3469)]
  | 68 => [(146686043,offer3470)]
  | 69 => [(146686043,offer3471)]
  | 70 => [(146686043,offer3472)]
  | 71 => [(146686043,offer3473)]
  | 72 => [(146686043,offer3474)]
  | 73 => [(146686043,offer3475)]
  | 74 => [(146686043,offer3476)]
  | 75 => [(146686043,offer3477)]
  | 76 => [(146686043,offer3478)]
  | 77 => [(146686043,offer3479)]
  | 78 => [(45519487,offer3480),(10275422,offer3481),(90891135,offer3482)]
  | 79 => [(44001252,offer3480),(11617841,offer3481),(91066950,offer3482)]
  | 80 => [(48280618,offer3480),(7739326,offer3481),(90666100,offer3482)]
  | 81 => [(46330390,offer3480),(9594089,offer3481),(90761565,offer3482)]
  | 82 => [(44593499,offer3480),(11060457,offer3481),(91032088,offer3482)]
  | 83 => [(39163852,offer3480),(12269782,offer3481),(95252409,offer3482)]
  | 84 => [(38845331,offer3480),(12529807,offer3481),(95310905,offer3482)]
  | 85 => [(45347037,offer3480),(10341373,offer3481),(90997634,offer3482)]
  | 86 => [(23774722,offer3480),(32873860,offer3481),(90037462,offer3482)]
  | 87 => [(23807602,offer3480),(32845823,offer3481),(90032618,offer3482)]
  | 88 => [(44926414,offer3480),(9644054,offer3481),(92115575,offer3482)]
  | 89 => [(23905329,offer3480),(32832587,offer3481),(89948127,offer3482)]
  | 90 => [(43599608,offer3480),(9819242,offer3481),(93267193,offer3482)]
  | 91 => [(43521330,offer3480),(9890135,offer3481),(93274579,offer3482)]
  | 92 => [(43471405,offer3480),(9908835,offer3481),(93305804,offer3482)]
  | 93 => [(43505628,offer3480),(9924078,offer3481),(93256337,offer3482)]
  | 94 => [(43454564,offer3480),(9922325,offer3481),(93309154,offer3482)]
  | 95 => [(43478058,offer3480),(9899441,offer3481),(93308545,offer3482)]
  | _ => []
def cut46 : Cut := ⟨46,146686043,fun b => orders46 b.val⟩

end
end Frankl.Compact.Data
