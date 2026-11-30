module

public import Book
public import CompactData.Offers096
public import CompactData.Offers097
public import CompactData.Offers098
public import CompactData.Offers099
public import CompactData.Offers100
public import CompactData.Offers101
public import CompactData.Offers102

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders17 : ℕ → Bids
  | 17 => [(83805499,offer1544),(10693,offer1545),(7196,offer1546)]
  | 18 => [(83800907,offer1547),(15884,offer1548),(6597,offer1549)]
  | 19 => [(82359810,offer1550),(1457281,offer1551),(6297,offer1552)]
  | 20 => [(74890556,offer1553),(8926402,offer1554),(6430,offer1555)]
  | 21 => [(52757511,offer1556),(31059289,offer1557),(6589,offer1558)]
  | 22 => [(64765556,offer1559),(19048058,offer1560),(9775,offer1561)]
  | 23 => [(36810994,offer1562),(46999016,offer1563),(13378,offer1564)]
  | 24 => [(36553027,offer1565),(47253584,offer1566),(16778,offer1567)]
  | 25 => [(11044,offer1568),(83802555,offer1569),(9790,offer1570)]
  | 26 => [(72480749,offer1571),(11342640,offer1572)]
  | 27 => [(64379078,offer1573),(19444311,offer1574)]
  | 28 => [(60861045,offer1575),(22962343,offer1576)]
  | 29 => [(60223804,offer1577),(23599585,offer1578)]
  | 30 => [(3263,offer1579),(83820126,offer1580)]
  | 31 => [(25408453,offer1581),(58414936,offer1582)]
  | 32 => [(6875008,offer1583),(76948380,offer1584)]
  | 33 => [(13358350,offer1585),(70465038,offer1586)]
  | 34 => [(83823388,offer1587)]
  | 35 => [(83823388,offer1588)]
  | 36 => [(83816213,offer1589),(7175,offer1590)]
  | 37 => [(11064,offer1591),(83812325,offer1592)]
  | 38 => [(83823388,offer1593)]
  | 39 => [(83823388,offer1594)]
  | 40 => [(83823388,offer1595)]
  | 41 => [(83823388,offer1596)]
  | 42 => [(83823388,offer1597)]
  | 43 => [(83823388,offer1598)]
  | 44 => [(4159,offer1599),(83819229,offer1600)]
  | 45 => [(11322,offer1601),(83812066,offer1602)]
  | 46 => [(29199863,offer1603),(54623525,offer1604)]
  | 47 => [(18582,offer1605),(83804807,offer1606)]
  | 48 => [(83823388,offer1607)]
  | 49 => [(83823388,offer1608)]
  | 50 => [(83823388,offer1609)]
  | 51 => [(83823388,offer1610)]
  | 52 => [(83823388,offer1611)]
  | 53 => [(83823388,offer1612)]
  | 54 => [(83823388,offer1613)]
  | 55 => [(83823388,offer1614)]
  | 56 => [(83823388,offer1615)]
  | 57 => [(83823388,offer1616)]
  | 58 => [(83823388,offer1617)]
  | 59 => [(83823388,offer1618)]
  | 60 => [(83823388,offer1619)]
  | 61 => [(83823388,offer1620)]
  | 62 => [(83823388,offer1621)]
  | 63 => [(83823388,offer1622)]
  | 64 => [(83823388,offer1623)]
  | 65 => [(83823388,offer1624)]
  | 66 => [(83823388,offer1625)]
  | 67 => [(83823388,offer1626)]
  | 68 => [(120,offer1627),(83823268,offer1628)]
  | 69 => [(125,offer1629),(83823263,offer1630)]
  | 70 => [(83823388,offer1631)]
  | 71 => [(83823388,offer1632)]
  | 72 => [(83823386,offer1633),(3,offer1634)]
  | 73 => [(38645072,offer1635),(45178316,offer1636)]
  | 74 => [(7998,offer1637),(83815390,offer1638)]
  | 75 => [(10874,offer1639),(83812515,offer1640)]
  | 76 => [(83823388,offer1641)]
  | 77 => [(83823388,offer1642)]
  | 78 => [(83823388,offer1643)]
  | 79 => [(83823388,offer1643)]
  | 80 => [(83823388,offer1643)]
  | 81 => [(83823388,offer1643)]
  | 82 => [(83823388,offer1643)]
  | 83 => [(83823388,offer1643)]
  | 84 => [(83823388,offer1643)]
  | 85 => [(83823388,offer1643)]
  | 86 => [(83823388,offer1643)]
  | 87 => [(83823388,offer1643)]
  | 88 => [(83823388,offer1643)]
  | 89 => [(83823388,offer1643)]
  | 90 => [(83823388,offer1643)]
  | 91 => [(83823388,offer1643)]
  | 92 => [(83823388,offer1643)]
  | 93 => [(83823388,offer1643)]
  | 94 => [(83823388,offer1643)]
  | 95 => [(83823388,offer1643)]
  | _ => []
def cut17 : Cut := ⟨17,83823388,fun b => orders17 b.val⟩

end
end Frankl.Compact.Data
