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

def orders77 : ℕ → Bids
  | 77 => [(49763220,offer4071)]
  | 78 => [(49762765,offer4072),(456,offer4073)]
  | 79 => [(49762764,offer4072),(456,offer4073)]
  | 80 => [(49762765,offer4072),(456,offer4073)]
  | 81 => [(49762764,offer4072),(456,offer4073)]
  | 82 => [(49762764,offer4072),(456,offer4073)]
  | 83 => [(49762764,offer4072),(456,offer4073)]
  | 84 => [(49762765,offer4072),(456,offer4073)]
  | 85 => [(49762765,offer4072),(456,offer4073)]
  | 86 => [(49762765,offer4072),(455,offer4073)]
  | 87 => [(49762765,offer4072),(455,offer4073)]
  | 88 => [(49762763,offer4072),(457,offer4073)]
  | 89 => [(49762765,offer4072),(455,offer4073)]
  | 90 => [(49762765,offer4072),(456,offer4073)]
  | 91 => [(49762764,offer4072),(456,offer4073)]
  | 92 => [(49762765,offer4072),(456,offer4073)]
  | 93 => [(49762765,offer4072),(455,offer4073)]
  | 94 => [(49762765,offer4072),(456,offer4073)]
  | 95 => [(49762765,offer4072),(456,offer4073)]
  | _ => []
def cut77 : Cut := ⟨77,49763220,fun b => orders77 b.val⟩

end
end Frankl.Compact.Data
