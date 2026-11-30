module

public import Book
public import CompactData.Offers252

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders72 : ℕ → Bids
  | 72 => [(130778938,offer4039)]
  | 73 => [(130778938,offer4040)]
  | 74 => [(130778938,offer4041)]
  | 75 => [(130778938,offer4042)]
  | 76 => [(130778938,offer4043)]
  | 77 => [(130778938,offer4044)]
  | 78 => [(130777885,offer4045),(1053,offer4046)]
  | 79 => [(130777882,offer4045),(1056,offer4046)]
  | 80 => [(130777868,offer4045),(1070,offer4046)]
  | 81 => [(130777858,offer4045),(1080,offer4046)]
  | 82 => [(130777882,offer4045),(1056,offer4046)]
  | 83 => [(130777882,offer4045),(1056,offer4046)]
  | 84 => [(130777885,offer4045),(1053,offer4046)]
  | 85 => [(130777883,offer4045),(1055,offer4046)]
  | 86 => [(130777885,offer4045),(1053,offer4046)]
  | 87 => [(130777885,offer4045),(1053,offer4046)]
  | 88 => [(130777836,offer4045),(1102,offer4046)]
  | 89 => [(130777877,offer4045),(1061,offer4046)]
  | 90 => [(130777885,offer4045),(1053,offer4046)]
  | 91 => [(130777884,offer4045),(1054,offer4046)]
  | 92 => [(130777885,offer4045),(1053,offer4046)]
  | 93 => [(130777880,offer4045),(1058,offer4046)]
  | 94 => [(130777885,offer4045),(1053,offer4046)]
  | 95 => [(130777885,offer4045),(1053,offer4046)]
  | _ => []
def cut72 : Cut := ⟨72,130778938,fun b => orders72 b.val⟩

end
end Frankl.Compact.Data
