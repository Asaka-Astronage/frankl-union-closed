module

public import Book
public import CompactData.Offers250
public import CompactData.Offers251

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders69 : ℕ → Bids
  | 69 => [(189982349,offer4008)]
  | 70 => [(189982349,offer4009)]
  | 71 => [(189982349,offer4010)]
  | 72 => [(189982349,offer4011)]
  | 73 => [(189982349,offer4012)]
  | 74 => [(189982349,offer4013)]
  | 75 => [(189982349,offer4014)]
  | 76 => [(189982349,offer4015)]
  | 77 => [(189982349,offer4016)]
  | 78 => [(189712785,offer4017),(269563,offer4018)]
  | 79 => [(189769850,offer4017),(212499,offer4019)]
  | 80 => [(189334788,offer4017),(647561,offer4019)]
  | 81 => [(189298478,offer4017),(683871,offer4019)]
  | 82 => [(189781266,offer4017),(201083,offer4019)]
  | 83 => [(189767703,offer4017),(214645,offer4019)]
  | 84 => [(189805268,offer4017),(177081,offer4019)]
  | 85 => [(189758762,offer4017),(223586,offer4019)]
  | 86 => [(189735350,offer4017),(246999,offer4019)]
  | 87 => [(189734264,offer4017),(248085,offer4019)]
  | 88 => [(185561568,offer4017),(4420781,offer4019)]
  | 89 => [(189422460,offer4017),(559889,offer4019)]
  | 90 => [(189745034,offer4017),(237314,offer4019)]
  | 91 => [(189756849,offer4017),(225500,offer4019)]
  | 92 => [(189746970,offer4017),(235379,offer4019)]
  | 93 => [(189567357,offer4017),(414992,offer4019)]
  | 94 => [(189747331,offer4017),(235018,offer4019)]
  | 95 => [(189747031,offer4017),(235318,offer4019)]
  | _ => []
def cut69 : Cut := ⟨69,189982349,fun b => orders69 b.val⟩

end
end Frankl.Compact.Data
