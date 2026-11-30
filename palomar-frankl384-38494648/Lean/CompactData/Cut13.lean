module

public import Book
public import CompactData.Offers072
public import CompactData.Offers073
public import CompactData.Offers074
public import CompactData.Offers075
public import CompactData.Offers076
public import CompactData.Offers077

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders13 : ℕ → Bids
  | 13 => [(83607891,offer1158)]
  | 14 => [(463,offer1159),(83591335,offer1160),(14337,offer1161),(1755,offer1162)]
  | 15 => [(1855975,offer1163),(47723820,offer1164),(21990737,offer1165),(12037359,offer1166)]
  | 16 => [(67294034,offer1167),(16313856,offer1168)]
  | 17 => [(79010936,offer1169),(4596955,offer1170)]
  | 18 => [(83594032,offer1171),(13859,offer1172)]
  | 19 => [(83598255,offer1173),(9636,offer1174)]
  | 20 => [(83607891,offer1175)]
  | 21 => [(83607891,offer1176)]
  | 22 => [(83607891,offer1177)]
  | 23 => [(83607891,offer1178)]
  | 24 => [(83597478,offer1179),(10413,offer1180)]
  | 25 => [(83591539,offer1181),(16352,offer1182)]
  | 26 => [(67127168,offer1183),(16480723,offer1184)]
  | 27 => [(39370212,offer1185),(44237679,offer1186)]
  | 28 => [(64510394,offer1187),(19097497,offer1188)]
  | 29 => [(50240092,offer1189),(33367799,offer1190)]
  | 30 => [(56085650,offer1191),(27522241,offer1192)]
  | 31 => [(3541691,offer1193),(80066200,offer1194)]
  | 32 => [(282009,offer1195),(83325882,offer1196)]
  | 33 => [(4178096,offer1197),(79429795,offer1198)]
  | 34 => [(83607891,offer1199)]
  | 35 => [(83607891,offer1200)]
  | 36 => [(83607891,offer1201)]
  | 37 => [(83607891,offer1202)]
  | 38 => [(83607891,offer1203)]
  | 39 => [(83607891,offer1204)]
  | 40 => [(83607891,offer1205)]
  | 41 => [(83607891,offer1206)]
  | 42 => [(83607891,offer1207)]
  | 43 => [(83607891,offer1208)]
  | 44 => [(83607891,offer1209)]
  | 45 => [(83607891,offer1210)]
  | 46 => [(83607891,offer1211)]
  | 47 => [(83607891,offer1212)]
  | 48 => [(83607891,offer1213)]
  | 49 => [(83607891,offer1214)]
  | 50 => [(83607891,offer1215)]
  | 51 => [(83607891,offer1216)]
  | 52 => [(83607891,offer1217)]
  | 53 => [(83607891,offer1218)]
  | 54 => [(83607891,offer1219)]
  | 55 => [(83607891,offer1220)]
  | 56 => [(83607891,offer1221)]
  | 57 => [(83607891,offer1222)]
  | 58 => [(83607891,offer1223)]
  | 59 => [(83607891,offer1224)]
  | 60 => [(83607891,offer1225)]
  | 61 => [(83607891,offer1226)]
  | 62 => [(83607891,offer1227)]
  | 63 => [(83607891,offer1228)]
  | 64 => [(83607891,offer1229)]
  | 65 => [(83607891,offer1230)]
  | 66 => [(117,offer1231),(83607773,offer1232)]
  | 67 => [(114,offer1233),(83607776,offer1234)]
  | 68 => [(83607891,offer1235)]
  | 69 => [(83607891,offer1236)]
  | 70 => [(83607891,offer1237)]
  | 71 => [(83607891,offer1238)]
  | 72 => [(83607891,offer1239)]
  | 73 => [(83607891,offer1240)]
  | 74 => [(7294,offer1241),(83600597,offer1242)]
  | 75 => [(11587,offer1243),(83596304,offer1244)]
  | 76 => [(83607891,offer1245)]
  | 77 => [(83607891,offer1246)]
  | 78 => [(83607891,offer1247)]
  | 79 => [(83607891,offer1247)]
  | 80 => [(83607891,offer1247)]
  | 81 => [(83607891,offer1247)]
  | 82 => [(83607891,offer1247)]
  | 83 => [(83607891,offer1247)]
  | 84 => [(83607891,offer1247)]
  | 85 => [(83607891,offer1247)]
  | 86 => [(83607891,offer1247)]
  | 87 => [(83607891,offer1247)]
  | 88 => [(83607891,offer1247)]
  | 89 => [(83607891,offer1247)]
  | 90 => [(83607891,offer1247)]
  | 91 => [(83607891,offer1247)]
  | 92 => [(83607891,offer1247)]
  | 93 => [(83607891,offer1247)]
  | 94 => [(83607891,offer1247)]
  | 95 => [(83607891,offer1247)]
  | _ => []
def cut13 : Cut := ⟨13,83607891,fun b => orders13 b.val⟩

end
end Frankl.Compact.Data
