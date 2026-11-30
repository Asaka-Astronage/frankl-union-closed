module

public import Book
public import CompactData.Offers135
public import CompactData.Offers136
public import CompactData.Offers137
public import CompactData.Offers138
public import CompactData.Offers139

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders24 : ℕ → Bids
  | 24 => [(97462280,offer2162)]
  | 25 => [(97462280,offer2163)]
  | 26 => [(97462280,offer2164)]
  | 27 => [(97462280,offer2165)]
  | 28 => [(97458446,offer2166),(3834,offer2167)]
  | 29 => [(97457957,offer2168),(4322,offer2169)]
  | 30 => [(95170696,offer2170),(4549,offer2171),(2287035,offer2172)]
  | 31 => [(72061454,offer2173),(25394746,offer2174),(6080,offer2175)]
  | 32 => [(97462280,offer2176)]
  | 33 => [(97462280,offer2177)]
  | 34 => [(97462280,offer2178)]
  | 35 => [(97462280,offer2179)]
  | 36 => [(97459747,offer2180),(2533,offer2181)]
  | 37 => [(97455883,offer2182),(6397,offer2183)]
  | 38 => [(97462280,offer2184)]
  | 39 => [(97462280,offer2185)]
  | 40 => [(97462280,offer2186)]
  | 41 => [(97462280,offer2187)]
  | 42 => [(97462280,offer2188)]
  | 43 => [(97462280,offer2189)]
  | 44 => [(33854745,offer2190),(63607535,offer2191)]
  | 45 => [(97454909,offer2192),(7371,offer2193)]
  | 46 => [(97462280,offer2194)]
  | 47 => [(97462280,offer2195)]
  | 48 => [(97462280,offer2196)]
  | 49 => [(97462280,offer2197)]
  | 50 => [(97462280,offer2198)]
  | 51 => [(97462280,offer2199)]
  | 52 => [(97462280,offer2200)]
  | 53 => [(97462280,offer2201)]
  | 54 => [(97462280,offer2202)]
  | 55 => [(97462280,offer2203)]
  | 56 => [(97462280,offer2204)]
  | 57 => [(97462280,offer2205)]
  | 58 => [(97462280,offer2206)]
  | 59 => [(97462280,offer2207)]
  | 60 => [(97462280,offer2208)]
  | 61 => [(97462280,offer2209)]
  | 62 => [(97462280,offer2210)]
  | 63 => [(97462280,offer2211)]
  | 64 => [(97462280,offer2212)]
  | 65 => [(97462280,offer2213)]
  | 66 => [(97462280,offer2214)]
  | 67 => [(97462280,offer2215)]
  | 68 => [(97462280,offer2216)]
  | 69 => [(97462280,offer2217)]
  | 70 => [(97462280,offer2218)]
  | 71 => [(97462280,offer2219)]
  | 72 => [(97462277,offer2220),(3,offer2221)]
  | 73 => [(8490,offer2222),(97453790,offer2223)]
  | 74 => [(9819,offer2224),(97452460,offer2225)]
  | 75 => [(9665,offer2226),(97452615,offer2227)]
  | 76 => [(97462280,offer2228)]
  | 77 => [(97462280,offer2229)]
  | 78 => [(97462280,offer2230)]
  | 79 => [(97462280,offer2230)]
  | 80 => [(97462280,offer2230)]
  | 81 => [(97462280,offer2230)]
  | 82 => [(97462280,offer2230)]
  | 83 => [(97462280,offer2230)]
  | 84 => [(97462280,offer2230)]
  | 85 => [(97462280,offer2230)]
  | 86 => [(97462280,offer2230)]
  | 87 => [(97462280,offer2230)]
  | 88 => [(97462280,offer2230)]
  | 89 => [(97462280,offer2230)]
  | 90 => [(97462280,offer2230)]
  | 91 => [(97462280,offer2230)]
  | 92 => [(97462280,offer2230)]
  | 93 => [(97462280,offer2230)]
  | 94 => [(97462280,offer2230)]
  | 95 => [(97462280,offer2230)]
  | _ => []
def cut24 : Cut := ⟨24,97462280,fun b => orders24 b.val⟩

end
end Frankl.Compact.Data
