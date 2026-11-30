module

public import Book
public import CompactData.Offers061
public import CompactData.Offers062
public import CompactData.Offers063
public import CompactData.Offers064
public import CompactData.Offers065
public import CompactData.Offers066

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders11 : ℕ → Bids
  | 11 => [(80440615,offer977)]
  | 12 => [(80440615,offer978)]
  | 13 => [(80440615,offer979)]
  | 14 => [(80427247,offer980),(11608,offer981),(1760,offer982)]
  | 15 => [(4638831,offer983),(63240485,offer984),(12561299,offer985)]
  | 16 => [(64253005,offer986),(16187610,offer987)]
  | 17 => [(80419209,offer988),(21407,offer989)]
  | 18 => [(80440615,offer990)]
  | 19 => [(80440615,offer991)]
  | 20 => [(80440615,offer992)]
  | 21 => [(80440615,offer993)]
  | 22 => [(80440615,offer994)]
  | 23 => [(80440615,offer995)]
  | 24 => [(80430571,offer996),(10044,offer997)]
  | 25 => [(80424765,offer998),(15850,offer999)]
  | 26 => [(44891643,offer1000),(35548973,offer1001)]
  | 27 => [(51052378,offer1002),(29388237,offer1003)]
  | 28 => [(63635102,offer1004),(16805514,offer1005)]
  | 29 => [(54213188,offer1006),(26227427,offer1007)]
  | 30 => [(42220288,offer1008),(38220327,offer1009)]
  | 31 => [(601684,offer1010),(79838931,offer1011)]
  | 32 => [(198213,offer1012),(80242402,offer1013)]
  | 33 => [(1430334,offer1014),(79010281,offer1015)]
  | 34 => [(1712,offer1016),(80438904,offer1017)]
  | 35 => [(80435237,offer1018),(5378,offer1019)]
  | 36 => [(80440615,offer1020)]
  | 37 => [(80440615,offer1021)]
  | 38 => [(80440615,offer1022)]
  | 39 => [(80440615,offer1023)]
  | 40 => [(80440615,offer1024)]
  | 41 => [(80440615,offer1025)]
  | 42 => [(80440615,offer1026)]
  | 43 => [(80440615,offer1027)]
  | 44 => [(80440615,offer1028)]
  | 45 => [(80440615,offer1029)]
  | 46 => [(80440615,offer1030)]
  | 47 => [(80440615,offer1031)]
  | 48 => [(80440615,offer1032)]
  | 49 => [(80440615,offer1033)]
  | 50 => [(80440615,offer1034)]
  | 51 => [(80440615,offer1035)]
  | 52 => [(80440615,offer1036)]
  | 53 => [(80440615,offer1037)]
  | 54 => [(80440615,offer1038)]
  | 55 => [(80440615,offer1039)]
  | 56 => [(80440615,offer1040)]
  | 57 => [(80440615,offer1041)]
  | 58 => [(80440615,offer1042)]
  | 59 => [(80440615,offer1043)]
  | 60 => [(80440615,offer1044)]
  | 61 => [(80440615,offer1045)]
  | 62 => [(80440615,offer1046)]
  | 63 => [(80440615,offer1047)]
  | 64 => [(80440615,offer1048),(1,offer1049)]
  | 65 => [(121,offer1050),(80440494,offer1051)]
  | 66 => [(80440615,offer1052)]
  | 67 => [(80440615,offer1053)]
  | 68 => [(80440615,offer1054)]
  | 69 => [(80440615,offer1055)]
  | 70 => [(80440615,offer1056)]
  | 71 => [(80440615,offer1057)]
  | 72 => [(80440615,offer1058)]
  | 73 => [(80440615,offer1059)]
  | 74 => [(7012,offer1060),(80433603,offer1061)]
  | 75 => [(11984,offer1062),(80428631,offer1063)]
  | 76 => [(80440615,offer1064)]
  | 77 => [(80440615,offer1065)]
  | 78 => [(80440615,offer1066)]
  | 79 => [(80440615,offer1066)]
  | 80 => [(80440615,offer1066)]
  | 81 => [(80440615,offer1066)]
  | 82 => [(80440615,offer1066)]
  | 83 => [(80440615,offer1066)]
  | 84 => [(80440615,offer1066)]
  | 85 => [(80440615,offer1066)]
  | 86 => [(80440615,offer1066)]
  | 87 => [(80440615,offer1066)]
  | 88 => [(80440615,offer1066)]
  | 89 => [(80440615,offer1066)]
  | 90 => [(80440615,offer1066)]
  | 91 => [(80440615,offer1066)]
  | 92 => [(80440615,offer1066)]
  | 93 => [(80440615,offer1066)]
  | 94 => [(80440615,offer1066)]
  | 95 => [(80440615,offer1066)]
  | _ => []
def cut11 : Cut := ⟨11,80440615,fun b => orders11 b.val⟩

end
end Frankl.Compact.Data
