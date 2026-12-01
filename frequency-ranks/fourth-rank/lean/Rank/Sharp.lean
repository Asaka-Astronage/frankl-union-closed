import Rank.Basic

namespace NagelRank
open Finset

/-- All eight head-only rows, and the five rows with the full head and at least
three of the four low points. -/
def sharpFamily : Family (Fin 7) :=
  let H : Finset (Fin 7) := {0,1,2}
  H.powerset ∪ (univ.filter (fun i : Fin 7 => 3 ≤ i.val)).image (fun i => univ.erase i)
    ∪ {univ}

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem sharpFamily_spec : Closed sharpFamily ∧ Separates sharpFamily ∧
    (support sharpFamily).card = 7 ∧ sharpFamily.card = 13 ∧ fourth sharpFamily = 4 := by
  unfold Closed Separates
  refine ⟨?_,?_,?_,?_,?_⟩ <;> decide +kernel

end NagelRank
#print axioms NagelRank.sharpFamily_spec
