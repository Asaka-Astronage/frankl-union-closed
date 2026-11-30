module

public import Book
public import CompactData.Offers155
public import CompactData.Offers156
public import CompactData.Offers157
public import CompactData.Offers158
public import CompactData.Offers159

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders29 : ℕ → Bids
  | 29 => [(109458597,offer2487)]
  | 30 => [(109458597,offer2488)]
  | 31 => [(109458597,offer2489)]
  | 32 => [(11130256,offer2490),(98328341,offer2491)]
  | 33 => [(20054,offer2492),(109438543,offer2493)]
  | 34 => [(109458597,offer2494)]
  | 35 => [(109458597,offer2495)]
  | 36 => [(109458597,offer2496)]
  | 37 => [(109458597,offer2497)]
  | 38 => [(109451327,offer2498),(7270,offer2499)]
  | 39 => [(10204263,offer2500),(99254334,offer2501)]
  | 40 => [(109458597,offer2502)]
  | 41 => [(109458597,offer2503)]
  | 42 => [(200,offer2504),(109458397,offer2505)]
  | 43 => [(7182,offer2506),(109451415,offer2507)]
  | 44 => [(109458597,offer2508)]
  | 45 => [(109458597,offer2509)]
  | 46 => [(109458597,offer2510)]
  | 47 => [(109458597,offer2511)]
  | 48 => [(109454954,offer2512),(3643,offer2513)]
  | 49 => [(103310201,offer2514),(6148396,offer2515)]
  | 50 => [(109458597,offer2516)]
  | 51 => [(109458597,offer2517)]
  | 52 => [(109458597,offer2518)]
  | 53 => [(109458597,offer2519)]
  | 54 => [(109458597,offer2520)]
  | 55 => [(109458597,offer2521)]
  | 56 => [(109458597,offer2522)]
  | 57 => [(109458597,offer2523)]
  | 58 => [(109458597,offer2524)]
  | 59 => [(109458597,offer2525)]
  | 60 => [(109458597,offer2526)]
  | 61 => [(109458597,offer2527)]
  | 62 => [(109458597,offer2528)]
  | 63 => [(109458597,offer2529)]
  | 64 => [(109458597,offer2530)]
  | 65 => [(109458597,offer2531)]
  | 66 => [(109458597,offer2532)]
  | 67 => [(109458597,offer2533)]
  | 68 => [(109458597,offer2534)]
  | 69 => [(109458597,offer2535)]
  | 70 => [(109458597,offer2536)]
  | 71 => [(109458597,offer2537)]
  | 72 => [(109458595,offer2538),(3,offer2539)]
  | 73 => [(4482,offer2540),(109454115,offer2541)]
  | 74 => [(12009,offer2542),(109446589,offer2543)]
  | 75 => [(8850,offer2544),(109449747,offer2545)]
  | 76 => [(109458597,offer2546)]
  | 77 => [(109458597,offer2547)]
  | 78 => [(109458597,offer2548)]
  | 79 => [(109458597,offer2548)]
  | 80 => [(109458597,offer2548)]
  | 81 => [(109458597,offer2548)]
  | 82 => [(109458597,offer2548)]
  | 83 => [(109458597,offer2548)]
  | 84 => [(109458597,offer2548)]
  | 85 => [(109458597,offer2548)]
  | 86 => [(109458597,offer2548)]
  | 87 => [(109458597,offer2548)]
  | 88 => [(109458597,offer2548)]
  | 89 => [(109458597,offer2548)]
  | 90 => [(109458597,offer2548)]
  | 91 => [(109458597,offer2548)]
  | 92 => [(109458597,offer2548)]
  | 93 => [(109458597,offer2548)]
  | 94 => [(109458597,offer2548)]
  | 95 => [(109458597,offer2548)]
  | _ => []
def cut29 : Cut := ⟨29,109458597,fun b => orders29 b.val⟩

end
end Frankl.Compact.Data
