module

public import Book
public import CompactData.Offers049
public import CompactData.Offers050
public import CompactData.Offers051
public import CompactData.Offers052
public import CompactData.Offers053
public import CompactData.Offers054
public import CompactData.Offers055

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders9 : ℕ → Bids
  | 9 => [(77457376,offer791)]
  | 10 => [(77457376,offer792)]
  | 11 => [(77457376,offer793)]
  | 12 => [(77457376,offer794)]
  | 13 => [(77457376,offer795)]
  | 14 => [(77445777,offer796),(9842,offer797),(1757,offer798)]
  | 15 => [(49124072,offer799),(16860175,offer800),(11473129,offer801)]
  | 16 => [(68521789,offer802),(8935587,offer803)]
  | 17 => [(73399205,offer804),(4058171,offer805)]
  | 18 => [(77457376,offer806)]
  | 19 => [(77457376,offer807)]
  | 20 => [(77457376,offer808)]
  | 21 => [(77457376,offer809)]
  | 22 => [(77457376,offer810)]
  | 23 => [(77457376,offer811)]
  | 24 => [(77447620,offer812),(9756,offer813)]
  | 25 => [(72935581,offer814),(4521795,offer815)]
  | 26 => [(58656143,offer816),(18801233,offer817)]
  | 27 => [(59357620,offer818),(18099755,offer819)]
  | 28 => [(45322653,offer820),(32134723,offer821)]
  | 29 => [(56223866,offer822),(21233510,offer823)]
  | 30 => [(47992362,offer824),(29465014,offer825)]
  | 31 => [(1238045,offer826),(76219330,offer827)]
  | 32 => [(151968,offer828),(77305407,offer829)]
  | 33 => [(382627,offer830),(77074749,offer831)]
  | 34 => [(1461,offer832),(1387759,offer833),(76068155,offer834)]
  | 35 => [(77442943,offer835),(8600,offer836),(5833,offer837)]
  | 36 => [(77457376,offer838)]
  | 37 => [(77457376,offer839)]
  | 38 => [(77457376,offer840)]
  | 39 => [(77457376,offer841)]
  | 40 => [(77457376,offer842)]
  | 41 => [(77457376,offer843)]
  | 42 => [(77457376,offer844)]
  | 43 => [(77457376,offer845)]
  | 44 => [(77457376,offer846)]
  | 45 => [(77457376,offer847)]
  | 46 => [(77457376,offer848)]
  | 47 => [(77457376,offer849)]
  | 48 => [(77457376,offer850)]
  | 49 => [(77457376,offer851)]
  | 50 => [(77457376,offer852)]
  | 51 => [(77457376,offer853)]
  | 52 => [(77457376,offer854)]
  | 53 => [(77457376,offer855)]
  | 54 => [(77457376,offer856)]
  | 55 => [(77457376,offer857)]
  | 56 => [(77457376,offer858)]
  | 57 => [(77457376,offer859)]
  | 58 => [(77457376,offer860)]
  | 59 => [(77457376,offer861)]
  | 60 => [(77457376,offer862)]
  | 61 => [(77457376,offer863)]
  | 62 => [(77457376,offer864)]
  | 63 => [(77457376,offer865)]
  | 64 => [(77457375,offer866),(1,offer867)]
  | 65 => [(119,offer868),(77457257,offer869)]
  | 66 => [(77457376,offer870)]
  | 67 => [(77457376,offer871)]
  | 68 => [(77457376,offer872)]
  | 69 => [(77457376,offer873)]
  | 70 => [(77457376,offer874)]
  | 71 => [(77457376,offer875)]
  | 72 => [(77457376,offer876)]
  | 73 => [(77457376,offer877)]
  | 74 => [(6760,offer878),(77450616,offer879)]
  | 75 => [(12391,offer880),(77444985,offer881)]
  | 76 => [(77457376,offer882)]
  | 77 => [(77457376,offer883)]
  | 78 => [(77457376,offer884)]
  | 79 => [(77457376,offer884)]
  | 80 => [(77457376,offer884)]
  | 81 => [(77457376,offer884)]
  | 82 => [(77457376,offer884)]
  | 83 => [(77457376,offer884)]
  | 84 => [(77457376,offer884)]
  | 85 => [(77457376,offer884)]
  | 86 => [(77457376,offer884)]
  | 87 => [(77457376,offer884)]
  | 88 => [(77457376,offer884)]
  | 89 => [(77457376,offer884)]
  | 90 => [(77457376,offer884)]
  | 91 => [(77457376,offer884)]
  | 92 => [(77457376,offer884)]
  | 93 => [(77457376,offer884)]
  | 94 => [(77457376,offer884)]
  | 95 => [(77457376,offer884)]
  | _ => []
def cut9 : Cut := ⟨9,77457376,fun b => orders9 b.val⟩

end
end Frankl.Compact.Data
