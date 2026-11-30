module

public import Book
public import CompactData.Offers175
public import CompactData.Offers176
public import CompactData.Offers177
public import CompactData.Offers178

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders34 : ℕ → Bids
  | 34 => [(127349572,offer2801)]
  | 35 => [(127349572,offer2802)]
  | 36 => [(127349572,offer2803)]
  | 37 => [(127349572,offer2804)]
  | 38 => [(127346413,offer2805),(3159,offer2806)]
  | 39 => [(127343061,offer2807),(6510,offer2808)]
  | 40 => [(48621482,offer2809),(78728090,offer2810)]
  | 41 => [(25588330,offer2811),(101761242,offer2812)]
  | 42 => [(204,offer2813),(34730976,offer2814),(92618391,offer2815)]
  | 43 => [(34885873,offer2816),(20808922,offer2817),(71654777,offer2818)]
  | 44 => [(127339518,offer2819),(10054,offer2820)]
  | 45 => [(127344466,offer2821),(5105,offer2822)]
  | 46 => [(127349572,offer2823)]
  | 47 => [(127349572,offer2824)]
  | 48 => [(127349572,offer2825)]
  | 49 => [(127349572,offer2826)]
  | 50 => [(127349572,offer2827)]
  | 51 => [(127349572,offer2828)]
  | 52 => [(127349572,offer2829)]
  | 53 => [(127349572,offer2830)]
  | 54 => [(127349572,offer2831)]
  | 55 => [(127349572,offer2832)]
  | 56 => [(127349572,offer2833)]
  | 57 => [(127349572,offer2834)]
  | 58 => [(127349572,offer2835)]
  | 59 => [(127349572,offer2836)]
  | 60 => [(127349572,offer2837)]
  | 61 => [(127349572,offer2838)]
  | 62 => [(127349572,offer2839)]
  | 63 => [(127349572,offer2840)]
  | 64 => [(127349572,offer2841)]
  | 65 => [(127349572,offer2842)]
  | 66 => [(127349572,offer2843)]
  | 67 => [(127349572,offer2844)]
  | 68 => [(127349572,offer2845)]
  | 69 => [(127349572,offer2846)]
  | 70 => [(127349572,offer2847)]
  | 71 => [(127349572,offer2848)]
  | 72 => [(127349572,offer2849)]
  | 73 => [(127349572,offer2850)]
  | 74 => [(15000,offer2851),(127334572,offer2852)]
  | 75 => [(7849,offer2853),(127341723,offer2854)]
  | 76 => [(127349572,offer2855)]
  | 77 => [(127349572,offer2856)]
  | 78 => [(127349572,offer2857)]
  | 79 => [(127349572,offer2857)]
  | 80 => [(127349572,offer2857)]
  | 81 => [(127349572,offer2857)]
  | 82 => [(127349572,offer2857)]
  | 83 => [(127349572,offer2857)]
  | 84 => [(127349572,offer2857)]
  | 85 => [(127349572,offer2857)]
  | 86 => [(127349572,offer2857)]
  | 87 => [(127349572,offer2857)]
  | 88 => [(127349572,offer2857)]
  | 89 => [(127349572,offer2857)]
  | 90 => [(127349572,offer2857)]
  | 91 => [(127349572,offer2857)]
  | 92 => [(127349572,offer2857)]
  | 93 => [(127349572,offer2857)]
  | 94 => [(127349572,offer2857)]
  | 95 => [(127349572,offer2857)]
  | _ => []
def cut34 : Cut := ⟨34,127349572,fun b => orders34 b.val⟩

end
end Frankl.Compact.Data
