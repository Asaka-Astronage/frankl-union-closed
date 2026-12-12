import Bridge
namespace Real4
open WP2 Control
-- Compare directly in raw row counts. No abstract Stats hypotheses.
def peak (F : Family) :=
  max (max (score F hit1) (score F hit2)) (max (score F hit4) (score F hit8))
theorem raw (F : Family) (u : UC F) (pos : 0 < b F) (lt : b F < N F)
    (fail : 3 * (b F + peak F) ≤ 4*N F) :
    3*b F + 12 + 5*(N F % 3) ≤ 2*N F := by
  let x : Stats := ⟨N F,b F,4,peak F,2*N F-(peak F+b F)⟩
  have r : Realizes x := by
    refine ⟨F,u,rfl,rfl,rfl,?_⟩
    simp only [x,Bound,peak]
    omega
  have v : eligible x := by simp only [eligible,x]; omega
  have bad : 3*x.s ≥ 2*x.N := by simp only [x]; omega
  have g := direct x r v bad
  simp only [stronger,x,padding] at g
  split at g <;> try split at g
  all_goals omega
#print axioms raw
end Real4
