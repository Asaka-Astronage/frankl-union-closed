module

public import Book
public import CompactData.Offers125
public import CompactData.Offers126
public import CompactData.Offers127
public import CompactData.Offers128
public import CompactData.Offers129
public import CompactData.Offers130

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders22 : ℕ → Bids
  | 22 => [(93229843,offer2005)]
  | 23 => [(93229843,offer2006)]
  | 24 => [(93229843,offer2007)]
  | 25 => [(93229843,offer2008)]
  | 26 => [(93224263,offer2009),(5580,offer2010)]
  | 27 => [(93223632,offer2011),(6211,offer2012)]
  | 28 => [(92154946,offer2013),(6139,offer2014),(1068758,offer2015)]
  | 29 => [(84892588,offer2016),(7267,offer2017),(8329988,offer2018)]
  | 30 => [(40387112,offer2019),(21463361,offer2020),(31379369,offer2021)]
  | 31 => [(11223,offer2022),(93209213,offer2023),(9407,offer2024)]
  | 32 => [(31701186,offer2025),(61528657,offer2026)]
  | 33 => [(31620140,offer2027),(61609702,offer2028)]
  | 34 => [(93229843,offer2029)]
  | 35 => [(93229843,offer2030)]
  | 36 => [(93226788,offer2031),(3055,offer2032)]
  | 37 => [(46196465,offer2033),(47033378,offer2034)]
  | 38 => [(93229843,offer2035)]
  | 39 => [(93229843,offer2036)]
  | 40 => [(93229843,offer2037)]
  | 41 => [(93229843,offer2038)]
  | 42 => [(93229843,offer2039)]
  | 43 => [(93229843,offer2040)]
  | 44 => [(5179,offer2041),(93224664,offer2042)]
  | 45 => [(33013481,offer2043),(60216362,offer2044)]
  | 46 => [(91761524,offer2045),(1468318,offer2046)]
  | 47 => [(66796657,offer2047),(26433185,offer2048)]
  | 48 => [(93229843,offer2049)]
  | 49 => [(93229843,offer2050)]
  | 50 => [(93229843,offer2051)]
  | 51 => [(93229843,offer2052)]
  | 52 => [(93229843,offer2053)]
  | 53 => [(93229843,offer2054)]
  | 54 => [(93229843,offer2055)]
  | 55 => [(93229843,offer2056)]
  | 56 => [(93229843,offer2057)]
  | 57 => [(93229843,offer2058)]
  | 58 => [(93229843,offer2059)]
  | 59 => [(93229843,offer2060)]
  | 60 => [(93229843,offer2061)]
  | 61 => [(93229843,offer2062)]
  | 62 => [(93229843,offer2063)]
  | 63 => [(93229843,offer2064)]
  | 64 => [(93229843,offer2065)]
  | 65 => [(93229843,offer2066)]
  | 66 => [(93229843,offer2067)]
  | 67 => [(93229843,offer2068)]
  | 68 => [(93229843,offer2069)]
  | 69 => [(93229843,offer2070)]
  | 70 => [(93229843,offer2071)]
  | 71 => [(93229843,offer2072)]
  | 72 => [(93229840,offer2073),(3,offer2074)]
  | 73 => [(80760481,offer2075),(12469361,offer2076)]
  | 74 => [(42767853,offer2077),(50461990,offer2078)]
  | 75 => [(10392820,offer2079),(82837023,offer2080)]
  | 76 => [(93229843,offer2081)]
  | 77 => [(93229843,offer2082)]
  | 78 => [(93229843,offer2083)]
  | 79 => [(93229843,offer2083)]
  | 80 => [(93229843,offer2083)]
  | 81 => [(93229843,offer2083)]
  | 82 => [(93229843,offer2083)]
  | 83 => [(93229843,offer2083)]
  | 84 => [(93229843,offer2083)]
  | 85 => [(93229843,offer2083)]
  | 86 => [(93229843,offer2083)]
  | 87 => [(93229843,offer2083)]
  | 88 => [(93229843,offer2083)]
  | 89 => [(93229843,offer2083)]
  | 90 => [(93229843,offer2083)]
  | 91 => [(93229843,offer2083)]
  | 92 => [(93229843,offer2083)]
  | 93 => [(93229843,offer2083)]
  | 94 => [(93229843,offer2083)]
  | 95 => [(93229843,offer2083)]
  | _ => []
def cut22 : Cut := ⟨22,93229843,fun b => orders22 b.val⟩

end
end Frankl.Compact.Data
