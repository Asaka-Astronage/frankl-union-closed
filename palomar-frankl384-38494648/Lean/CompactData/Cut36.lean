module

public import Book
public import CompactData.Offers182
public import CompactData.Offers183
public import CompactData.Offers184
public import CompactData.Offers185

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders36 : ℕ → Bids
  | 36 => [(125486424,offer2914)]
  | 37 => [(125486424,offer2915)]
  | 38 => [(125486424,offer2916)]
  | 39 => [(125486424,offer2917)]
  | 40 => [(125476734,offer2918),(9690,offer2919)]
  | 41 => [(62806361,offer2920),(62680064,offer2921)]
  | 42 => [(205,offer2922),(76008428,offer2923),(49477791,offer2924)]
  | 43 => [(60975657,offer2925),(19424168,offer2926),(45086599,offer2927)]
  | 44 => [(125486424,offer2928)]
  | 45 => [(125486424,offer2929)]
  | 46 => [(125486424,offer2930)]
  | 47 => [(125486424,offer2931)]
  | 48 => [(125486424,offer2932)]
  | 49 => [(125486424,offer2933)]
  | 50 => [(125486424,offer2934)]
  | 51 => [(125486424,offer2935)]
  | 52 => [(125486424,offer2936)]
  | 53 => [(125486424,offer2937)]
  | 54 => [(125486424,offer2938)]
  | 55 => [(125486424,offer2939)]
  | 56 => [(125486424,offer2940)]
  | 57 => [(125486424,offer2941)]
  | 58 => [(125486424,offer2942)]
  | 59 => [(125486424,offer2943)]
  | 60 => [(125486424,offer2944)]
  | 61 => [(125486424,offer2945)]
  | 62 => [(125486424,offer2946)]
  | 63 => [(125486424,offer2947)]
  | 64 => [(125486424,offer2948)]
  | 65 => [(125486424,offer2949)]
  | 66 => [(125486424,offer2950)]
  | 67 => [(125486424,offer2951)]
  | 68 => [(125486424,offer2952)]
  | 69 => [(125486424,offer2953)]
  | 70 => [(125486424,offer2954)]
  | 71 => [(125486424,offer2955)]
  | 72 => [(125486424,offer2956)]
  | 73 => [(125486424,offer2957)]
  | 74 => [(125482739,offer2958),(1744,offer2959),(1941,offer2960)]
  | 75 => [(2006,offer2961),(7791,offer2962),(125476627,offer2963)]
  | 76 => [(125486424,offer2964)]
  | 77 => [(125486424,offer2965)]
  | 78 => [(125486424,offer2966)]
  | 79 => [(125486424,offer2966)]
  | 80 => [(125486424,offer2966)]
  | 81 => [(125486424,offer2966)]
  | 82 => [(125486424,offer2966)]
  | 83 => [(125486424,offer2966)]
  | 84 => [(125486424,offer2966)]
  | 85 => [(125486424,offer2966)]
  | 86 => [(125486424,offer2966)]
  | 87 => [(125486424,offer2966)]
  | 88 => [(125486424,offer2966)]
  | 89 => [(125486424,offer2966)]
  | 90 => [(125486424,offer2966)]
  | 91 => [(125486424,offer2966)]
  | 92 => [(125486424,offer2966)]
  | 93 => [(125486424,offer2966)]
  | 94 => [(125486424,offer2966)]
  | 95 => [(125486424,offer2966)]
  | _ => []
def cut36 : Cut := ⟨36,125486424,fun b => orders36 b.val⟩

end
end Frankl.Compact.Data
