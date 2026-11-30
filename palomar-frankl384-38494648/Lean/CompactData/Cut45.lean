module

public import Book
public import CompactData.Offers210
public import CompactData.Offers211
public import CompactData.Offers212
public import CompactData.Offers213
public import CompactData.Offers214

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders45 : ℕ → Bids
  | 45 => [(28949873,offer3375),(113515105,offer3376)]
  | 46 => [(39635641,offer3377),(102829336,offer3378)]
  | 47 => [(40244561,offer3379),(102220416,offer3380)]
  | 48 => [(34542151,offer3381),(107922826,offer3382)]
  | 49 => [(142458111,offer3383),(6866,offer3384)]
  | 50 => [(142456719,offer3385),(4669,offer3386),(3588,offer3387)]
  | 51 => [(7943,offer3388),(142435489,offer3389),(21545,offer3390)]
  | 52 => [(142443723,offer3391),(21254,offer3392)]
  | 53 => [(119186471,offer3393),(23278506,offer3394)]
  | 54 => [(120038264,offer3395),(22426713,offer3396)]
  | 55 => [(111318983,offer3397),(31145995,offer3398)]
  | 56 => [(142447966,offer3399),(17012,offer3400)]
  | 57 => [(142448257,offer3401),(16720,offer3402)]
  | 58 => [(131225681,offer3403),(11239297,offer3404)]
  | 59 => [(104176154,offer3405),(38288823,offer3406)]
  | 60 => [(43763612,offer3407),(98701366,offer3408)]
  | 61 => [(142464972,offer3409),(5,offer3410)]
  | 62 => [(142464976,offer3411),(1,offer3412)]
  | 63 => [(142464976,offer3413),(1,offer3414)]
  | 64 => [(142464977,offer3415)]
  | 65 => [(142464977,offer3416)]
  | 66 => [(142464977,offer3417)]
  | 67 => [(142464977,offer3418)]
  | 68 => [(142464977,offer3419)]
  | 69 => [(142464977,offer3420)]
  | 70 => [(142464977,offer3421)]
  | 71 => [(142464977,offer3422)]
  | 72 => [(142464977,offer3423)]
  | 73 => [(142464977,offer3424)]
  | 74 => [(142464977,offer3425)]
  | 75 => [(142464977,offer3426)]
  | 76 => [(142464977,offer3427)]
  | 77 => [(142464977,offer3428)]
  | 78 => [(117126544,offer3429),(25338433,offer3430)]
  | 79 => [(117888274,offer3429),(24576703,offer3430)]
  | 80 => [(116648603,offer3429),(25816374,offer3430)]
  | 81 => [(118032083,offer3429),(24432895,offer3430)]
  | 82 => [(117068676,offer3429),(25396301,offer3430)]
  | 83 => [(130096998,offer3429),(12367979,offer3430)]
  | 84 => [(130291187,offer3429),(12173790,offer3430)]
  | 85 => [(116543541,offer3429),(25921437,offer3430)]
  | 86 => [(133660278,offer3429),(8783173,offer3430),(21527,offer3431)]
  | 87 => [(133615456,offer3429),(8827996,offer3430),(21525,offer3431)]
  | 88 => [(133554022,offer3429),(8889620,offer3430),(21336,offer3431)]
  | 89 => [(133599451,offer3429),(8844006,offer3430),(21520,offer3431)]
  | 90 => [(133417148,offer3429),(9026479,offer3430),(21350,offer3431)]
  | 91 => [(133341326,offer3429),(9102305,offer3430),(21347,offer3431)]
  | 92 => [(133345101,offer3429),(9098531,offer3430),(21345,offer3431)]
  | 93 => [(133329652,offer3429),(9113983,offer3430),(21342,offer3431)]
  | 94 => [(133336719,offer3429),(9106914,offer3430),(21345,offer3431)]
  | 95 => [(133356906,offer3429),(9086727,offer3430),(21345,offer3431)]
  | _ => []
def cut45 : Cut := ⟨45,142464977,fun b => orders45 b.val⟩

end
end Frankl.Compact.Data
