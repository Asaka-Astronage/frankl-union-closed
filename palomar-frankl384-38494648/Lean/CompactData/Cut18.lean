module

public import Book
public import CompactData.Offers102
public import CompactData.Offers103
public import CompactData.Offers104
public import CompactData.Offers105
public import CompactData.Offers106
public import CompactData.Offers107
public import CompactData.Offers108

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders18 : ℕ → Bids
  | 18 => [(85574627,offer1644),(7773,offer1645)]
  | 19 => [(85572327,offer1646),(10073,offer1647)]
  | 20 => [(85568446,offer1648),(13954,offer1649)]
  | 21 => [(84463396,offer1650),(1119004,offer1651)]
  | 22 => [(76944462,offer1652),(8637938,offer1653)]
  | 23 => [(71566948,offer1654),(14015452,offer1655)]
  | 24 => [(43237341,offer1656),(42336646,offer1657),(8413,offer1658)]
  | 25 => [(44158789,offer1659),(41409500,offer1660),(14112,offer1661)]
  | 26 => [(21743,offer1662),(85540479,offer1663),(20177,offer1664)]
  | 27 => [(17522,offer1665),(70226117,offer1666),(15338761,offer1667)]
  | 28 => [(20804,offer1668),(71359925,offer1669),(14201671,offer1670)]
  | 29 => [(15282,offer1671),(57695435,offer1672),(27871683,offer1673)]
  | 30 => [(3359,offer1674),(85579041,offer1675)]
  | 31 => [(85569815,offer1676),(12585,offer1677)]
  | 32 => [(13676937,offer1678),(71905463,offer1679)]
  | 33 => [(27890192,offer1680),(57692208,offer1681)]
  | 34 => [(85582400,offer1682)]
  | 35 => [(85582400,offer1683)]
  | 36 => [(85576689,offer1684),(5711,offer1685)]
  | 37 => [(17894,offer1686),(85564506,offer1687)]
  | 38 => [(85582400,offer1688)]
  | 39 => [(85582400,offer1689)]
  | 40 => [(85582400,offer1690)]
  | 41 => [(85582400,offer1691)]
  | 42 => [(85582400,offer1692)]
  | 43 => [(85582400,offer1693)]
  | 44 => [(4762,offer1694),(85577638,offer1695)]
  | 45 => [(17806,offer1696),(85564594,offer1697)]
  | 46 => [(45491805,offer1698),(40090595,offer1699)]
  | 47 => [(32260813,offer1700),(53321587,offer1701)]
  | 48 => [(85582400,offer1702)]
  | 49 => [(85582400,offer1703)]
  | 50 => [(85582400,offer1704)]
  | 51 => [(85582400,offer1705)]
  | 52 => [(85582400,offer1706)]
  | 53 => [(85582400,offer1707)]
  | 54 => [(85582400,offer1708)]
  | 55 => [(85582400,offer1709)]
  | 56 => [(85582400,offer1710)]
  | 57 => [(85582400,offer1711)]
  | 58 => [(85582400,offer1712)]
  | 59 => [(85582400,offer1713)]
  | 60 => [(85582400,offer1714)]
  | 61 => [(85582400,offer1715)]
  | 62 => [(85582400,offer1716)]
  | 63 => [(85582400,offer1717)]
  | 64 => [(85582400,offer1718)]
  | 65 => [(85582400,offer1719)]
  | 66 => [(85582400,offer1720)]
  | 67 => [(85582400,offer1721)]
  | 68 => [(121,offer1722),(85582279,offer1723)]
  | 69 => [(127,offer1724),(85582273,offer1725)]
  | 70 => [(85582400,offer1726)]
  | 71 => [(85582400,offer1727)]
  | 72 => [(85582397,offer1728),(3,offer1729)]
  | 73 => [(8903635,offer1730),(76678765,offer1731)]
  | 74 => [(8203,offer1732),(85574197,offer1733)]
  | 75 => [(10694,offer1734),(85571706,offer1735)]
  | 76 => [(85582400,offer1736)]
  | 77 => [(85582400,offer1737)]
  | 78 => [(85582400,offer1738)]
  | 79 => [(85582400,offer1738)]
  | 80 => [(85582400,offer1738)]
  | 81 => [(85582400,offer1738)]
  | 82 => [(85582400,offer1738)]
  | 83 => [(85582400,offer1738)]
  | 84 => [(85582400,offer1738)]
  | 85 => [(85582400,offer1738)]
  | 86 => [(85582400,offer1738)]
  | 87 => [(85582400,offer1738)]
  | 88 => [(85582400,offer1738)]
  | 89 => [(85582400,offer1738)]
  | 90 => [(85582400,offer1738)]
  | 91 => [(85582400,offer1738)]
  | 92 => [(85582400,offer1738)]
  | 93 => [(85582400,offer1738)]
  | 94 => [(85582400,offer1738)]
  | 95 => [(85582400,offer1738)]
  | _ => []
def cut18 : Cut := ⟨18,85582400,fun b => orders18 b.val⟩

end
end Frankl.Compact.Data
