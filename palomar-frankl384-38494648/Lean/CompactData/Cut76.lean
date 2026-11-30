module

public import Book
public import CompactData.Offers254

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders76 : ℕ → Bids
  | 76 => [(66653077,offer4067)]
  | 77 => [(66653077,offer4068)]
  | 78 => [(66652626,offer4069),(451,offer4070)]
  | 79 => [(66652626,offer4069),(452,offer4070)]
  | 80 => [(66652626,offer4069),(451,offer4070)]
  | 81 => [(66652626,offer4069),(452,offer4070)]
  | 82 => [(66652626,offer4069),(452,offer4070)]
  | 83 => [(66652626,offer4069),(452,offer4070)]
  | 84 => [(66652626,offer4069),(451,offer4070)]
  | 85 => [(66652626,offer4069),(451,offer4070)]
  | 86 => [(66652626,offer4069),(451,offer4070)]
  | 87 => [(66652627,offer4069),(451,offer4070)]
  | 88 => [(66652625,offer4069),(453,offer4070)]
  | 89 => [(66652627,offer4069),(451,offer4070)]
  | 90 => [(66652626,offer4069),(451,offer4070)]
  | 91 => [(66652626,offer4069),(452,offer4070)]
  | 92 => [(66652626,offer4069),(451,offer4070)]
  | 93 => [(66652627,offer4069),(451,offer4070)]
  | 94 => [(66652626,offer4069),(451,offer4070)]
  | 95 => [(66652626,offer4069),(451,offer4070)]
  | _ => []
def cut76 : Cut := ⟨76,66653077,fun b => orders76 b.val⟩

end
end Frankl.Compact.Data
