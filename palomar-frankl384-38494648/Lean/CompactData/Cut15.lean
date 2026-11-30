module

public import Book
public import CompactData.Offers084
public import CompactData.Offers085
public import CompactData.Offers086
public import CompactData.Offers087
public import CompactData.Offers088
public import CompactData.Offers089
public import CompactData.Offers090

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders15 : ℕ → Bids
  | 15 => [(8011944,offer1347),(29852313,offer1348),(11421510,offer1349),(27696107,offer1350),(9993345,offer1351)]
  | 16 => [(54209029,offer1352),(17536687,offer1353),(15229502,offer1354)]
  | 17 => [(57774359,offer1355),(14912337,offer1356),(14288523,offer1357)]
  | 18 => [(51224994,offer1358),(23420994,offer1359),(12329231,offer1360)]
  | 19 => [(49067390,offer1361),(28559963,offer1362),(9347865,offer1363)]
  | 20 => [(86975218,offer1364)]
  | 21 => [(86975218,offer1365)]
  | 22 => [(86964662,offer1366),(10556,offer1367)]
  | 23 => [(86963050,offer1368),(12168,offer1369)]
  | 24 => [(86964587,offer1370),(10632,offer1371)]
  | 25 => [(86958778,offer1372),(16440,offer1373)]
  | 26 => [(66210650,offer1374),(20764569,offer1375)]
  | 27 => [(65298637,offer1376),(21676582,offer1377)]
  | 28 => [(64000086,offer1378),(22975133,offer1379)]
  | 29 => [(63789671,offer1380),(23185548,offer1381)]
  | 30 => [(54837249,offer1382),(32137970,offer1383)]
  | 31 => [(7061375,offer1384),(79913844,offer1385)]
  | 32 => [(421976,offer1386),(86553242,offer1387)]
  | 33 => [(7447343,offer1388),(79527875,offer1389)]
  | 34 => [(86975218,offer1390)]
  | 35 => [(86975218,offer1391)]
  | 36 => [(86975218,offer1392)]
  | 37 => [(86975218,offer1393)]
  | 38 => [(86975218,offer1394)]
  | 39 => [(86975218,offer1395)]
  | 40 => [(86975218,offer1396)]
  | 41 => [(86975218,offer1397)]
  | 42 => [(86975218,offer1398)]
  | 43 => [(86975218,offer1399)]
  | 44 => [(86975218,offer1400)]
  | 45 => [(86975218,offer1401)]
  | 46 => [(86975218,offer1402)]
  | 47 => [(86975218,offer1403)]
  | 48 => [(86975218,offer1404)]
  | 49 => [(86975218,offer1405)]
  | 50 => [(86975218,offer1406)]
  | 51 => [(86975218,offer1407)]
  | 52 => [(86975218,offer1408)]
  | 53 => [(86975218,offer1409)]
  | 54 => [(86975218,offer1410)]
  | 55 => [(86975218,offer1411)]
  | 56 => [(86975218,offer1412)]
  | 57 => [(86975218,offer1413)]
  | 58 => [(86975218,offer1414)]
  | 59 => [(86975218,offer1415)]
  | 60 => [(86975218,offer1416)]
  | 61 => [(86975218,offer1417)]
  | 62 => [(86975218,offer1418)]
  | 63 => [(86975218,offer1419)]
  | 64 => [(86975218,offer1420)]
  | 65 => [(86975218,offer1421)]
  | 66 => [(120,offer1422),(86975098,offer1423)]
  | 67 => [(117,offer1424),(86975102,offer1425)]
  | 68 => [(86975218,offer1426)]
  | 69 => [(86975218,offer1427)]
  | 70 => [(86975218,offer1428)]
  | 71 => [(86975218,offer1429)]
  | 72 => [(86975216,offer1430),(3,offer1431)]
  | 73 => [(80699112,offer1432),(6276107,offer1433)]
  | 74 => [(7611,offer1434),(86967608,offer1435)]
  | 75 => [(11202,offer1436),(86964017,offer1437)]
  | 76 => [(86975218,offer1438)]
  | 77 => [(86975218,offer1439)]
  | 78 => [(86975218,offer1440)]
  | 79 => [(86975218,offer1440)]
  | 80 => [(86975218,offer1440)]
  | 81 => [(86975218,offer1440)]
  | 82 => [(86975218,offer1440)]
  | 83 => [(86975218,offer1440)]
  | 84 => [(86975218,offer1440)]
  | 85 => [(86975218,offer1440)]
  | 86 => [(86975218,offer1440)]
  | 87 => [(86975218,offer1440)]
  | 88 => [(86975218,offer1440)]
  | 89 => [(86975218,offer1440)]
  | 90 => [(86975218,offer1440)]
  | 91 => [(86975218,offer1440)]
  | 92 => [(86975218,offer1440)]
  | 93 => [(86975218,offer1440)]
  | 94 => [(86975218,offer1440)]
  | 95 => [(86975218,offer1440)]
  | _ => []
def cut15 : Cut := ⟨15,86975218,fun b => orders15 b.val⟩

end
end Frankl.Compact.Data
