import Mathlib

namespace BoxLimit

variable {ι : Type*} [Fintype ι]

/-- Free probability for the union of two random boxes in a fixed block. -/
def freeJoin (u v l r : ℝ) : ℝ := u*v + u*r + l*v

/-- The two same-colour comparisons and the mixed comparison imply the bound
    on the limiting dimensions of three unions of boxes. -/
theorem dimension_bound
    (w u v l r : ι → ℝ) (D L : ℝ)
    (hw : ∀ i, 0 ≤ w i) (hu : ∀ i, 0 ≤ u i) (hv : ∀ i, 0 ≤ v i)
    (hA : ∑ i, w i * freeJoin (u i) (u i) (l i) (l i) ≤ ∑ i, w i * u i)
    (hB : ∑ i, w i * freeJoin (v i) (v i) (r i) (r i) ≤ ∑ i, w i * v i)
    (hD : ∑ i, w i * freeJoin (u i) (v i) (l i) (r i) ≤ D)
    (hL : ∀ i, (1-l i-u i/2)+(1-r i-v i/2) ≤ 2*L) :
    (3-4*L) * ((∑ i, w i*u i) + (∑ i, w i*v i)) ≤ 2*D := by
  classical
  have hsum : (∑ i, w i * ((3-4*L)*(u i+v i)
      + u i - freeJoin (u i) (u i) (l i) (l i)
      + v i - freeJoin (v i) (v i) (r i) (r i))) ≤
      ∑ i, 2*(w i * freeJoin (u i) (v i) (l i) (r i)) := by
    apply Finset.sum_le_sum
    intro i _
    have hn := mul_nonneg (mul_nonneg (hw i) (add_nonneg (hu i) (hv i)))
        (sub_nonneg.mpr (hL i))
    dsimp [freeJoin]
    nlinarith only [hn]
  have eqA : (∑ i, w i * ((3-4*L)*(u i+v i)
      + u i - freeJoin (u i) (u i) (l i) (l i)
      + v i - freeJoin (v i) (v i) (r i) (r i))) =
      (3-4*L)*((∑ i, w i*u i)+(∑ i, w i*v i))
      + (∑ i, w i*u i) - (∑ i, w i * freeJoin (u i) (u i) (l i) (l i))
      + (∑ i, w i*v i) - (∑ i, w i * freeJoin (v i) (v i) (r i) (r i)) := by
    simp only [mul_add, Finset.mul_sum, ← Finset.sum_add_distrib,
      ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring
  rw [eqA, ← Finset.mul_sum] at hsum
  -- The signs of the two same-colour differences are nonpositive.
  -- Rearrange the identity using their negatives.
  linarith

end BoxLimit
