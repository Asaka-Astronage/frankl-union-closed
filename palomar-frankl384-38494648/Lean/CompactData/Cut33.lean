module

public import Book
public import CompactData.Offers171
public import CompactData.Offers172
public import CompactData.Offers173
public import CompactData.Offers174
public import CompactData.Offers175

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders33 : ℕ → Bids
  | 33 => [(124155285,offer2741),(8214,offer2742),(4899,offer2743)]
  | 34 => [(124168397,offer2744)]
  | 35 => [(124168397,offer2745)]
  | 36 => [(124168397,offer2746)]
  | 37 => [(124168397,offer2747)]
  | 38 => [(124164832,offer2748),(3565,offer2749)]
  | 39 => [(124160020,offer2750),(8377,offer2751)]
  | 40 => [(33576246,offer2752),(90592151,offer2753)]
  | 41 => [(22089,offer2754),(124146308,offer2755)]
  | 42 => [(203,offer2756),(13698340,offer2757),(110469854,offer2758)]
  | 43 => [(6058938,offer2759),(9642,offer2760),(118099817,offer2761)]
  | 44 => [(124168397,offer2762)]
  | 45 => [(124168397,offer2763)]
  | 46 => [(124168397,offer2764)]
  | 47 => [(124168397,offer2765)]
  | 48 => [(124166036,offer2766),(2362,offer2767)]
  | 49 => [(124163250,offer2768),(5147,offer2769)]
  | 50 => [(124168397,offer2770)]
  | 51 => [(124168397,offer2771)]
  | 52 => [(124168397,offer2772)]
  | 53 => [(124168397,offer2773)]
  | 54 => [(124168397,offer2774)]
  | 55 => [(124168397,offer2775)]
  | 56 => [(124168397,offer2776)]
  | 57 => [(124168397,offer2777)]
  | 58 => [(124168397,offer2778)]
  | 59 => [(124168397,offer2779)]
  | 60 => [(124168397,offer2780)]
  | 61 => [(124168397,offer2781)]
  | 62 => [(124168397,offer2782)]
  | 63 => [(124168397,offer2783)]
  | 64 => [(124168397,offer2784)]
  | 65 => [(124168397,offer2785)]
  | 66 => [(124168397,offer2786)]
  | 67 => [(124168397,offer2787)]
  | 68 => [(124168397,offer2788)]
  | 69 => [(124168397,offer2789)]
  | 70 => [(124168397,offer2790)]
  | 71 => [(124168397,offer2791)]
  | 72 => [(124168397,offer2792)]
  | 73 => [(124168397,offer2793)]
  | 74 => [(14384,offer2794),(124154013,offer2795)]
  | 75 => [(8066,offer2796),(124160331,offer2797)]
  | 76 => [(124168397,offer2798)]
  | 77 => [(124168397,offer2799)]
  | 78 => [(124168397,offer2800)]
  | 79 => [(124168397,offer2800)]
  | 80 => [(124168397,offer2800)]
  | 81 => [(124168397,offer2800)]
  | 82 => [(124168397,offer2800)]
  | 83 => [(124168397,offer2800)]
  | 84 => [(124168397,offer2800)]
  | 85 => [(124168397,offer2800)]
  | 86 => [(124168397,offer2800)]
  | 87 => [(124168397,offer2800)]
  | 88 => [(124168397,offer2800)]
  | 89 => [(124168397,offer2800)]
  | 90 => [(124168397,offer2800)]
  | 91 => [(124168397,offer2800)]
  | 92 => [(124168397,offer2800)]
  | 93 => [(124168397,offer2800)]
  | 94 => [(124168397,offer2800)]
  | 95 => [(124168397,offer2800)]
  | _ => []
def cut33 : Cut := ⟨33,124168397,fun b => orders33 b.val⟩

end
end Frankl.Compact.Data
