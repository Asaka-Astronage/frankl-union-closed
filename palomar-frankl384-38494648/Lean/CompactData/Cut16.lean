module

public import Book
public import CompactData.Offers090
public import CompactData.Offers091
public import CompactData.Offers092
public import CompactData.Offers093
public import CompactData.Offers094
public import CompactData.Offers095
public import CompactData.Offers096

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders16 : ℕ → Bids
  | 16 => [(88696120,offer1441),(17216,offer1442),(13659,offer1443)]
  | 17 => [(80480562,offer1444),(8235637,offer1445),(10796,offer1446)]
  | 18 => [(63806513,offer1447),(24911058,offer1448),(9424,offer1449)]
  | 19 => [(52907670,offer1450),(35810585,offer1451),(8740,offer1452)]
  | 20 => [(70577973,offer1453),(18140059,offer1454),(8963,offer1455)]
  | 21 => [(67131710,offer1456),(21586053,offer1457),(9232,offer1458)]
  | 22 => [(61965109,offer1459),(18388304,offer1460),(8373582,offer1461)]
  | 23 => [(9716,offer1462),(88709851,offer1463),(7429,offer1464)]
  | 24 => [(7667,offer1465),(88712560,offer1466),(6768,offer1467)]
  | 25 => [(6918,offer1468),(88711377,offer1469),(8700,offer1470)]
  | 26 => [(73081812,offer1471),(15645183,offer1472)]
  | 27 => [(49848264,offer1473),(38878732,offer1474)]
  | 28 => [(68677156,offer1475),(20049839,offer1476)]
  | 29 => [(53284472,offer1477),(35442523,offer1478)]
  | 30 => [(60587897,offer1479),(28139098,offer1480)]
  | 31 => [(13393611,offer1481),(75333385,offer1482)]
  | 32 => [(2373784,offer1483),(86353211,offer1484)]
  | 33 => [(12449494,offer1485),(76277501,offer1486)]
  | 34 => [(88726995,offer1487)]
  | 35 => [(88726995,offer1488)]
  | 36 => [(88717350,offer1489),(9646,offer1490)]
  | 37 => [(8016,offer1491),(88718980,offer1492)]
  | 38 => [(88726995,offer1493)]
  | 39 => [(88726995,offer1494)]
  | 40 => [(88726995,offer1495)]
  | 41 => [(88726995,offer1496)]
  | 42 => [(88726995,offer1497)]
  | 43 => [(88726995,offer1498)]
  | 44 => [(3686,offer1499),(88723310,offer1500)]
  | 45 => [(8272,offer1501),(88718723,offer1502)]
  | 46 => [(17142,offer1503),(88709853,offer1504)]
  | 47 => [(11145,offer1505),(88715850,offer1506)]
  | 48 => [(88726995,offer1507)]
  | 49 => [(88726995,offer1508)]
  | 50 => [(88726995,offer1509)]
  | 51 => [(88726995,offer1510)]
  | 52 => [(88726995,offer1511)]
  | 53 => [(88726995,offer1512)]
  | 54 => [(88726995,offer1513)]
  | 55 => [(88726995,offer1514)]
  | 56 => [(88726995,offer1515)]
  | 57 => [(88726995,offer1516)]
  | 58 => [(88726995,offer1517)]
  | 59 => [(88726995,offer1518)]
  | 60 => [(88726995,offer1519)]
  | 61 => [(88726995,offer1520)]
  | 62 => [(88726995,offer1521)]
  | 63 => [(88726995,offer1522)]
  | 64 => [(88726995,offer1523)]
  | 65 => [(88726995,offer1524)]
  | 66 => [(88726995,offer1525)]
  | 67 => [(88726995,offer1526)]
  | 68 => [(119,offer1527),(88726877,offer1528)]
  | 69 => [(124,offer1529),(88726872,offer1530)]
  | 70 => [(88726995,offer1531)]
  | 71 => [(88726995,offer1532)]
  | 72 => [(88726993,offer1533),(3,offer1534)]
  | 73 => [(66930918,offer1535),(21796077,offer1536)]
  | 74 => [(7824,offer1537),(88719172,offer1538)]
  | 75 => [(11081,offer1539),(88715914,offer1540)]
  | 76 => [(88726995,offer1541)]
  | 77 => [(88726995,offer1542)]
  | 78 => [(88726995,offer1543)]
  | 79 => [(88726995,offer1543)]
  | 80 => [(88726995,offer1543)]
  | 81 => [(88726995,offer1543)]
  | 82 => [(88726995,offer1543)]
  | 83 => [(88726995,offer1543)]
  | 84 => [(88726995,offer1543)]
  | 85 => [(88726995,offer1543)]
  | 86 => [(88726995,offer1543)]
  | 87 => [(88726995,offer1543)]
  | 88 => [(88726995,offer1543)]
  | 89 => [(88726995,offer1543)]
  | 90 => [(88726995,offer1543)]
  | 91 => [(88726995,offer1543)]
  | 92 => [(88726995,offer1543)]
  | 93 => [(88726995,offer1543)]
  | 94 => [(88726995,offer1543)]
  | 95 => [(88726995,offer1543)]
  | _ => []
def cut16 : Cut := ⟨16,88726995,fun b => orders16 b.val⟩

end
end Frankl.Compact.Data
