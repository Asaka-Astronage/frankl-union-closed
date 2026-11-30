module

public import Book
public import CompactData.Offers167
public import CompactData.Offers168
public import CompactData.Offers169
public import CompactData.Offers170
public import CompactData.Offers171

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders32 : ℕ → Bids
  | 32 => [(117780931,offer2678),(10655,offer2679),(7675,offer2680)]
  | 33 => [(117777939,offer2681),(12578,offer2682),(8746,offer2683)]
  | 34 => [(117799262,offer2684)]
  | 35 => [(117799262,offer2685)]
  | 36 => [(117799262,offer2686)]
  | 37 => [(117799262,offer2687)]
  | 38 => [(117795185,offer2688),(4077,offer2689)]
  | 39 => [(52975983,offer2690),(64823279,offer2691)]
  | 40 => [(10148860,offer2692),(107650402,offer2693)]
  | 41 => [(13265,offer2694),(117785997,offer2695)]
  | 42 => [(202,offer2696),(11181356,offer2697),(106617703,offer2698)]
  | 43 => [(16963,offer2699),(7511,offer2700),(117774789,offer2701)]
  | 44 => [(117799262,offer2702)]
  | 45 => [(117799262,offer2703)]
  | 46 => [(117799262,offer2704)]
  | 47 => [(117799262,offer2705)]
  | 48 => [(117796688,offer2706),(2574,offer2707)]
  | 49 => [(117792894,offer2708),(6368,offer2709)]
  | 50 => [(117799262,offer2710)]
  | 51 => [(117799262,offer2711)]
  | 52 => [(117799262,offer2712)]
  | 53 => [(117799262,offer2713)]
  | 54 => [(117799262,offer2714)]
  | 55 => [(117799262,offer2715)]
  | 56 => [(117799262,offer2716)]
  | 57 => [(117799262,offer2717)]
  | 58 => [(117799262,offer2718)]
  | 59 => [(117799262,offer2719)]
  | 60 => [(117799262,offer2720)]
  | 61 => [(117799262,offer2721)]
  | 62 => [(117799262,offer2722)]
  | 63 => [(117799262,offer2723)]
  | 64 => [(117799262,offer2724)]
  | 65 => [(117799262,offer2725)]
  | 66 => [(117799262,offer2726)]
  | 67 => [(117799262,offer2727)]
  | 68 => [(117799262,offer2728)]
  | 69 => [(117799262,offer2729)]
  | 70 => [(117799262,offer2730)]
  | 71 => [(117799262,offer2731)]
  | 72 => [(117799262,offer2732)]
  | 73 => [(117799262,offer2733)]
  | 74 => [(13486,offer2734),(117785776,offer2735)]
  | 75 => [(8198,offer2736),(117791065,offer2737)]
  | 76 => [(117799262,offer2738)]
  | 77 => [(117799262,offer2739)]
  | 78 => [(117799262,offer2740)]
  | 79 => [(117799262,offer2740)]
  | 80 => [(117799262,offer2740)]
  | 81 => [(117799262,offer2740)]
  | 82 => [(117799262,offer2740)]
  | 83 => [(117799262,offer2740)]
  | 84 => [(117799262,offer2740)]
  | 85 => [(117799262,offer2740)]
  | 86 => [(117799262,offer2740)]
  | 87 => [(117799262,offer2740)]
  | 88 => [(117799262,offer2740)]
  | 89 => [(117799262,offer2740)]
  | 90 => [(117799262,offer2740)]
  | 91 => [(117799262,offer2740)]
  | 92 => [(117799262,offer2740)]
  | 93 => [(117799262,offer2740)]
  | 94 => [(117799262,offer2740)]
  | 95 => [(117799262,offer2740)]
  | _ => []
def cut32 : Cut := ⟨32,117799262,fun b => orders32 b.val⟩

end
end Frankl.Compact.Data
