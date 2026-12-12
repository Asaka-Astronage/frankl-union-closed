import Sync
import Pass03
namespace WP2
theorem excludeNonFive (x : Stats) (d : Decomposition x)
    (v : eligible x) (bad : ¬ 3*x.s < 2*x.N)
    (upper : List Profile) (sub : ∀ f ∈ upper, f ∈ d.rest)
    (part : mass upper = x.b) (rem : x.b % 5 ≠ 0) :
    3*x.b + padding x.N + 3 ≤ 2*x.N := by
  have h := residueGap x d v bad
  have ne : 3*x.b + padding x.N ≠ 2*x.N := by
    intro edge
    have eq := (tightAtBoundary x d v bad edge).1
    have div := upperDiv d.rest upper eq sub
    omega
  by_cases h₁ : x.N % 3 = 1
  · simp only [padding, ite_eq_left h₁] at h ne ⊢
    omega
  · by_cases h₂ : x.N % 3 = 2
    · simp only [padding, ite_eq_right h₁, ite_eq_left h₂] at h ne ⊢
      omega
    · simp only [padding, ite_eq_right h₁, ite_eq_right h₂] at h ne ⊢
      omega

#print axioms excludeNonFive
end WP2
