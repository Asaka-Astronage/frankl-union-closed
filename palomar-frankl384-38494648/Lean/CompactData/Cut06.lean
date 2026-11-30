module

public import Book
public import CompactData.Offers030
public import CompactData.Offers031
public import CompactData.Offers032
public import CompactData.Offers033
public import CompactData.Offers034
public import CompactData.Offers035
public import CompactData.Offers036
public import CompactData.Offers037

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders6 : ℕ → Bids
  | 6 => [(73297889,offer495)]
  | 7 => [(73297889,offer496)]
  | 8 => [(73297889,offer497)]
  | 9 => [(73297889,offer498)]
  | 10 => [(73297889,offer499)]
  | 11 => [(73297889,offer500)]
  | 12 => [(73297889,offer501)]
  | 13 => [(73297889,offer502)]
  | 14 => [(73285545,offer503),(10595,offer504),(1749,offer505)]
  | 15 => [(23735,offer506),(60490485,offer507),(12783669,offer508)]
  | 16 => [(69534019,offer509),(3763870,offer510)]
  | 17 => [(73278185,offer511),(19704,offer512)]
  | 18 => [(73286215,offer513),(11675,offer514)]
  | 19 => [(73288980,offer515),(8910,offer516)]
  | 20 => [(73289974,offer517),(7915,offer518)]
  | 21 => [(73290986,offer519),(6903,offer520)]
  | 22 => [(73287153,offer521),(10736,offer522)]
  | 23 => [(73284299,offer523),(13590,offer524)]
  | 24 => [(73285059,offer525),(12830,offer526)]
  | 25 => [(72134638,offer527),(1163251,offer528)]
  | 26 => [(61393184,offer529),(11904706,offer530)]
  | 27 => [(52422340,offer531),(20875549,offer532)]
  | 28 => [(54826201,offer533),(18471688,offer534)]
  | 29 => [(43147217,offer535),(30150672,offer536)]
  | 30 => [(51483817,offer537),(21814072,offer538)]
  | 31 => [(37299078,offer539),(35998811,offer540)]
  | 32 => [(13824,offer541),(73284065,offer542)]
  | 33 => [(10584,offer543),(73287305,offer544)]
  | 34 => [(1276,offer545),(1416963,offer546),(71879650,offer547)]
  | 35 => [(14110984,offer548),(59169989,offer549),(16916,offer550)]
  | 36 => [(73297889,offer551)]
  | 37 => [(73297889,offer552)]
  | 38 => [(73297889,offer553)]
  | 39 => [(73297889,offer554)]
  | 40 => [(73297889,offer555)]
  | 41 => [(73297889,offer556)]
  | 42 => [(73297889,offer557)]
  | 43 => [(73297889,offer558)]
  | 44 => [(73297889,offer559)]
  | 45 => [(73297889,offer560)]
  | 46 => [(73297889,offer561)]
  | 47 => [(73297889,offer562)]
  | 48 => [(73297889,offer563)]
  | 49 => [(73297889,offer564)]
  | 50 => [(73297889,offer565)]
  | 51 => [(73297889,offer566)]
  | 52 => [(73297889,offer567)]
  | 53 => [(73297889,offer568)]
  | 54 => [(73297889,offer569)]
  | 55 => [(73297889,offer570)]
  | 56 => [(73297889,offer571)]
  | 57 => [(73297889,offer572)]
  | 58 => [(73297889,offer573)]
  | 59 => [(73297889,offer574)]
  | 60 => [(73297889,offer575)]
  | 61 => [(73297889,offer576)]
  | 62 => [(73297889,offer577)]
  | 63 => [(73297889,offer578)]
  | 64 => [(73297889,offer579)]
  | 65 => [(73297889,offer580)]
  | 66 => [(73297889,offer581)]
  | 67 => [(73297889,offer582)]
  | 68 => [(73297889,offer583)]
  | 69 => [(73297889,offer584)]
  | 70 => [(73297889,offer585)]
  | 71 => [(73297889,offer586)]
  | 72 => [(73297889,offer587)]
  | 73 => [(73297889,offer588)]
  | 74 => [(6456,offer589),(73291433,offer590)]
  | 75 => [(13088,offer591),(73284801,offer592)]
  | 76 => [(73297889,offer593)]
  | 77 => [(73297889,offer594)]
  | 78 => [(73297889,offer595)]
  | 79 => [(73297889,offer595)]
  | 80 => [(73297889,offer595)]
  | 81 => [(73297889,offer595)]
  | 82 => [(73297889,offer595)]
  | 83 => [(73297889,offer595)]
  | 84 => [(73297889,offer595)]
  | 85 => [(73297889,offer595)]
  | 86 => [(73297889,offer595)]
  | 87 => [(73297889,offer595)]
  | 88 => [(73297889,offer595)]
  | 89 => [(73297889,offer595)]
  | 90 => [(73297889,offer595)]
  | 91 => [(73297889,offer595)]
  | 92 => [(73297889,offer595)]
  | 93 => [(73297889,offer595)]
  | 94 => [(73297889,offer595)]
  | 95 => [(73297889,offer595)]
  | _ => []
def cut6 : Cut := ⟨6,73297889,fun b => orders6 b.val⟩

end
end Frankl.Compact.Data
