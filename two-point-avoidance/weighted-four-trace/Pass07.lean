import Sync
import Pass06
namespace WP2
theorem strictGap (x : Stats) (d : Decomposition x) (link : Links x d)
    (v : eligible x) (bad : ¬ 3*x.s < 2*x.N) :
    3*x.b + padding x.N + 3 ≤ 2*x.N := by
  have h := residueGap x d v bad
  have ne := edgeImpossible x d link v bad
  by_cases h₁ : x.N % 3 = 1
  · simp only [padding, ite_eq_left h₁] at h ne ⊢
    omega
  · by_cases h₂ : x.N % 3 = 2
    · simp only [padding, ite_eq_right h₁, ite_eq_left h₂] at h ne ⊢
      omega
    · simp only [padding, ite_eq_right h₁, ite_eq_right h₂] at h ne ⊢
      omega

#print axioms strictGap
end WP2
