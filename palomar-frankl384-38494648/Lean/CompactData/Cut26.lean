module

public import Book
public import CompactData.Offers143
public import CompactData.Offers144
public import CompactData.Offers145
public import CompactData.Offers146
public import CompactData.Offers147

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders26 : ℕ → Bids
  | 26 => [(102002877,offer2299)]
  | 27 => [(102002877,offer2300)]
  | 28 => [(102002877,offer2301)]
  | 29 => [(102002877,offer2302)]
  | 30 => [(101999770,offer2303),(3108,offer2304)]
  | 31 => [(101991680,offer2305),(11198,offer2306)]
  | 32 => [(102002877,offer2307)]
  | 33 => [(102002877,offer2308)]
  | 34 => [(102002877,offer2309)]
  | 35 => [(102002877,offer2310)]
  | 36 => [(102002877,offer2311)]
  | 37 => [(102002877,offer2312)]
  | 38 => [(41136229,offer2313),(60866648,offer2314)]
  | 39 => [(8786,offer2315),(101994092,offer2316)]
  | 40 => [(102002877,offer2317)]
  | 41 => [(102002877,offer2318)]
  | 42 => [(102002877,offer2319)]
  | 43 => [(102002877,offer2320)]
  | 44 => [(102002877,offer2321)]
  | 45 => [(102002877,offer2322)]
  | 46 => [(102002877,offer2323)]
  | 47 => [(102002877,offer2324)]
  | 48 => [(101993600,offer2325),(9277,offer2326)]
  | 49 => [(7274,offer2327),(101995603,offer2328)]
  | 50 => [(102002877,offer2329)]
  | 51 => [(102002877,offer2330)]
  | 52 => [(102002877,offer2331)]
  | 53 => [(102002877,offer2332)]
  | 54 => [(102002877,offer2333)]
  | 55 => [(102002877,offer2334)]
  | 56 => [(102002877,offer2335)]
  | 57 => [(102002877,offer2336)]
  | 58 => [(102002877,offer2337)]
  | 59 => [(102002877,offer2338)]
  | 60 => [(102002877,offer2339)]
  | 61 => [(102002877,offer2340)]
  | 62 => [(102002877,offer2341)]
  | 63 => [(102002877,offer2342)]
  | 64 => [(102002877,offer2343)]
  | 65 => [(102002877,offer2344)]
  | 66 => [(102002877,offer2345)]
  | 67 => [(102002877,offer2346)]
  | 68 => [(102002877,offer2347)]
  | 69 => [(102002877,offer2348)]
  | 70 => [(102002877,offer2349)]
  | 71 => [(102002877,offer2350)]
  | 72 => [(102002875,offer2351),(3,offer2352)]
  | 73 => [(9865,offer2353),(101993013,offer2354)]
  | 74 => [(121721,offer2355),(101881156,offer2356)]
  | 75 => [(15777,offer2357),(101987100,offer2358)]
  | 76 => [(102002877,offer2359)]
  | 77 => [(102002877,offer2360)]
  | 78 => [(102002877,offer2361)]
  | 79 => [(102002877,offer2361)]
  | 80 => [(102002877,offer2361)]
  | 81 => [(102002877,offer2361)]
  | 82 => [(102002877,offer2361)]
  | 83 => [(102002877,offer2361)]
  | 84 => [(102002877,offer2361)]
  | 85 => [(102002877,offer2361)]
  | 86 => [(102002877,offer2361)]
  | 87 => [(102002877,offer2361)]
  | 88 => [(102002877,offer2361)]
  | 89 => [(102002877,offer2361)]
  | 90 => [(102002877,offer2361)]
  | 91 => [(102002877,offer2361)]
  | 92 => [(102002877,offer2361)]
  | 93 => [(102002877,offer2361)]
  | 94 => [(102002877,offer2361)]
  | 95 => [(102002877,offer2361)]
  | _ => []
def cut26 : Cut := ⟨26,102002877,fun b => orders26 b.val⟩

end
end Frankl.Compact.Data
