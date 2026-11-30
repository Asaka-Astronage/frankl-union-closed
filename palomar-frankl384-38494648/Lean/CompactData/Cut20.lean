module

public import Book
public import CompactData.Offers114
public import CompactData.Offers115
public import CompactData.Offers116
public import CompactData.Offers117
public import CompactData.Offers118
public import CompactData.Offers119

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders20 : ℕ → Bids
  | 20 => [(89277512,offer1832)]
  | 21 => [(89277512,offer1833)]
  | 22 => [(89270988,offer1834),(6524,offer1835)]
  | 23 => [(89269881,offer1836),(7631,offer1837)]
  | 24 => [(89267165,offer1838),(10347,offer1839)]
  | 25 => [(89264308,offer1840),(13204,offer1841)]
  | 26 => [(89252961,offer1842),(15981,offer1843),(8569,offer1844)]
  | 27 => [(71581946,offer1845),(17283855,offer1846),(411712,offer1847)]
  | 28 => [(39424150,offer1848),(27151053,offer1849),(22702309,offer1850)]
  | 29 => [(12103059,offer1851),(54433131,offer1852),(22741322,offer1853)]
  | 30 => [(3886,offer1854),(3514,offer1855),(89270112,offer1856)]
  | 31 => [(11656,offer1857),(42825103,offer1858),(46440753,offer1859)]
  | 32 => [(89250184,offer1860),(27328,offer1861)]
  | 33 => [(41308927,offer1862),(47968585,offer1863)]
  | 34 => [(89277512,offer1864)]
  | 35 => [(89277512,offer1865)]
  | 36 => [(89273471,offer1866),(4041,offer1867)]
  | 37 => [(20534525,offer1868),(68742987,offer1869)]
  | 38 => [(89277512,offer1870)]
  | 39 => [(89277512,offer1871)]
  | 40 => [(89277512,offer1872)]
  | 41 => [(89277512,offer1873)]
  | 42 => [(89277512,offer1874)]
  | 43 => [(89277512,offer1875)]
  | 44 => [(6705,offer1876),(89270807,offer1877)]
  | 45 => [(45831468,offer1878),(43446044,offer1879)]
  | 46 => [(89264808,offer1880),(12704,offer1881)]
  | 47 => [(89259063,offer1882),(18449,offer1883)]
  | 48 => [(89277512,offer1884)]
  | 49 => [(89277512,offer1885)]
  | 50 => [(89277512,offer1886)]
  | 51 => [(89277512,offer1887)]
  | 52 => [(89277512,offer1888)]
  | 53 => [(89277512,offer1889)]
  | 54 => [(89277512,offer1890)]
  | 55 => [(89277512,offer1891)]
  | 56 => [(89277512,offer1892)]
  | 57 => [(89277512,offer1893)]
  | 58 => [(89277512,offer1894)]
  | 59 => [(89277512,offer1895)]
  | 60 => [(89277512,offer1896)]
  | 61 => [(89277512,offer1897)]
  | 62 => [(89277512,offer1898)]
  | 63 => [(89277512,offer1899)]
  | 64 => [(89277512,offer1900)]
  | 65 => [(89277512,offer1901)]
  | 66 => [(89277512,offer1902)]
  | 67 => [(89277512,offer1903)]
  | 68 => [(89277512,offer1904)]
  | 69 => [(89277512,offer1905)]
  | 70 => [(89277512,offer1906)]
  | 71 => [(89277512,offer1907)]
  | 72 => [(89277509,offer1908),(3,offer1909)]
  | 73 => [(401387,offer1910),(88876125,offer1911)]
  | 74 => [(8650,offer1912),(89268862,offer1913)]
  | 75 => [(10332,offer1914),(89267180,offer1915)]
  | 76 => [(89277512,offer1916)]
  | 77 => [(89277512,offer1917)]
  | 78 => [(89277512,offer1918)]
  | 79 => [(89277512,offer1918)]
  | 80 => [(89277512,offer1918)]
  | 81 => [(89277512,offer1918)]
  | 82 => [(89277512,offer1918)]
  | 83 => [(89277512,offer1918)]
  | 84 => [(89277512,offer1918)]
  | 85 => [(89277512,offer1918)]
  | 86 => [(89277512,offer1918)]
  | 87 => [(89277512,offer1918)]
  | 88 => [(89277512,offer1918)]
  | 89 => [(89277512,offer1918)]
  | 90 => [(89277512,offer1918)]
  | 91 => [(89277512,offer1918)]
  | 92 => [(89277512,offer1918)]
  | 93 => [(89277512,offer1918)]
  | 94 => [(89277512,offer1918)]
  | 95 => [(89277512,offer1918)]
  | _ => []
def cut20 : Cut := ⟨20,89277512,fun b => orders20 b.val⟩

end
end Frankl.Compact.Data
