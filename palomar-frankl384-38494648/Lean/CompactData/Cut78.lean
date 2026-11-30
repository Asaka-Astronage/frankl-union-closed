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

def orders78 : ℕ → Bids
  | 78 => [(299,offer4074),(263,offer4075),(26612256,offer4076),(1966,offer4077)]
  | 79 => [(299,offer4078),(262,offer4075),(26612257,offer4079),(1966,offer4077)]
  | 80 => [(300,offer4078),(263,offer4075),(26612255,offer4079),(1965,offer4077)]
  | 81 => [(301,offer4078),(264,offer4075),(26612255,offer4079),(1964,offer4077)]
  | 82 => [(299,offer4078),(262,offer4075),(26612257,offer4079),(1966,offer4077)]
  | 83 => [(297,offer4078),(261,offer4075),(26612319,offer4079),(1906,offer4077)]
  | 84 => [(297,offer4078),(261,offer4075),(26612325,offer4079),(1900,offer4077)]
  | 85 => [(299,offer4078),(263,offer4075),(26612258,offer4079),(1964,offer4077)]
  | 86 => [(300,offer4078),(263,offer4075),(26612208,offer4079),(2012,offer4077)]
  | 87 => [(300,offer4078),(263,offer4075),(26612208,offer4079),(2012,offer4077)]
  | 88 => [(301,offer4078),(264,offer4075),(26612335,offer4079),(1885,offer4077)]
  | 89 => [(301,offer4078),(264,offer4075),(26612208,offer4079),(2011,offer4077)]
  | 90 => [(297,offer4078),(261,offer4075),(26612336,offer4079),(1889,offer4077)]
  | 91 => [(297,offer4078),(261,offer4075),(26612335,offer4079),(1890,offer4077)]
  | 92 => [(297,offer4078),(261,offer4075),(26612336,offer4079),(1890,offer4077)]
  | 93 => [(298,offer4078),(262,offer4075),(26612334,offer4079),(1891,offer4077)]
  | 94 => [(297,offer4078),(261,offer4075),(26612336,offer4079),(1890,offer4077)]
  | 95 => [(297,offer4078),(261,offer4075),(26612336,offer4079),(1889,offer4077)]
  | _ => []
def cut78 : Cut := ⟨78,26614784,fun b => orders78 b.val⟩

end
end Frankl.Compact.Data
