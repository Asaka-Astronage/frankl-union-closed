module

public import Book
public import CompactData.Offers159
public import CompactData.Offers160
public import CompactData.Offers161
public import CompactData.Offers162
public import CompactData.Offers163

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders30 : ℕ → Bids
  | 30 => [(112133452,offer2549)]
  | 31 => [(112133452,offer2550)]
  | 32 => [(40310672,offer2551),(71819196,offer2552),(3584,offer2553)]
  | 33 => [(72604464,offer2554),(39525235,offer2555),(3753,offer2556)]
  | 34 => [(112133452,offer2557)]
  | 35 => [(112133452,offer2558)]
  | 36 => [(112133452,offer2559)]
  | 37 => [(112133452,offer2560)]
  | 38 => [(112127664,offer2561),(5788,offer2562)]
  | 39 => [(27417607,offer2563),(84715846,offer2564)]
  | 40 => [(11352,offer2565),(112122100,offer2566)]
  | 41 => [(7249,offer2567),(112126203,offer2568)]
  | 42 => [(201,offer2569),(112133252,offer2570)]
  | 43 => [(8812,offer2571),(112124640,offer2572)]
  | 44 => [(112133452,offer2573)]
  | 45 => [(112133452,offer2574)]
  | 46 => [(112133452,offer2575)]
  | 47 => [(112133452,offer2576)]
  | 48 => [(112130239,offer2577),(3214,offer2578)]
  | 49 => [(112120158,offer2579),(13294,offer2580)]
  | 50 => [(112133452,offer2581)]
  | 51 => [(112133452,offer2582)]
  | 52 => [(112133452,offer2583)]
  | 53 => [(112133452,offer2584)]
  | 54 => [(112133452,offer2585)]
  | 55 => [(112133452,offer2586)]
  | 56 => [(112133452,offer2587)]
  | 57 => [(112133452,offer2588)]
  | 58 => [(112133452,offer2589)]
  | 59 => [(112133452,offer2590)]
  | 60 => [(112133452,offer2591)]
  | 61 => [(112133452,offer2592)]
  | 62 => [(112133452,offer2593)]
  | 63 => [(112133452,offer2594)]
  | 64 => [(112133452,offer2595)]
  | 65 => [(112133452,offer2596)]
  | 66 => [(112133452,offer2597)]
  | 67 => [(112133452,offer2598)]
  | 68 => [(112133452,offer2599)]
  | 69 => [(112133452,offer2600)]
  | 70 => [(112133452,offer2601)]
  | 71 => [(112133452,offer2602)]
  | 72 => [(112133450,offer2603),(3,offer2604)]
  | 73 => [(4068,offer2605),(112129384,offer2606)]
  | 74 => [(12568,offer2607),(112120884,offer2608)]
  | 75 => [(8674,offer2609),(112124778,offer2610)]
  | 76 => [(112133452,offer2611)]
  | 77 => [(112133452,offer2612)]
  | 78 => [(112133452,offer2613)]
  | 79 => [(112133452,offer2613)]
  | 80 => [(112133452,offer2613)]
  | 81 => [(112133452,offer2613)]
  | 82 => [(112133452,offer2613)]
  | 83 => [(112133452,offer2613)]
  | 84 => [(112133452,offer2613)]
  | 85 => [(112133452,offer2613)]
  | 86 => [(112133452,offer2613)]
  | 87 => [(112133452,offer2613)]
  | 88 => [(112133452,offer2613)]
  | 89 => [(112133452,offer2613)]
  | 90 => [(112133452,offer2613)]
  | 91 => [(112133452,offer2613)]
  | 92 => [(112133452,offer2613)]
  | 93 => [(112133452,offer2613)]
  | 94 => [(112133452,offer2613)]
  | 95 => [(112133452,offer2613)]
  | _ => []
def cut30 : Cut := ⟨30,112133452,fun b => orders30 b.val⟩

end
end Frankl.Compact.Data
