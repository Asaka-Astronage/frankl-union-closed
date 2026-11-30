module

public import Book
public import CompactData.Offers151
public import CompactData.Offers152
public import CompactData.Offers153
public import CompactData.Offers154
public import CompactData.Offers155

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders28 : ℕ → Bids
  | 28 => [(106881582,offer2424)]
  | 29 => [(106881582,offer2425)]
  | 30 => [(106881582,offer2426)]
  | 31 => [(106881582,offer2427)]
  | 32 => [(12179,offer2428),(106869404,offer2429)]
  | 33 => [(11065,offer2430),(106870518,offer2431)]
  | 34 => [(106881582,offer2432)]
  | 35 => [(106881582,offer2433)]
  | 36 => [(106881582,offer2434)]
  | 37 => [(106881582,offer2435)]
  | 38 => [(56995954,offer2436),(49885628,offer2437)]
  | 39 => [(20085,offer2438),(106861497,offer2439)]
  | 40 => [(106881582,offer2440)]
  | 41 => [(106881582,offer2441)]
  | 42 => [(198,offer2442),(106881384,offer2443)]
  | 43 => [(5555,offer2444),(106876028,offer2445)]
  | 44 => [(106881582,offer2446)]
  | 45 => [(106881582,offer2447)]
  | 46 => [(106881582,offer2448)]
  | 47 => [(106881582,offer2449)]
  | 48 => [(106877100,offer2450),(4483,offer2451)]
  | 49 => [(44285250,offer2452),(62596332,offer2453)]
  | 50 => [(106881582,offer2454)]
  | 51 => [(106881582,offer2455)]
  | 52 => [(106881582,offer2456)]
  | 53 => [(106881582,offer2457)]
  | 54 => [(106881582,offer2458)]
  | 55 => [(106881582,offer2459)]
  | 56 => [(106881582,offer2460)]
  | 57 => [(106881582,offer2461)]
  | 58 => [(106881582,offer2462)]
  | 59 => [(106881582,offer2463)]
  | 60 => [(106881582,offer2464)]
  | 61 => [(106881582,offer2465)]
  | 62 => [(106881582,offer2466)]
  | 63 => [(106881582,offer2467)]
  | 64 => [(106881582,offer2468)]
  | 65 => [(106881582,offer2469)]
  | 66 => [(106881582,offer2470)]
  | 67 => [(106881582,offer2471)]
  | 68 => [(106881582,offer2472)]
  | 69 => [(106881582,offer2473)]
  | 70 => [(106881582,offer2474)]
  | 71 => [(106881582,offer2475)]
  | 72 => [(106881580,offer2476),(3,offer2477)]
  | 73 => [(5319,offer2478),(106876263,offer2479)]
  | 74 => [(13375,offer2480),(106868207,offer2481)]
  | 75 => [(9972,offer2482),(106871610,offer2483)]
  | 76 => [(106881582,offer2484)]
  | 77 => [(106881582,offer2485)]
  | 78 => [(106881582,offer2486)]
  | 79 => [(106881582,offer2486)]
  | 80 => [(106881582,offer2486)]
  | 81 => [(106881582,offer2486)]
  | 82 => [(106881582,offer2486)]
  | 83 => [(106881582,offer2486)]
  | 84 => [(106881582,offer2486)]
  | 85 => [(106881582,offer2486)]
  | 86 => [(106881582,offer2486)]
  | 87 => [(106881582,offer2486)]
  | 88 => [(106881582,offer2486)]
  | 89 => [(106881582,offer2486)]
  | 90 => [(106881582,offer2486)]
  | 91 => [(106881582,offer2486)]
  | 92 => [(106881582,offer2486)]
  | 93 => [(106881582,offer2486)]
  | 94 => [(106881582,offer2486)]
  | 95 => [(106881582,offer2486)]
  | _ => []
def cut28 : Cut := ⟨28,106881582,fun b => orders28 b.val⟩

end
end Frankl.Compact.Data
