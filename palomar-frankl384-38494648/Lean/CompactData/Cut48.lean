module

public import Book
public import CompactData.Offers220
public import CompactData.Offers221
public import CompactData.Offers222
public import CompactData.Offers223

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders48 : ℕ → Bids
  | 48 => [(4636198,offer3532),(151115423,offer3533)]
  | 49 => [(44511361,offer3534),(111240261,offer3535)]
  | 50 => [(155751621,offer3536)]
  | 51 => [(155751621,offer3537)]
  | 52 => [(155751621,offer3538)]
  | 53 => [(155751621,offer3539)]
  | 54 => [(155751621,offer3540)]
  | 55 => [(155751621,offer3541)]
  | 56 => [(155747203,offer3542),(4418,offer3543)]
  | 57 => [(155747396,offer3544),(4226,offer3545)]
  | 58 => [(155745188,offer3546),(6434,offer3547)]
  | 59 => [(155746598,offer3548),(5023,offer3549)]
  | 60 => [(155751621,offer3550)]
  | 61 => [(155751621,offer3551)]
  | 62 => [(155751621,offer3552)]
  | 63 => [(155751621,offer3553)]
  | 64 => [(155751621,offer3554)]
  | 65 => [(155751621,offer3555)]
  | 66 => [(155751621,offer3556)]
  | 67 => [(155751621,offer3557)]
  | 68 => [(155751621,offer3558)]
  | 69 => [(155751621,offer3559)]
  | 70 => [(155751621,offer3560)]
  | 71 => [(155751621,offer3561)]
  | 72 => [(155751621,offer3562)]
  | 73 => [(155751621,offer3563)]
  | 74 => [(155751621,offer3564)]
  | 75 => [(155751621,offer3565)]
  | 76 => [(155751621,offer3566)]
  | 77 => [(155751621,offer3567)]
  | 78 => [(9519,offer3568),(15418,offer3569),(155726683,offer3570)]
  | 79 => [(9503,offer3568),(15372,offer3569),(155726746,offer3570)]
  | 80 => [(9493,offer3568),(15406,offer3569),(155726722,offer3570)]
  | 81 => [(9502,offer3568),(15387,offer3569),(155726732,offer3570)]
  | 82 => [(9500,offer3568),(15394,offer3569),(155726728,offer3570)]
  | 83 => [(9502,offer3568),(426305,offer3569),(155315814,offer3570)]
  | 84 => [(9509,offer3568),(426542,offer3569),(155315571,offer3570)]
  | 85 => [(9499,offer3568),(15404,offer3569),(155726718,offer3570)]
  | 86 => [(9575,offer3568),(12942,offer3569),(155729104,offer3570)]
  | 87 => [(9575,offer3568),(12943,offer3569),(155729103,offer3570)]
  | 88 => [(9614,offer3568),(391515,offer3569),(155350492,offer3570)]
  | 89 => [(9575,offer3568),(12943,offer3569),(155729103,offer3570)]
  | 90 => [(9607,offer3568),(390034,offer3569),(155351980,offer3570)]
  | 91 => [(9607,offer3568),(390056,offer3569),(155351958,offer3570)]
  | 92 => [(9607,offer3568),(391633,offer3569),(155350380,offer3570)]
  | 93 => [(9606,offer3568),(391645,offer3569),(155350371,offer3570)]
  | 94 => [(9608,offer3568),(391718,offer3569),(155350296,offer3570)]
  | 95 => [(9608,offer3568),(391718,offer3569),(155350296,offer3570)]
  | _ => []
def cut48 : Cut := ⟨48,155751621,fun b => orders48 b.val⟩

end
end Frankl.Compact.Data
