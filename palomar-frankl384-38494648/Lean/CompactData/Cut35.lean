module

public import Book
public import CompactData.Offers178
public import CompactData.Offers179
public import CompactData.Offers180
public import CompactData.Offers181
public import CompactData.Offers182

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders35 : ℕ → Bids
  | 35 => [(130561756,offer2858)]
  | 36 => [(130561756,offer2859)]
  | 37 => [(130561756,offer2860)]
  | 38 => [(130558913,offer2861),(2843,offer2862)]
  | 39 => [(130556405,offer2863),(5350,offer2864)]
  | 40 => [(66839296,offer2865),(63722459,offer2866)]
  | 41 => [(48996715,offer2867),(81565040,offer2868)]
  | 42 => [(205,offer2869),(38803363,offer2870),(91758189,offer2871)]
  | 43 => [(54650032,offer2872),(21980024,offer2873),(53931701,offer2874)]
  | 44 => [(130551402,offer2875),(10354,offer2876)]
  | 45 => [(130556582,offer2877),(5174,offer2878)]
  | 46 => [(130561756,offer2879)]
  | 47 => [(130561756,offer2880)]
  | 48 => [(130561756,offer2881)]
  | 49 => [(130561756,offer2882)]
  | 50 => [(130561756,offer2883)]
  | 51 => [(130561756,offer2884)]
  | 52 => [(130561756,offer2885)]
  | 53 => [(130561756,offer2886)]
  | 54 => [(130561756,offer2887)]
  | 55 => [(130561756,offer2888)]
  | 56 => [(130561756,offer2889)]
  | 57 => [(130561756,offer2890)]
  | 58 => [(130561756,offer2891)]
  | 59 => [(130561756,offer2892)]
  | 60 => [(130561756,offer2893)]
  | 61 => [(130561756,offer2894)]
  | 62 => [(130561756,offer2895)]
  | 63 => [(130561756,offer2896)]
  | 64 => [(130561756,offer2897)]
  | 65 => [(130561756,offer2898)]
  | 66 => [(130561756,offer2899)]
  | 67 => [(130561756,offer2900)]
  | 68 => [(130561756,offer2901)]
  | 69 => [(130561756,offer2902)]
  | 70 => [(130561756,offer2903)]
  | 71 => [(130561756,offer2904)]
  | 72 => [(130561756,offer2905)]
  | 73 => [(130561756,offer2906)]
  | 74 => [(16131,offer2907),(130545625,offer2908)]
  | 75 => [(7720,offer2909),(130554035,offer2910)]
  | 76 => [(130561756,offer2911)]
  | 77 => [(130561756,offer2912)]
  | 78 => [(130561756,offer2913)]
  | 79 => [(130561756,offer2913)]
  | 80 => [(130561756,offer2913)]
  | 81 => [(130561756,offer2913)]
  | 82 => [(130561756,offer2913)]
  | 83 => [(130561756,offer2913)]
  | 84 => [(130561756,offer2913)]
  | 85 => [(130561756,offer2913)]
  | 86 => [(130561756,offer2913)]
  | 87 => [(130561756,offer2913)]
  | 88 => [(130561756,offer2913)]
  | 89 => [(130561756,offer2913)]
  | 90 => [(130561756,offer2913)]
  | 91 => [(130561756,offer2913)]
  | 92 => [(130561756,offer2913)]
  | 93 => [(130561756,offer2913)]
  | 94 => [(130561756,offer2913)]
  | 95 => [(130561756,offer2913)]
  | _ => []
def cut35 : Cut := ⟨35,130561756,fun b => orders35 b.val⟩

end
end Frankl.Compact.Data
