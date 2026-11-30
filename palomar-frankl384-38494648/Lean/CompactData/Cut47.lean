module

public import Book
public import CompactData.Offers217
public import CompactData.Offers218
public import CompactData.Offers219
public import CompactData.Offers220

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders47 : ℕ → Bids
  | 47 => [(8212065,offer3483),(142899598,offer3484)]
  | 48 => [(30883014,offer3485),(120228649,offer3486)]
  | 49 => [(68050120,offer3487),(83061543,offer3488)]
  | 50 => [(151103457,offer3489),(5224,offer3490),(2982,offer3491)]
  | 51 => [(6776,offer3492),(151097273,offer3493),(7614,offer3494)]
  | 52 => [(151104310,offer3495),(7353,offer3496)]
  | 53 => [(151104892,offer3497),(6771,offer3498)]
  | 54 => [(151105133,offer3499),(6530,offer3500)]
  | 55 => [(151105472,offer3501),(6191,offer3502)]
  | 56 => [(151105852,offer3503),(5811,offer3504)]
  | 57 => [(151106083,offer3505),(5579,offer3506)]
  | 58 => [(151099523,offer3507),(12139,offer3508)]
  | 59 => [(151104223,offer3509),(7439,offer3510)]
  | 60 => [(151111663,offer3511)]
  | 61 => [(151111663,offer3512)]
  | 62 => [(151111663,offer3513)]
  | 63 => [(151111663,offer3514)]
  | 64 => [(151111663,offer3515)]
  | 65 => [(151111663,offer3516)]
  | 66 => [(151111663,offer3517)]
  | 67 => [(151111663,offer3518)]
  | 68 => [(151111663,offer3519)]
  | 69 => [(151111663,offer3520)]
  | 70 => [(151111663,offer3521)]
  | 71 => [(151111663,offer3522)]
  | 72 => [(151111663,offer3523)]
  | 73 => [(151111663,offer3524)]
  | 74 => [(151111663,offer3525)]
  | 75 => [(151111663,offer3526)]
  | 76 => [(151111663,offer3527)]
  | 77 => [(151111663,offer3528)]
  | 78 => [(18863,offer3529),(2005711,offer3530),(149087089,offer3531)]
  | 79 => [(18800,offer3529),(2166943,offer3530),(148925919,offer3531)]
  | 80 => [(18766,offer3529),(1879348,offer3530),(149213549,offer3531)]
  | 81 => [(18791,offer3529),(1987784,offer3530),(149105087,offer3531)]
  | 82 => [(18790,offer3529),(2128192,offer3530),(148964681,offer3531)]
  | 83 => [(18796,offer3529),(5924018,offer3530),(145168849,offer3531)]
  | 84 => [(18810,offer3529),(5972102,offer3530),(145120750,offer3531)]
  | 85 => [(18785,offer3529),(2099076,offer3530),(148993801,offer3531)]
  | 86 => [(19069,offer3529),(1217169,offer3530),(149875424,offer3531)]
  | 87 => [(19070,offer3529),(1212597,offer3530),(149879996,offer3531)]
  | 88 => [(19210,offer3529),(4023577,offer3530),(147068876,offer3531)]
  | 89 => [(19072,offer3529),(1216089,offer3530),(149876502,offer3531)]
  | 90 => [(19189,offer3529),(3996107,offer3530),(147096367,offer3531)]
  | 91 => [(19190,offer3529),(4000720,offer3530),(147091752,offer3531)]
  | 92 => [(19191,offer3529),(4033382,offer3530),(147059089,offer3531)]
  | 93 => [(19187,offer3529),(4034724,offer3530),(147057752,offer3531)]
  | 94 => [(19191,offer3529),(4036644,offer3530),(147055827,offer3531)]
  | 95 => [(19191,offer3529),(4035990,offer3530),(147056481,offer3531)]
  | _ => []
def cut47 : Cut := ⟨47,151111663,fun b => orders47 b.val⟩

end
end Frankl.Compact.Data
