module

public import Book
public import CompactData.Offers225
public import CompactData.Offers226
public import CompactData.Offers227

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders50 : ℕ → Bids
  | 50 => [(165718414,offer3608)]
  | 51 => [(165718414,offer3609)]
  | 52 => [(165718414,offer3610)]
  | 53 => [(165718414,offer3611)]
  | 54 => [(165718414,offer3612)]
  | 55 => [(165718414,offer3613)]
  | 56 => [(165718414,offer3614)]
  | 57 => [(165718414,offer3615)]
  | 58 => [(165718414,offer3616)]
  | 59 => [(165718414,offer3617)]
  | 60 => [(165718414,offer3618)]
  | 61 => [(165718414,offer3619)]
  | 62 => [(165718414,offer3620)]
  | 63 => [(165718414,offer3621)]
  | 64 => [(165718414,offer3622)]
  | 65 => [(165718414,offer3623)]
  | 66 => [(165718414,offer3624)]
  | 67 => [(165718414,offer3625)]
  | 68 => [(165718414,offer3626)]
  | 69 => [(165718414,offer3627)]
  | 70 => [(165718414,offer3628)]
  | 71 => [(165718414,offer3629)]
  | 72 => [(165718414,offer3630)]
  | 73 => [(165718414,offer3631)]
  | 74 => [(165718414,offer3632)]
  | 75 => [(165718414,offer3633)]
  | 76 => [(165718414,offer3634)]
  | 77 => [(165718414,offer3635)]
  | 78 => [(4667,offer3636),(6968,offer3637),(165706778,offer3638)]
  | 79 => [(4663,offer3636),(6958,offer3637),(165706793,offer3638)]
  | 80 => [(4660,offer3636),(6965,offer3637),(165706789,offer3638)]
  | 81 => [(4663,offer3636),(6962,offer3637),(165706789,offer3638)]
  | 82 => [(4662,offer3636),(6963,offer3637),(165706789,offer3638)]
  | 83 => [(4663,offer3636),(8090,offer3637),(165705661,offer3638)]
  | 84 => [(4666,offer3636),(8095,offer3637),(165705653,offer3638)]
  | 85 => [(4662,offer3636),(6965,offer3637),(165706787,offer3638)]
  | 86 => [(4681,offer3636),(6422,offer3637),(165707310,offer3638)]
  | 87 => [(4681,offer3636),(6422,offer3637),(165707310,offer3638)]
  | 88 => [(4692,offer3636),(8287,offer3637),(165705435,offer3638)]
  | 89 => [(4681,offer3636),(6423,offer3637),(165707310,offer3638)]
  | 90 => [(4689,offer3636),(8274,offer3637),(165705450,offer3638)]
  | 91 => [(4689,offer3636),(8267,offer3637),(165705457,offer3638)]
  | 92 => [(4689,offer3636),(8266,offer3637),(165705459,offer3638)]
  | 93 => [(4688,offer3636),(8264,offer3637),(165705462,offer3638)]
  | 94 => [(4689,offer3636),(8264,offer3637),(165705460,offer3638)]
  | 95 => [(4689,offer3636),(8266,offer3637),(165705458,offer3638)]
  | _ => []
def cut50 : Cut := ⟨50,165718414,fun b => orders50 b.val⟩

end
end Frankl.Compact.Data
