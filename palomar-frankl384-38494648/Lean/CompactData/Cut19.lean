module

public import Book
public import CompactData.Offers108
public import CompactData.Offers109
public import CompactData.Offers110
public import CompactData.Offers111
public import CompactData.Offers112
public import CompactData.Offers113
public import CompactData.Offers114

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders19 : ℕ → Bids
  | 19 => [(87393761,offer1739),(6085,offer1740)]
  | 20 => [(87392453,offer1741),(7394,offer1742)]
  | 21 => [(87389935,offer1743),(9912,offer1744)]
  | 22 => [(87388994,offer1745),(10853,offer1746)]
  | 23 => [(87385853,offer1747),(13994,offer1748)]
  | 24 => [(86227738,offer1749),(1166458,offer1750),(5651,offer1751)]
  | 25 => [(67510262,offer1752),(19881795,offer1753),(7790,offer1754)]
  | 26 => [(60610044,offer1755),(26773442,offer1756),(16361,offer1757)]
  | 27 => [(19675285,offer1758),(48115808,offer1759),(19608754,offer1760)]
  | 28 => [(10734799,offer1761),(63066077,offer1762),(13598972,offer1763)]
  | 29 => [(5072,offer1764),(5559,offer1765),(87389216,offer1766)]
  | 30 => [(3448,offer1767),(87396399,offer1768)]
  | 31 => [(35924883,offer1769),(51474964,offer1770)]
  | 32 => [(24976708,offer1771),(62423138,offer1772)]
  | 33 => [(23708324,offer1773),(63691523,offer1774)]
  | 34 => [(87399847,offer1775)]
  | 35 => [(87399847,offer1776)]
  | 36 => [(87395110,offer1777),(4736,offer1778)]
  | 37 => [(6997487,offer1779),(80402360,offer1780)]
  | 38 => [(87399847,offer1781)]
  | 39 => [(87399847,offer1782)]
  | 40 => [(87399847,offer1783)]
  | 41 => [(87399847,offer1784)]
  | 42 => [(87399847,offer1785)]
  | 43 => [(87399847,offer1786)]
  | 44 => [(5569,offer1787),(87394278,offer1788)]
  | 45 => [(29581615,offer1789),(57818232,offer1790)]
  | 46 => [(86962432,offer1791),(437415,offer1792)]
  | 47 => [(58740550,offer1793),(28659297,offer1794)]
  | 48 => [(87399847,offer1795)]
  | 49 => [(87399847,offer1796)]
  | 50 => [(87399847,offer1797)]
  | 51 => [(87399847,offer1798)]
  | 52 => [(87399847,offer1799)]
  | 53 => [(87399847,offer1800)]
  | 54 => [(87399847,offer1801)]
  | 55 => [(87399847,offer1802)]
  | 56 => [(87399847,offer1803)]
  | 57 => [(87399847,offer1804)]
  | 58 => [(87399847,offer1805)]
  | 59 => [(87399847,offer1806)]
  | 60 => [(87399847,offer1807)]
  | 61 => [(87399847,offer1808)]
  | 62 => [(87399847,offer1809)]
  | 63 => [(87399847,offer1810)]
  | 64 => [(87399847,offer1811)]
  | 65 => [(87399847,offer1812)]
  | 66 => [(87399847,offer1813)]
  | 67 => [(87399847,offer1814)]
  | 68 => [(123,offer1815),(87399724,offer1816)]
  | 69 => [(129,offer1817),(87399718,offer1818)]
  | 70 => [(87399847,offer1819)]
  | 71 => [(87399847,offer1820)]
  | 72 => [(87399844,offer1821),(3,offer1822)]
  | 73 => [(8092120,offer1823),(79307727,offer1824)]
  | 74 => [(8418,offer1825),(87391429,offer1826)]
  | 75 => [(10515,offer1827),(87389332,offer1828)]
  | 76 => [(87399847,offer1829)]
  | 77 => [(87399847,offer1830)]
  | 78 => [(87399847,offer1831)]
  | 79 => [(87399847,offer1831)]
  | 80 => [(87399847,offer1831)]
  | 81 => [(87399847,offer1831)]
  | 82 => [(87399847,offer1831)]
  | 83 => [(87399847,offer1831)]
  | 84 => [(87399847,offer1831)]
  | 85 => [(87399847,offer1831)]
  | 86 => [(87399847,offer1831)]
  | 87 => [(87399847,offer1831)]
  | 88 => [(87399847,offer1831)]
  | 89 => [(87399847,offer1831)]
  | 90 => [(87399847,offer1831)]
  | 91 => [(87399847,offer1831)]
  | 92 => [(87399847,offer1831)]
  | 93 => [(87399847,offer1831)]
  | 94 => [(87399847,offer1831)]
  | 95 => [(87399847,offer1831)]
  | _ => []
def cut19 : Cut := ⟨19,87399847,fun b => orders19 b.val⟩

end
end Frankl.Compact.Data
