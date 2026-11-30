module

public import Book
public import CompactData.Offers139
public import CompactData.Offers140
public import CompactData.Offers141
public import CompactData.Offers142
public import CompactData.Offers143

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders25 : ℕ → Bids
  | 25 => [(99692372,offer2231)]
  | 26 => [(99692372,offer2232)]
  | 27 => [(99692372,offer2233)]
  | 28 => [(99689199,offer2234),(3173,offer2235)]
  | 29 => [(99688844,offer2236),(3528,offer2237)]
  | 30 => [(99329791,offer2238),(3706,offer2239),(358875,offer2240)]
  | 31 => [(98625991,offer2241),(1061693,offer2242),(4687,offer2243)]
  | 32 => [(99692372,offer2244)]
  | 33 => [(99692372,offer2245)]
  | 34 => [(99692372,offer2246)]
  | 35 => [(99692372,offer2247)]
  | 36 => [(99690065,offer2248),(2307,offer2249)]
  | 37 => [(99687201,offer2250),(5171,offer2251)]
  | 38 => [(99692372,offer2252)]
  | 39 => [(99692372,offer2253)]
  | 40 => [(99692372,offer2254)]
  | 41 => [(99692372,offer2255)]
  | 42 => [(99692372,offer2256)]
  | 43 => [(99692372,offer2257)]
  | 44 => [(40477620,offer2258),(59214752,offer2259)]
  | 45 => [(99685789,offer2260),(6583,offer2261)]
  | 46 => [(99692372,offer2262)]
  | 47 => [(99692372,offer2263)]
  | 48 => [(99692372,offer2264)]
  | 49 => [(99692372,offer2265)]
  | 50 => [(99692372,offer2266)]
  | 51 => [(99692372,offer2267)]
  | 52 => [(99692372,offer2268)]
  | 53 => [(99692372,offer2269)]
  | 54 => [(99692372,offer2270)]
  | 55 => [(99692372,offer2271)]
  | 56 => [(99692372,offer2272)]
  | 57 => [(99692372,offer2273)]
  | 58 => [(99692372,offer2274)]
  | 59 => [(99692372,offer2275)]
  | 60 => [(99692372,offer2276)]
  | 61 => [(99692372,offer2277)]
  | 62 => [(99692372,offer2278)]
  | 63 => [(99692372,offer2279)]
  | 64 => [(99692372,offer2280)]
  | 65 => [(99692372,offer2281)]
  | 66 => [(99692372,offer2282)]
  | 67 => [(99692372,offer2283)]
  | 68 => [(99692372,offer2284)]
  | 69 => [(99692372,offer2285)]
  | 70 => [(99692372,offer2286)]
  | 71 => [(99692372,offer2287)]
  | 72 => [(99692369,offer2288),(3,offer2289)]
  | 73 => [(8012,offer2290),(99684360,offer2291)]
  | 74 => [(11630,offer2292),(99680742,offer2293)]
  | 75 => [(10573,offer2294),(99681799,offer2295)]
  | 76 => [(99692372,offer2296)]
  | 77 => [(99692372,offer2297)]
  | 78 => [(99692372,offer2298)]
  | 79 => [(99692372,offer2298)]
  | 80 => [(99692372,offer2298)]
  | 81 => [(99692372,offer2298)]
  | 82 => [(99692372,offer2298)]
  | 83 => [(99692372,offer2298)]
  | 84 => [(99692372,offer2298)]
  | 85 => [(99692372,offer2298)]
  | 86 => [(99692372,offer2298)]
  | 87 => [(99692372,offer2298)]
  | 88 => [(99692372,offer2298)]
  | 89 => [(99692372,offer2298)]
  | 90 => [(99692372,offer2298)]
  | 91 => [(99692372,offer2298)]
  | 92 => [(99692372,offer2298)]
  | 93 => [(99692372,offer2298)]
  | 94 => [(99692372,offer2298)]
  | 95 => [(99692372,offer2298)]
  | _ => []
def cut25 : Cut := ⟨25,99692372,fun b => orders25 b.val⟩

end
end Frankl.Compact.Data
