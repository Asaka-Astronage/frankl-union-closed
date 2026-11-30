module

public import Book
public import CompactData.Offers163
public import CompactData.Offers164
public import CompactData.Offers165
public import CompactData.Offers166
public import CompactData.Offers167

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders31 : ℕ → Bids
  | 31 => [(114912163,offer2614)]
  | 32 => [(114888456,offer2615),(20857,offer2616),(2850,offer2617)]
  | 33 => [(45022759,offer2618),(69886057,offer2619),(3347,offer2620)]
  | 34 => [(114912163,offer2621)]
  | 35 => [(114912163,offer2622)]
  | 36 => [(114912163,offer2623)]
  | 37 => [(114912163,offer2624)]
  | 38 => [(114907352,offer2625),(4811,offer2626)]
  | 39 => [(40403304,offer2627),(74508859,offer2628)]
  | 40 => [(17758,offer2629),(114894405,offer2630)]
  | 41 => [(9284,offer2631),(114902879,offer2632)]
  | 42 => [(201,offer2633),(114911962,offer2634)]
  | 43 => [(11256,offer2635),(114900907,offer2636)]
  | 44 => [(114912163,offer2637)]
  | 45 => [(114912163,offer2638)]
  | 46 => [(114912163,offer2639)]
  | 47 => [(114912163,offer2640)]
  | 48 => [(114909281,offer2641),(2881,offer2642)]
  | 49 => [(114903338,offer2643),(8825,offer2644)]
  | 50 => [(114912163,offer2645)]
  | 51 => [(114912163,offer2646)]
  | 52 => [(114912163,offer2647)]
  | 53 => [(114912163,offer2648)]
  | 54 => [(114912163,offer2649)]
  | 55 => [(114912163,offer2650)]
  | 56 => [(114912163,offer2651)]
  | 57 => [(114912163,offer2652)]
  | 58 => [(114912163,offer2653)]
  | 59 => [(114912163,offer2654)]
  | 60 => [(114912163,offer2655)]
  | 61 => [(114912163,offer2656)]
  | 62 => [(114912163,offer2657)]
  | 63 => [(114912163,offer2658)]
  | 64 => [(114912163,offer2659)]
  | 65 => [(114912163,offer2660)]
  | 66 => [(114912163,offer2661)]
  | 67 => [(114912163,offer2662)]
  | 68 => [(114912163,offer2663)]
  | 69 => [(114912163,offer2664)]
  | 70 => [(114912163,offer2665)]
  | 71 => [(114912163,offer2666)]
  | 72 => [(114912160,offer2667),(3,offer2668)]
  | 73 => [(3720,offer2669),(114908443,offer2670)]
  | 74 => [(13241,offer2671),(114898922,offer2672)]
  | 75 => [(8519,offer2673),(114903644,offer2674)]
  | 76 => [(114912163,offer2675)]
  | 77 => [(114912163,offer2676)]
  | 78 => [(114912163,offer2677)]
  | 79 => [(114912163,offer2677)]
  | 80 => [(114912163,offer2677)]
  | 81 => [(114912163,offer2677)]
  | 82 => [(114912163,offer2677)]
  | 83 => [(114912163,offer2677)]
  | 84 => [(114912163,offer2677)]
  | 85 => [(114912163,offer2677)]
  | 86 => [(114912163,offer2677)]
  | 87 => [(114912163,offer2677)]
  | 88 => [(114912163,offer2677)]
  | 89 => [(114912163,offer2677)]
  | 90 => [(114912163,offer2677)]
  | 91 => [(114912163,offer2677)]
  | 92 => [(114912163,offer2677)]
  | 93 => [(114912163,offer2677)]
  | 94 => [(114912163,offer2677)]
  | 95 => [(114912163,offer2677)]
  | _ => []
def cut31 : Cut := ⟨31,114912163,fun b => orders31 b.val⟩

end
end Frankl.Compact.Data
