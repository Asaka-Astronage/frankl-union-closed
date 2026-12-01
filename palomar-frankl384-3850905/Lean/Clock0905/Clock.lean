module

public import Law
public import Mathlib.Logic.Equiv.Prod

@[expose] public section

namespace Frankl.Clock0905
open Finset
noncomputable section

variable {S : ℕ} [NeZero S]

def stageLaw (c : Fin S → ℕ) (hc : ∀ k, 0 < c k) : Law (Fin S) where
  mass k := (c k : ℝ) / ∑ j, (c j : ℝ)
  nonneg k := by positivity
  total := by
    rw [← sum_div, div_self]
    exact ne_of_gt (sum_pos (fun i _ => Nat.cast_pos.mpr (hc i)) univ_nonempty)

def columnWeight (c : Fin S → ℕ) (hc : ∀ k, 0 < c k) (k : Fin S) : ℝ :=
  S * (stageLaw c hc).mass k

theorem sum_weights (c : Fin S → ℕ) (hc : ∀ k, 0 < c k) :
    ∑ k, columnWeight c hc k = S := by
  simp [columnWeight, ← mul_sum, Law.total]

variable {I B : Type*} [Fintype I] [DecidableEq I] [Fintype B]

/-- Independent stage labels with an arbitrary finite law, including unequal stage lengths. -/
def labelLaw (I : Type*) [Fintype I] [DecidableEq I] (p : Law B) : Law (I → B) where
  mass θ := ∏ i, p.mass (θ i)
  nonneg _ := prod_nonneg fun _ _ => p.nonneg _
  total := by rw [← Fintype.prod_sum]; simp [p.total]

theorem split_labels (p : Law B) (i : I) (f : (I → B) → ℝ) :
    (labelLaw I p).mean f = p.mean fun b =>
      (labelLaw {j : I // j ≠ i} p).mean fun θ => f ((Equiv.funSplitAt i B).symm (b,θ)) := by
  classical
  let e := Equiv.funSplitAt i B
  unfold Law.mean labelLaw
  rw [← e.symm.sum_comp, Fintype.sum_prod_type]
  apply sum_congr rfl
  intro b _
  rw [mul_sum]
  apply sum_congr rfl
  intro θ _
  rw [← mul_assoc]
  congr 1
  change (∏ j, p.mass (e.symm (b, θ) j)) = p.mass b * ∏ j, p.mass (θ j)
  rw [Fintype.prod_eq_mul_prod_subtype_ne (fun j => p.mass (e.symm (b, θ) j)) i]
  congr 1
  · simp [e]
  · apply prod_congr rfl
    intro j _
    simp [e, j.property]

theorem weighted_split (c : Fin S → ℕ) (hc : ∀ k, 0 < c k) (i : I)
    (f : (I → Fin S) → ℝ) :
    (labelLaw I (stageLaw c hc)).mean f = ∑ b, columnWeight c hc b *
      ((1 / (S : ℝ)) * (labelLaw {j : I // j ≠ i} (stageLaw c hc)).mean
        (fun θ => f ((Equiv.funSplitAt i (Fin S)).symm (b,θ)))) := by
  rw [split_labels (stageLaw c hc) i, Law.mean]
  apply sum_congr rfl
  intro b _
  unfold columnWeight
  have hs : (S:ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne S)
  field_simp

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.weighted_split
