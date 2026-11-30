module

public import Book
public import CompactData.Offers207
public import CompactData.Offers208
public import CompactData.Offers209
public import CompactData.Offers210

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders44 : ℕ → Bids
  | 44 => [(138439408,offer3315),(5349,offer3316)]
  | 45 => [(58563707,offer3317),(79881050,offer3318)]
  | 46 => [(33122703,offer3319),(105322054,offer3320)]
  | 47 => [(34852187,offer3321),(103592570,offer3322)]
  | 48 => [(70962275,offer3323),(67482482,offer3324)]
  | 49 => [(138439081,offer3325),(5675,offer3326)]
  | 50 => [(138436296,offer3327),(4427,offer3328),(4033,offer3329)]
  | 51 => [(8711,offer3330),(53777687,offer3331),(84658358,offer3332)]
  | 52 => [(34544135,offer3333),(103900622,offer3334)]
  | 53 => [(19310453,offer3335),(119134304,offer3336)]
  | 54 => [(10186245,offer3337),(128258512,offer3338)]
  | 55 => [(13526421,offer3339),(124918336,offer3340)]
  | 56 => [(34009837,offer3341),(104434920,offer3342)]
  | 57 => [(10670522,offer3343),(127774235,offer3344)]
  | 58 => [(18893,offer3345),(138425864,offer3346)]
  | 59 => [(14790,offer3347),(138429967,offer3348)]
  | 60 => [(35890855,offer3349),(102553902,offer3350)]
  | 61 => [(138444751,offer3351),(5,offer3352)]
  | 62 => [(138444756,offer3353),(1,offer3354)]
  | 63 => [(138444756,offer3355),(1,offer3356)]
  | 64 => [(138444757,offer3357)]
  | 65 => [(138444757,offer3358)]
  | 66 => [(138444757,offer3359)]
  | 67 => [(138444757,offer3360)]
  | 68 => [(138444757,offer3361)]
  | 69 => [(138444757,offer3362)]
  | 70 => [(138444757,offer3363)]
  | 71 => [(138444757,offer3364)]
  | 72 => [(138444757,offer3365)]
  | 73 => [(138444757,offer3366)]
  | 74 => [(138444757,offer3367)]
  | 75 => [(138444757,offer3368)]
  | 76 => [(138444757,offer3369)]
  | 77 => [(138444757,offer3370)]
  | 78 => [(131310819,offer3371),(7133938,offer3372)]
  | 79 => [(131676495,offer3373),(6768262,offer3372)]
  | 80 => [(131235015,offer3373),(7209741,offer3372)]
  | 81 => [(131668181,offer3373),(6776576,offer3372)]
  | 82 => [(131988340,offer3373),(6456417,offer3372)]
  | 83 => [(131592691,offer3373),(6852065,offer3372)]
  | 84 => [(131671945,offer3373),(6772812,offer3372)]
  | 85 => [(131757107,offer3373),(6687650,offer3372)]
  | 86 => [(134671272,offer3373),(3762810,offer3372),(10675,offer3374)]
  | 87 => [(134691471,offer3373),(3742611,offer3372),(10675,offer3374)]
  | 88 => [(129313597,offer3373),(9120531,offer3372),(10629,offer3374)]
  | 89 => [(134692506,offer3373),(3741577,offer3372),(10673,offer3374)]
  | 90 => [(129306347,offer3373),(9127779,offer3372),(10631,offer3374)]
  | 91 => [(129277698,offer3373),(9156429,offer3372),(10630,offer3374)]
  | 92 => [(129249222,offer3373),(9184905,offer3372),(10629,offer3374)]
  | 93 => [(129243606,offer3373),(9190523,offer3372),(10628,offer3374)]
  | 94 => [(129243176,offer3373),(9190952,offer3372),(10629,offer3374)]
  | 95 => [(129246759,offer3373),(9187369,offer3372),(10629,offer3374)]
  | _ => []
def cut44 : Cut := ⟨44,138444757,fun b => orders44 b.val⟩

end
end Frankl.Compact.Data
