module

public import Book
public import CompactData.Offers078
public import CompactData.Offers079
public import CompactData.Offers080
public import CompactData.Offers081
public import CompactData.Offers082
public import CompactData.Offers083
public import CompactData.Offers084

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders14 : ℕ → Bids
  | 14 => [(7995,offer1248),(471,offer1249),(85239088,offer1250),(16102,offer1251),(1750,offer1252)]
  | 15 => [(7575,offer1253),(9735341,offer1254),(2338906,offer1255),(24261852,offer1256),(48921733,offer1257)]
  | 16 => [(46551645,offer1258),(14052319,offer1259),(24661441,offer1260)]
  | 17 => [(41941059,offer1261),(13578292,offer1262),(29746055,offer1263)]
  | 18 => [(43171502,offer1264),(18243150,offer1265),(23850754,offer1266)]
  | 19 => [(6546,offer1267),(85248743,offer1268),(10117,offer1269)]
  | 20 => [(85265406,offer1270)]
  | 21 => [(85265406,offer1271)]
  | 22 => [(85255138,offer1272),(10268,offer1273)]
  | 23 => [(85253503,offer1274),(11902,offer1275)]
  | 24 => [(85254880,offer1276),(10526,offer1277)]
  | 25 => [(85248996,offer1278),(16410,offer1279)]
  | 26 => [(69628870,offer1280),(15636536,offer1281)]
  | 27 => [(44445116,offer1282),(40820289,offer1283)]
  | 28 => [(65252743,offer1284),(20012662,offer1285)]
  | 29 => [(4058,offer1286),(85261348,offer1287)]
  | 30 => [(56469095,offer1288),(28796311,offer1289)]
  | 31 => [(6355360,offer1290),(78910046,offer1291)]
  | 32 => [(359468,offer1292),(84905938,offer1293)]
  | 33 => [(6664059,offer1294),(78601347,offer1295)]
  | 34 => [(85265406,offer1296)]
  | 35 => [(85265406,offer1297)]
  | 36 => [(85265406,offer1298)]
  | 37 => [(85265406,offer1299)]
  | 38 => [(85265406,offer1300)]
  | 39 => [(85265406,offer1301)]
  | 40 => [(85265406,offer1302)]
  | 41 => [(85265406,offer1303)]
  | 42 => [(85265406,offer1304)]
  | 43 => [(85265406,offer1305)]
  | 44 => [(85265406,offer1306)]
  | 45 => [(85265406,offer1307)]
  | 46 => [(85265406,offer1308)]
  | 47 => [(85265406,offer1309)]
  | 48 => [(85265406,offer1310)]
  | 49 => [(85265406,offer1311)]
  | 50 => [(85265406,offer1312)]
  | 51 => [(85265406,offer1313)]
  | 52 => [(85265406,offer1314)]
  | 53 => [(85265406,offer1315)]
  | 54 => [(85265406,offer1316)]
  | 55 => [(85265406,offer1317)]
  | 56 => [(85265406,offer1318)]
  | 57 => [(85265406,offer1319)]
  | 58 => [(85265406,offer1320)]
  | 59 => [(85265406,offer1321)]
  | 60 => [(85265406,offer1322)]
  | 61 => [(85265406,offer1323)]
  | 62 => [(85265406,offer1324)]
  | 63 => [(85265406,offer1325)]
  | 64 => [(85265406,offer1326)]
  | 65 => [(85265406,offer1327)]
  | 66 => [(119,offer1328),(85265287,offer1329)]
  | 67 => [(116,offer1330),(85265290,offer1331)]
  | 68 => [(85265406,offer1332)]
  | 69 => [(85265406,offer1333)]
  | 70 => [(85265406,offer1334)]
  | 71 => [(85265406,offer1335)]
  | 72 => [(85265403,offer1336),(3,offer1337)]
  | 73 => [(85248793,offer1338),(16613,offer1339)]
  | 74 => [(7447,offer1340),(85257958,offer1341)]
  | 75 => [(11395,offer1342),(85254011,offer1343)]
  | 76 => [(85265406,offer1344)]
  | 77 => [(85265406,offer1345)]
  | 78 => [(85265406,offer1346)]
  | 79 => [(85265406,offer1346)]
  | 80 => [(85265406,offer1346)]
  | 81 => [(85265406,offer1346)]
  | 82 => [(85265406,offer1346)]
  | 83 => [(85265406,offer1346)]
  | 84 => [(85265406,offer1346)]
  | 85 => [(85265406,offer1346)]
  | 86 => [(85265406,offer1346)]
  | 87 => [(85265406,offer1346)]
  | 88 => [(85265406,offer1346)]
  | 89 => [(85265406,offer1346)]
  | 90 => [(85265406,offer1346)]
  | 91 => [(85265406,offer1346)]
  | 92 => [(85265406,offer1346)]
  | 93 => [(85265406,offer1346)]
  | 94 => [(85265406,offer1346)]
  | 95 => [(85265406,offer1346)]
  | _ => []
def cut14 : Cut := ⟨14,85265406,fun b => orders14 b.val⟩

end
end Frankl.Compact.Data
