module

public import Book
public import CompactData.Offers231
public import CompactData.Offers232

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders53 : ℕ → Bids
  | 53 => [(146079102,offer3699)]
  | 54 => [(146079102,offer3700)]
  | 55 => [(146079102,offer3701)]
  | 56 => [(146079102,offer3702)]
  | 57 => [(146079102,offer3703)]
  | 58 => [(146079102,offer3704)]
  | 59 => [(146079102,offer3705)]
  | 60 => [(146079102,offer3706)]
  | 61 => [(146079102,offer3707)]
  | 62 => [(146079102,offer3708)]
  | 63 => [(146079102,offer3709)]
  | 64 => [(146079102,offer3710)]
  | 65 => [(146079102,offer3711)]
  | 66 => [(146079102,offer3712)]
  | 67 => [(146079102,offer3713)]
  | 68 => [(146079102,offer3714)]
  | 69 => [(146079102,offer3715)]
  | 70 => [(146079102,offer3716)]
  | 71 => [(146079102,offer3717)]
  | 72 => [(146079102,offer3718)]
  | 73 => [(146079102,offer3719)]
  | 74 => [(146079102,offer3720)]
  | 75 => [(146079102,offer3721)]
  | 76 => [(146079102,offer3722)]
  | 77 => [(146079102,offer3723)]
  | 78 => [(2545,offer3724),(3679,offer3725),(146072878,offer3726)]
  | 79 => [(2543,offer3724),(3676,offer3725),(146072883,offer3726)]
  | 80 => [(2542,offer3724),(3678,offer3725),(146072882,offer3726)]
  | 81 => [(2544,offer3724),(3678,offer3725),(146072881,offer3726)]
  | 82 => [(2543,offer3724),(3678,offer3725),(146072882,offer3726)]
  | 83 => [(2543,offer3724),(3956,offer3725),(146072603,offer3726)]
  | 84 => [(2545,offer3724),(3958,offer3725),(146072599,offer3726)]
  | 85 => [(2543,offer3724),(3679,offer3725),(146072881,offer3726)]
  | 86 => [(3522,offer3725),(146075580,offer3726)]
  | 87 => [(3523,offer3725),(146075580,offer3726)]
  | 88 => [(4009,offer3725),(146075093,offer3726)]
  | 89 => [(3523,offer3725),(146075580,offer3726)]
  | 90 => [(4005,offer3725),(146075097,offer3726)]
  | 91 => [(4003,offer3725),(146075099,offer3726)]
  | 92 => [(4003,offer3725),(146075100,offer3726)]
  | 93 => [(4002,offer3725),(146075100,offer3726)]
  | 94 => [(4002,offer3725),(146075100,offer3726)]
  | 95 => [(4003,offer3725),(146075099,offer3726)]
  | _ => []
def cut53 : Cut := ⟨53,146079102,fun b => orders53 b.val⟩

end
end Frankl.Compact.Data
