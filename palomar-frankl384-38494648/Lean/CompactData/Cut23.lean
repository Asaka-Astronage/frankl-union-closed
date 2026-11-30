module

public import Book
public import CompactData.Offers130
public import CompactData.Offers131
public import CompactData.Offers132
public import CompactData.Offers133
public import CompactData.Offers134
public import CompactData.Offers135

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders23 : ℕ → Bids
  | 23 => [(95309299,offer2084)]
  | 24 => [(95309299,offer2085)]
  | 25 => [(95309299,offer2086)]
  | 26 => [(95304919,offer2087),(4380,offer2088)]
  | 27 => [(95304496,offer2089),(4803,offer2090)]
  | 28 => [(95296928,offer2091),(4802,offer2092),(7568,offer2093)]
  | 29 => [(95285117,offer2094),(5529,offer2095),(18653,offer2096)]
  | 30 => [(89595810,offer2097),(5835,offer2098),(5707654,offer2099)]
  | 31 => [(65905600,offer2100),(29394256,offer2101),(9444,offer2102)]
  | 32 => [(36255581,offer2103),(59053718,offer2104)]
  | 33 => [(33508655,offer2105),(61800644,offer2106)]
  | 34 => [(95309299,offer2107)]
  | 35 => [(95309299,offer2108)]
  | 36 => [(95306502,offer2109),(2797,offer2110)]
  | 37 => [(95301007,offer2111),(8292,offer2112)]
  | 38 => [(95309299,offer2113)]
  | 39 => [(95309299,offer2114)]
  | 40 => [(95309299,offer2115)]
  | 41 => [(95309299,offer2116)]
  | 42 => [(95309299,offer2117)]
  | 43 => [(95309299,offer2118)]
  | 44 => [(16749,offer2119),(95292550,offer2120)]
  | 45 => [(95299702,offer2121),(9597,offer2122)]
  | 46 => [(95303719,offer2123),(5580,offer2124)]
  | 47 => [(95303058,offer2125),(6241,offer2126)]
  | 48 => [(95309299,offer2127)]
  | 49 => [(95309299,offer2128)]
  | 50 => [(95309299,offer2129)]
  | 51 => [(95309299,offer2130)]
  | 52 => [(95309299,offer2131)]
  | 53 => [(95309299,offer2132)]
  | 54 => [(95309299,offer2133)]
  | 55 => [(95309299,offer2134)]
  | 56 => [(95309299,offer2135)]
  | 57 => [(95309299,offer2136)]
  | 58 => [(95309299,offer2137)]
  | 59 => [(95309299,offer2138)]
  | 60 => [(95309299,offer2139)]
  | 61 => [(95309299,offer2140)]
  | 62 => [(95309299,offer2141)]
  | 63 => [(95309299,offer2142)]
  | 64 => [(95309299,offer2143)]
  | 65 => [(95309299,offer2144)]
  | 66 => [(95309299,offer2145)]
  | 67 => [(95309299,offer2146)]
  | 68 => [(95309299,offer2147)]
  | 69 => [(95309299,offer2148)]
  | 70 => [(95309299,offer2149)]
  | 71 => [(95309299,offer2150)]
  | 72 => [(95309296,offer2151),(3,offer2152)]
  | 73 => [(10201,offer2153),(95299098,offer2154)]
  | 74 => [(9492,offer2155),(95299807,offer2156)]
  | 75 => [(9833,offer2157),(95299466,offer2158)]
  | 76 => [(95309299,offer2159)]
  | 77 => [(95309299,offer2160)]
  | 78 => [(95309299,offer2161)]
  | 79 => [(95309299,offer2161)]
  | 80 => [(95309299,offer2161)]
  | 81 => [(95309299,offer2161)]
  | 82 => [(95309299,offer2161)]
  | 83 => [(95309299,offer2161)]
  | 84 => [(95309299,offer2161)]
  | 85 => [(95309299,offer2161)]
  | 86 => [(95309299,offer2161)]
  | 87 => [(95309299,offer2161)]
  | 88 => [(95309299,offer2161)]
  | 89 => [(95309299,offer2161)]
  | 90 => [(95309299,offer2161)]
  | 91 => [(95309299,offer2161)]
  | 92 => [(95309299,offer2161)]
  | 93 => [(95309299,offer2161)]
  | 94 => [(95309299,offer2161)]
  | 95 => [(95309299,offer2161)]
  | _ => []
def cut23 : Cut := ⟨23,95309299,fun b => orders23 b.val⟩

end
end Frankl.Compact.Data
