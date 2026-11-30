module

public import Book
public import CompactData.Offers000
public import CompactData.Offers001
public import CompactData.Offers002
public import CompactData.Offers003
public import CompactData.Offers004
public import CompactData.Offers005
public import CompactData.Offers006

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders1 : ℕ → Bids
  | 1 => [(12612,offer0),(74772438,offer1),(7983470,offer2)]
  | 2 => [(82768519,offer3)]
  | 3 => [(82768519,offer4)]
  | 4 => [(82768519,offer5)]
  | 5 => [(82768519,offer6)]
  | 6 => [(82768519,offer7)]
  | 7 => [(82768519,offer8)]
  | 8 => [(82768519,offer9)]
  | 9 => [(82768519,offer10)]
  | 10 => [(82768519,offer11)]
  | 11 => [(82768519,offer12)]
  | 12 => [(82768519,offer13)]
  | 13 => [(82768519,offer14)]
  | 14 => [(82762594,offer15),(4255,offer16),(1671,offer17)]
  | 15 => [(75002597,offer18),(13809,offer19),(7752112,offer20)]
  | 16 => [(82768519,offer21)]
  | 17 => [(82768519,offer22)]
  | 18 => [(82768519,offer23)]
  | 19 => [(82768519,offer24)]
  | 20 => [(82768519,offer25)]
  | 21 => [(82768519,offer26)]
  | 22 => [(82768519,offer27)]
  | 23 => [(82768519,offer28)]
  | 24 => [(82763305,offer29),(5213,offer30)]
  | 25 => [(82761782,offer31),(6737,offer32)]
  | 26 => [(82755816,offer33),(12703,offer34)]
  | 27 => [(78616066,offer35),(4152453,offer36)]
  | 28 => [(57054918,offer37),(25713601,offer38)]
  | 29 => [(68628409,offer39),(14140110,offer40)]
  | 30 => [(64416578,offer41),(18351940,offer42)]
  | 31 => [(72454897,offer43),(10313622,offer44)]
  | 32 => [(59395800,offer45),(23372719,offer46)]
  | 33 => [(48296480,offer47),(34472039,offer48)]
  | 34 => [(6298614,offer49),(76469905,offer50)]
  | 35 => [(82756781,offer51),(11737,offer52)]
  | 36 => [(82768519,offer53)]
  | 37 => [(82768519,offer54)]
  | 38 => [(82768519,offer55)]
  | 39 => [(82768519,offer56)]
  | 40 => [(82768519,offer57)]
  | 41 => [(82768519,offer58)]
  | 42 => [(82768519,offer59)]
  | 43 => [(82768519,offer60)]
  | 44 => [(82768519,offer61)]
  | 45 => [(82768519,offer62)]
  | 46 => [(82768519,offer63)]
  | 47 => [(82768519,offer64)]
  | 48 => [(82768519,offer65)]
  | 49 => [(82768519,offer66)]
  | 50 => [(82768519,offer67)]
  | 51 => [(82768519,offer68)]
  | 52 => [(82768519,offer69)]
  | 53 => [(82768519,offer70)]
  | 54 => [(82768519,offer71)]
  | 55 => [(82768519,offer72)]
  | 56 => [(82768519,offer73)]
  | 57 => [(82768519,offer74)]
  | 58 => [(82768519,offer75)]
  | 59 => [(82768519,offer76)]
  | 60 => [(82768519,offer77)]
  | 61 => [(82768519,offer78)]
  | 62 => [(82768519,offer79)]
  | 63 => [(82768519,offer80)]
  | 64 => [(82768519,offer81)]
  | 65 => [(82768519,offer82)]
  | 66 => [(82768519,offer83)]
  | 67 => [(82768519,offer84)]
  | 68 => [(82768519,offer85)]
  | 69 => [(82768519,offer86)]
  | 70 => [(82768519,offer87)]
  | 71 => [(82768519,offer88)]
  | 72 => [(82768516,offer89),(3,offer90)]
  | 73 => [(82764541,offer91),(3978,offer92)]
  | 74 => [(6040,offer93),(82762479,offer94)]
  | 75 => [(14456,offer95),(82754062,offer96)]
  | 76 => [(82768519,offer97)]
  | 77 => [(82768519,offer98)]
  | 78 => [(82768519,offer99)]
  | 79 => [(82768519,offer99)]
  | 80 => [(82768519,offer99)]
  | 81 => [(82768519,offer99)]
  | 82 => [(82768519,offer99)]
  | 83 => [(82768519,offer99)]
  | 84 => [(82768519,offer99)]
  | 85 => [(82768519,offer99)]
  | 86 => [(82768519,offer99)]
  | 87 => [(82768519,offer99)]
  | 88 => [(82768519,offer99)]
  | 89 => [(82768519,offer99)]
  | 90 => [(82768519,offer99)]
  | 91 => [(82768519,offer99)]
  | 92 => [(82768519,offer99)]
  | 93 => [(82768519,offer99)]
  | 94 => [(82768519,offer99)]
  | 95 => [(82768519,offer99)]
  | _ => []
def cut1 : Cut := ⟨1,82768519,fun b => orders1 b.val⟩

end
end Frankl.Compact.Data
