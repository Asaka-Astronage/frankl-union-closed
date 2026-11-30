module

public import Book
public import CompactData.Offers223
public import CompactData.Offers224
public import CompactData.Offers225

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders49 : ℕ → Bids
  | 49 => [(13668881,offer3571),(146945759,offer3572)]
  | 50 => [(160614641,offer3573)]
  | 51 => [(160614641,offer3574)]
  | 52 => [(160614641,offer3575)]
  | 53 => [(160614641,offer3576)]
  | 54 => [(160614641,offer3577)]
  | 55 => [(160614641,offer3578)]
  | 56 => [(160610849,offer3579),(3792,offer3580)]
  | 57 => [(160611035,offer3581),(3606,offer3582)]
  | 58 => [(160609756,offer3583),(4884,offer3584)]
  | 59 => [(160610597,offer3585),(4044,offer3586)]
  | 60 => [(160614641,offer3587)]
  | 61 => [(160614641,offer3588)]
  | 62 => [(160614641,offer3589)]
  | 63 => [(160614641,offer3590)]
  | 64 => [(160614641,offer3591)]
  | 65 => [(160614641,offer3592)]
  | 66 => [(160614641,offer3593)]
  | 67 => [(160614641,offer3594)]
  | 68 => [(160614641,offer3595)]
  | 69 => [(160614641,offer3596)]
  | 70 => [(160614641,offer3597)]
  | 71 => [(160614641,offer3598)]
  | 72 => [(160614641,offer3599)]
  | 73 => [(160614641,offer3600)]
  | 74 => [(160614641,offer3601)]
  | 75 => [(160614641,offer3602)]
  | 76 => [(160614641,offer3603)]
  | 77 => [(160614641,offer3604)]
  | 78 => [(6798,offer3605),(10809,offer3606),(160597034,offer3607)]
  | 79 => [(6790,offer3605),(10785,offer3606),(160597066,offer3607)]
  | 80 => [(6784,offer3605),(10801,offer3606),(160597055,offer3607)]
  | 81 => [(6790,offer3605),(10793,offer3606),(160597058,offer3607)]
  | 82 => [(6788,offer3605),(10796,offer3606),(160597056,offer3607)]
  | 83 => [(6789,offer3605),(13965,offer3606),(160593886,offer3607)]
  | 84 => [(6794,offer3605),(13974,offer3606),(160593872,offer3607)]
  | 85 => [(6788,offer3605),(10802,offer3606),(160597051,offer3607)]
  | 86 => [(6828,offer3605),(9540,offer3606),(160598273,offer3607)]
  | 87 => [(6828,offer3605),(9541,offer3606),(160598272,offer3607)]
  | 88 => [(6848,offer3605),(14475,offer3606),(160593317,offer3607)]
  | 89 => [(6827,offer3605),(9541,offer3606),(160598272,offer3607)]
  | 90 => [(6844,offer3605),(14444,offer3606),(160593352,offer3607)]
  | 91 => [(6844,offer3605),(14427,offer3606),(160593370,offer3607)]
  | 92 => [(6844,offer3605),(14422,offer3606),(160593374,offer3607)]
  | 93 => [(6843,offer3605),(14419,offer3606),(160593379,offer3607)]
  | 94 => [(6844,offer3605),(14420,offer3606),(160593377,offer3607)]
  | 95 => [(6844,offer3605),(14424,offer3606),(160593373,offer3607)]
  | _ => []
def cut49 : Cut := ⟨49,160614641,fun b => orders49 b.val⟩

end
end Frankl.Compact.Data
