module

public import Book
public import CompactData.Offers229
public import CompactData.Offers230
public import CompactData.Offers231

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders52 : ℕ → Bids
  | 52 => [(141608392,offer3670)]
  | 53 => [(141608392,offer3671)]
  | 54 => [(141608392,offer3672)]
  | 55 => [(141608392,offer3673)]
  | 56 => [(141608392,offer3674)]
  | 57 => [(141608392,offer3675)]
  | 58 => [(141608392,offer3676)]
  | 59 => [(141608392,offer3677)]
  | 60 => [(141608392,offer3678)]
  | 61 => [(141608392,offer3679)]
  | 62 => [(141608392,offer3680)]
  | 63 => [(141608392,offer3681)]
  | 64 => [(141608392,offer3682)]
  | 65 => [(141608392,offer3683)]
  | 66 => [(141608392,offer3684)]
  | 67 => [(141608392,offer3685)]
  | 68 => [(141608392,offer3686)]
  | 69 => [(141608392,offer3687)]
  | 70 => [(141608392,offer3688)]
  | 71 => [(141608392,offer3689)]
  | 72 => [(141608392,offer3690)]
  | 73 => [(141608392,offer3691)]
  | 74 => [(141608392,offer3692)]
  | 75 => [(141608392,offer3693)]
  | 76 => [(141608392,offer3694)]
  | 77 => [(141608392,offer3695)]
  | 78 => [(3016,offer3696),(4388,offer3697),(141600988,offer3698)]
  | 79 => [(3014,offer3696),(4384,offer3697),(141600994,offer3698)]
  | 80 => [(3013,offer3696),(4387,offer3697),(141600992,offer3698)]
  | 81 => [(3014,offer3696),(4386,offer3697),(141600992,offer3698)]
  | 82 => [(3014,offer3696),(4386,offer3697),(141600992,offer3698)]
  | 83 => [(3014,offer3696),(4792,offer3697),(141600586,offer3698)]
  | 84 => [(3016,offer3696),(4795,offer3697),(141600581,offer3698)]
  | 85 => [(3014,offer3696),(4387,offer3697),(141600991,offer3698)]
  | 86 => [(4167,offer3697),(141604225,offer3698)]
  | 87 => [(4167,offer3697),(141604225,offer3698)]
  | 88 => [(4868,offer3697),(141603524,offer3698)]
  | 89 => [(4167,offer3697),(141604225,offer3698)]
  | 90 => [(4862,offer3697),(141603530,offer3698)]
  | 91 => [(4860,offer3697),(141603532,offer3698)]
  | 92 => [(4859,offer3697),(141603533,offer3698)]
  | 93 => [(4858,offer3697),(141603534,offer3698)]
  | 94 => [(4859,offer3697),(141603533,offer3698)]
  | 95 => [(4859,offer3697),(141603533,offer3698)]
  | _ => []
def cut52 : Cut := ⟨52,141608392,fun b => orders52 b.val⟩

end
end Frankl.Compact.Data
