module

public import Book
public import CompactData.Offers203
public import CompactData.Offers204
public import CompactData.Offers205
public import CompactData.Offers206
public import CompactData.Offers207

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders43 : ℕ → Bids
  | 43 => [(21760315,offer3262),(129662350,offer3263),(14683,offer3264)]
  | 44 => [(86167879,offer3265),(65269469,offer3266)]
  | 45 => [(40862109,offer3267),(110575240,offer3268)]
  | 46 => [(71267957,offer3269),(80169392,offer3270)]
  | 47 => [(75095534,offer3271),(76341815,offer3272)]
  | 48 => [(151437349,offer3273)]
  | 49 => [(151437349,offer3274)]
  | 50 => [(142568110,offer3275),(8869239,offer3276)]
  | 51 => [(85371833,offer3277),(66065516,offer3278)]
  | 52 => [(86083514,offer3279),(65353835,offer3280)]
  | 53 => [(103152766,offer3281),(48284582,offer3282)]
  | 54 => [(90393691,offer3283),(61043658,offer3284)]
  | 55 => [(73915707,offer3285),(77521642,offer3286)]
  | 56 => [(151437349,offer3287)]
  | 57 => [(151437349,offer3288)]
  | 58 => [(151437349,offer3289)]
  | 59 => [(151437349,offer3290)]
  | 60 => [(6902,offer3291),(151430447,offer3292)]
  | 61 => [(151437343,offer3293),(5,offer3294)]
  | 62 => [(151437348,offer3295),(1,offer3296)]
  | 63 => [(151437348,offer3297),(1,offer3298)]
  | 64 => [(151437349,offer3299)]
  | 65 => [(151437349,offer3300)]
  | 66 => [(151437349,offer3301)]
  | 67 => [(151437349,offer3302)]
  | 68 => [(151437349,offer3303)]
  | 69 => [(151437349,offer3304)]
  | 70 => [(151437349,offer3305)]
  | 71 => [(151437349,offer3306)]
  | 72 => [(151437349,offer3307)]
  | 73 => [(151437349,offer3308)]
  | 74 => [(151437349,offer3309)]
  | 75 => [(151437349,offer3310)]
  | 76 => [(151437349,offer3311)]
  | 77 => [(151437349,offer3312)]
  | 78 => [(149204433,offer3313),(2232916,offer3314)]
  | 79 => [(149528751,offer3313),(1908597,offer3314)]
  | 80 => [(147070929,offer3313),(4366419,offer3314)]
  | 81 => [(147207361,offer3313),(4229988,offer3314)]
  | 82 => [(149458357,offer3313),(1978992,offer3314)]
  | 83 => [(143930330,offer3313),(7507018,offer3314)]
  | 84 => [(143955254,offer3313),(7482095,offer3314)]
  | 85 => [(149466599,offer3313),(1970750,offer3314)]
  | 86 => [(150029048,offer3313),(1408301,offer3314)]
  | 87 => [(150021057,offer3313),(1416292,offer3314)]
  | 88 => [(140560792,offer3313),(10876556,offer3314)]
  | 89 => [(150022867,offer3313),(1414481,offer3314)]
  | 90 => [(140784114,offer3313),(10653234,offer3314)]
  | 91 => [(140853547,offer3313),(10583802,offer3314)]
  | 92 => [(140903523,offer3313),(10533826,offer3314)]
  | 93 => [(140922096,offer3313),(10515253,offer3314)]
  | 94 => [(140921396,offer3313),(10515952,offer3314)]
  | 95 => [(140892259,offer3313),(10545090,offer3314)]
  | _ => []
def cut43 : Cut := ⟨43,151437349,fun b => orders43 b.val⟩

end
end Frankl.Compact.Data
