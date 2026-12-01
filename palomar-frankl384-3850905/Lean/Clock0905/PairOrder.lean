module

public import Conditioning

@[expose] public section

namespace Frankl.Clock0905
open Finset
noncomputable section
variable {Ω K T : Type*} [Fintype Ω] [Fintype K] [Fintype T] [DecidableEq K] [DecidableEq T]

def leftHinge (t x : ℝ) := max 0 (t - x) / t

theorem hinge_jensen (p : Law Ω) (x : Ω → ℝ) {t : ℝ} (ht : 0 < t) :
    leftHinge t (p.mean x) ≤ p.mean (leftHinge t ∘ x) := by
  have hn := p.mean_nonneg (f := fun i => max 0 (t - x i)) fun _ => le_max_left .. 
  have hl := p.mean_mono (f := fun i => t - x i) fun i => le_max_right 0 (t - x i)
  rw [p.mean_sub, p.mean_const] at hl
  have h := div_le_div_of_nonneg_right (max_le hn hl) ht.le
  simpa only [leftHinge, Function.comp_def, Law.mean, mul_div_assoc, sum_div] using h

theorem pairOrder (p : Law Ω) (fine : Ω → K) (coarse : K → T) (x : Ω → ℝ)
    {t : ℝ} (ht : 0 < t) :
    (p.map (coarse ∘ fine)).mean (fun k => leftHinge t ((p.given (coarse ∘ fine) k).mean x)) ≤
      (p.map fine).mean (fun k => leftHinge t ((p.given fine k).mean x)) := by
  rw [Law.map_mean (f := fine)]
  rw [← p.tower (coarse ∘ fine) ((fun k => leftHinge t ((p.given fine k).mean x)) ∘ fine)]
  apply Law.mean_mono
  intro k
  rw [← p.tower_refine fine coarse x k]
  exact hinge_jensen _ _ ht

/-- A knot at a grid node cannot be strictly inside the rounding cell. -/
theorem hinge_round {t l r p : ℝ} (hp : 0 ≤ p) (hp' : p ≤ 1) (hlr : l ≤ r)
    (side : r ≤ t ∨ t ≤ l) :
    leftHinge t ((1-p)*l+p*r) = (1-p)*leftHinge t l+p*leftHinge t r := by
  have h1 := mul_nonneg hp (sub_nonneg.mpr hlr)
  have h2 := mul_nonneg (sub_nonneg.mpr hp') (sub_nonneg.mpr hlr)
  rcases side with h | h
  · simp only [leftHinge, max_eq_right (show 0 ≤ t-l by linarith),
      max_eq_right (show 0 ≤ t-r by linarith),
      max_eq_right (show 0 ≤ t-((1-p)*l+p*r) by linarith only [h,h2])]
    ring
  · simp only [leftHinge, max_eq_left (show t-l ≤ 0 by linarith),
      max_eq_left (show t-r ≤ 0 by linarith),
      max_eq_left (show t-((1-p)*l+p*r) ≤ 0 by linarith only [h,h1])]
    simp

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.pairOrder
#print axioms Frankl.Clock0905.hinge_round
