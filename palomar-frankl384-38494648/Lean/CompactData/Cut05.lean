module

public import Book
public import CompactData.Offers024
public import CompactData.Offers025
public import CompactData.Offers026
public import CompactData.Offers027
public import CompactData.Offers028
public import CompactData.Offers029
public import CompactData.Offers030

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders5 : ℕ → Bids
  | 5 => [(72295348,offer394)]
  | 6 => [(72295348,offer395)]
  | 7 => [(72295348,offer396)]
  | 8 => [(72295348,offer397)]
  | 9 => [(72295348,offer398)]
  | 10 => [(72295348,offer399)]
  | 11 => [(72295348,offer400)]
  | 12 => [(72295348,offer401)]
  | 13 => [(72295348,offer402)]
  | 14 => [(72288828,offer403),(4811,offer404),(1709,offer405)]
  | 15 => [(63870590,offer406),(130489,offer407),(8294269,offer408)]
  | 16 => [(72286931,offer409),(8417,offer410)]
  | 17 => [(72289155,offer411),(6193,offer412)]
  | 18 => [(72290245,offer413),(5104,offer414)]
  | 19 => [(72290848,offer415),(4501,offer416)]
  | 20 => [(72295348,offer417)]
  | 21 => [(72295348,offer418)]
  | 22 => [(72290409,offer419),(4940,offer420)]
  | 23 => [(72289872,offer421),(5476,offer422)]
  | 24 => [(72289990,offer423),(5358,offer424)]
  | 25 => [(72288501,offer425),(6847,offer426)]
  | 26 => [(72282715,offer427),(12634,offer428)]
  | 27 => [(68060278,offer429),(4235070,offer430)]
  | 28 => [(49074598,offer431),(23220750,offer432)]
  | 29 => [(5336,offer433),(72290012,offer434)]
  | 30 => [(57278867,offer435),(15016481,offer436)]
  | 31 => [(65122991,offer437),(7172357,offer438)]
  | 32 => [(57923556,offer439),(14371792,offer440)]
  | 33 => [(49192632,offer441),(23102717,offer442)]
  | 34 => [(1238,offer443),(4745123,offer444),(67548988,offer445)]
  | 35 => [(4854800,offer446),(67426290,offer447),(14258,offer448)]
  | 36 => [(72295348,offer449)]
  | 37 => [(72295348,offer450)]
  | 38 => [(72295348,offer451)]
  | 39 => [(72295348,offer452)]
  | 40 => [(72295348,offer453)]
  | 41 => [(72295348,offer454)]
  | 42 => [(72295348,offer455)]
  | 43 => [(72295348,offer456)]
  | 44 => [(72295348,offer457)]
  | 45 => [(72295348,offer458)]
  | 46 => [(72295348,offer459)]
  | 47 => [(72295348,offer460)]
  | 48 => [(72295348,offer461)]
  | 49 => [(72295348,offer462)]
  | 50 => [(72295348,offer463)]
  | 51 => [(72295348,offer464)]
  | 52 => [(72295348,offer465)]
  | 53 => [(72295348,offer466)]
  | 54 => [(72295348,offer467)]
  | 55 => [(72295348,offer468)]
  | 56 => [(72295348,offer469)]
  | 57 => [(72295348,offer470)]
  | 58 => [(72295348,offer471)]
  | 59 => [(72295348,offer472)]
  | 60 => [(72295348,offer473)]
  | 61 => [(72295348,offer474)]
  | 62 => [(72295348,offer475)]
  | 63 => [(72295348,offer476)]
  | 64 => [(72295348,offer477)]
  | 65 => [(72295348,offer478)]
  | 66 => [(72295348,offer479)]
  | 67 => [(72295348,offer480)]
  | 68 => [(72295348,offer481)]
  | 69 => [(72295348,offer482)]
  | 70 => [(72295348,offer483)]
  | 71 => [(72295348,offer484)]
  | 72 => [(72295348,offer485)]
  | 73 => [(72295348,offer486)]
  | 74 => [(6398,offer487),(72288951,offer488)]
  | 75 => [(13482,offer489),(72281866,offer490)]
  | 76 => [(72295348,offer491)]
  | 77 => [(72295348,offer492)]
  | 78 => [(72295348,offer493)]
  | 79 => [(72295348,offer494)]
  | 80 => [(72295348,offer494)]
  | 81 => [(72295348,offer494)]
  | 82 => [(72295348,offer494)]
  | 83 => [(72295348,offer494)]
  | 84 => [(72295348,offer494)]
  | 85 => [(72295348,offer494)]
  | 86 => [(72295348,offer494)]
  | 87 => [(72295348,offer494)]
  | 88 => [(72295348,offer494)]
  | 89 => [(72295348,offer494)]
  | 90 => [(72295348,offer494)]
  | 91 => [(72295348,offer494)]
  | 92 => [(72295348,offer494)]
  | 93 => [(72295348,offer494)]
  | 94 => [(72295348,offer494)]
  | 95 => [(72295348,offer494)]
  | _ => []
def cut5 : Cut := ⟨5,72295348,fun b => orders5 b.val⟩

end
end Frankl.Compact.Data
