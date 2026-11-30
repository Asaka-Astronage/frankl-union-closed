module

public import Book
public import CompactData.Offers066
public import CompactData.Offers067
public import CompactData.Offers068
public import CompactData.Offers069
public import CompactData.Offers070
public import CompactData.Offers071
public import CompactData.Offers072

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders12 : ℕ → Bids
  | 12 => [(82000031,offer1067)]
  | 13 => [(82000031,offer1068)]
  | 14 => [(455,offer1069),(81984956,offer1070),(12861,offer1071),(1759,offer1072)]
  | 15 => [(16748,offer1073),(53169481,offer1074),(16193896,offer1075),(12619906,offer1076)]
  | 16 => [(67442815,offer1077),(14557216,offer1078)]
  | 17 => [(80412146,offer1079),(1587885,offer1080)]
  | 18 => [(81987266,offer1081),(12764,offer1082)]
  | 19 => [(81990873,offer1083),(9157,offer1084)]
  | 20 => [(82000031,offer1085)]
  | 21 => [(82000031,offer1086)]
  | 22 => [(82000031,offer1087)]
  | 23 => [(82000031,offer1088)]
  | 24 => [(81989778,offer1089),(10252,offer1090)]
  | 25 => [(81983864,offer1091),(16167,offer1092)]
  | 26 => [(66447343,offer1093),(15552688,offer1094)]
  | 27 => [(42880206,offer1095),(39119825,offer1096)]
  | 28 => [(63862383,offer1097),(18137648,offer1098)]
  | 29 => [(51634300,offer1099),(30365731,offer1100)]
  | 30 => [(55792622,offer1101),(26207409,offer1102)]
  | 31 => [(2184904,offer1103),(79815127,offer1104)]
  | 32 => [(231283,offer1105),(81768748,offer1106)]
  | 33 => [(2021020,offer1107),(79979011,offer1108)]
  | 34 => [(82000031,offer1109)]
  | 35 => [(82000031,offer1110)]
  | 36 => [(82000031,offer1111)]
  | 37 => [(82000031,offer1112)]
  | 38 => [(82000031,offer1113)]
  | 39 => [(82000031,offer1114)]
  | 40 => [(82000031,offer1115)]
  | 41 => [(82000031,offer1116)]
  | 42 => [(82000031,offer1117)]
  | 43 => [(82000031,offer1118)]
  | 44 => [(82000031,offer1119)]
  | 45 => [(82000031,offer1120)]
  | 46 => [(82000031,offer1121)]
  | 47 => [(82000031,offer1122)]
  | 48 => [(82000031,offer1123)]
  | 49 => [(82000031,offer1124)]
  | 50 => [(82000031,offer1125)]
  | 51 => [(82000031,offer1126)]
  | 52 => [(82000031,offer1127)]
  | 53 => [(82000031,offer1128)]
  | 54 => [(82000031,offer1129)]
  | 55 => [(82000031,offer1130)]
  | 56 => [(82000031,offer1131)]
  | 57 => [(82000031,offer1132)]
  | 58 => [(82000031,offer1133)]
  | 59 => [(82000031,offer1134)]
  | 60 => [(82000031,offer1135)]
  | 61 => [(82000031,offer1136)]
  | 62 => [(82000031,offer1137)]
  | 63 => [(82000031,offer1138)]
  | 64 => [(82000031,offer1139)]
  | 65 => [(82000031,offer1140)]
  | 66 => [(116,offer1141),(81999914,offer1142)]
  | 67 => [(113,offer1143),(81999917,offer1144)]
  | 68 => [(82000031,offer1145)]
  | 69 => [(82000031,offer1146)]
  | 70 => [(82000031,offer1147)]
  | 71 => [(82000031,offer1148)]
  | 72 => [(82000031,offer1149)]
  | 73 => [(82000031,offer1150)]
  | 74 => [(7148,offer1151),(81992883,offer1152)]
  | 75 => [(11784,offer1153),(81988246,offer1154)]
  | 76 => [(82000031,offer1155)]
  | 77 => [(82000031,offer1156)]
  | 78 => [(82000031,offer1157)]
  | 79 => [(82000031,offer1157)]
  | 80 => [(82000031,offer1157)]
  | 81 => [(82000031,offer1157)]
  | 82 => [(82000031,offer1157)]
  | 83 => [(82000031,offer1157)]
  | 84 => [(82000031,offer1157)]
  | 85 => [(82000031,offer1157)]
  | 86 => [(82000031,offer1157)]
  | 87 => [(82000031,offer1157)]
  | 88 => [(82000031,offer1157)]
  | 89 => [(82000031,offer1157)]
  | 90 => [(82000031,offer1157)]
  | 91 => [(82000031,offer1157)]
  | 92 => [(82000031,offer1157)]
  | 93 => [(82000031,offer1157)]
  | 94 => [(82000031,offer1157)]
  | 95 => [(82000031,offer1157)]
  | _ => []
def cut12 : Cut := ⟨12,82000031,fun b => orders12 b.val⟩

end
end Frankl.Compact.Data
