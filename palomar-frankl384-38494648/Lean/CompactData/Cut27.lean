module

public import Book
public import CompactData.Offers147
public import CompactData.Offers148
public import CompactData.Offers149
public import CompactData.Offers150
public import CompactData.Offers151

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders27 : ℕ → Bids
  | 27 => [(104397966,offer2362)]
  | 28 => [(104397966,offer2363)]
  | 29 => [(104397966,offer2364)]
  | 30 => [(104395249,offer2365),(2717,offer2366)]
  | 31 => [(104390406,offer2367),(7560,offer2368)]
  | 32 => [(104397966,offer2369)]
  | 33 => [(104397966,offer2370)]
  | 34 => [(104397966,offer2371)]
  | 35 => [(104397966,offer2372)]
  | 36 => [(104397966,offer2373)]
  | 37 => [(104397966,offer2374)]
  | 38 => [(47511229,offer2375),(56886737,offer2376)]
  | 39 => [(11882,offer2377),(104386084,offer2378)]
  | 40 => [(104397966,offer2379)]
  | 41 => [(104397966,offer2380)]
  | 42 => [(104397966,offer2381)]
  | 43 => [(104397966,offer2382)]
  | 44 => [(104397966,offer2383)]
  | 45 => [(104397966,offer2384)]
  | 46 => [(104397966,offer2385)]
  | 47 => [(104397966,offer2386)]
  | 48 => [(104393009,offer2387),(4958,offer2388)]
  | 49 => [(3888935,offer2389),(100509032,offer2390)]
  | 50 => [(104397966,offer2391)]
  | 51 => [(104397966,offer2392)]
  | 52 => [(104397966,offer2393)]
  | 53 => [(104397966,offer2394)]
  | 54 => [(104397966,offer2395)]
  | 55 => [(104397966,offer2396)]
  | 56 => [(104397966,offer2397)]
  | 57 => [(104397966,offer2398)]
  | 58 => [(104397966,offer2399)]
  | 59 => [(104397966,offer2400)]
  | 60 => [(104397966,offer2401)]
  | 61 => [(104397966,offer2402)]
  | 62 => [(104397966,offer2403)]
  | 63 => [(104397966,offer2404)]
  | 64 => [(104397966,offer2405)]
  | 65 => [(104397966,offer2406)]
  | 66 => [(104397966,offer2407)]
  | 67 => [(104397966,offer2408)]
  | 68 => [(104397966,offer2409)]
  | 69 => [(104397966,offer2410)]
  | 70 => [(104397966,offer2411)]
  | 71 => [(104397966,offer2412)]
  | 72 => [(104397964,offer2413),(3,offer2414)]
  | 73 => [(5561,offer2415),(104392405,offer2416)]
  | 74 => [(10970,offer2417),(104386997,offer2418)]
  | 75 => [(9155,offer2419),(104388811,offer2420)]
  | 76 => [(104397966,offer2421)]
  | 77 => [(104397966,offer2422)]
  | 78 => [(104397966,offer2423)]
  | 79 => [(104397966,offer2423)]
  | 80 => [(104397966,offer2423)]
  | 81 => [(104397966,offer2423)]
  | 82 => [(104397966,offer2423)]
  | 83 => [(104397966,offer2423)]
  | 84 => [(104397966,offer2423)]
  | 85 => [(104397966,offer2423)]
  | 86 => [(104397966,offer2423)]
  | 87 => [(104397966,offer2423)]
  | 88 => [(104397966,offer2423)]
  | 89 => [(104397966,offer2423)]
  | 90 => [(104397966,offer2423)]
  | 91 => [(104397966,offer2423)]
  | 92 => [(104397966,offer2423)]
  | 93 => [(104397966,offer2423)]
  | 94 => [(104397966,offer2423)]
  | 95 => [(104397966,offer2423)]
  | _ => []
def cut27 : Cut := ⟨27,104397966,fun b => orders27 b.val⟩

end
end Frankl.Compact.Data
