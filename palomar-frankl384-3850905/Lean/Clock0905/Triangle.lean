module

public import Clock0905.CutRanks

@[expose] public section

namespace Clock0905Private.Triangle
end Clock0905Private.Triangle
open Clock0905Private.Triangle

namespace Frankl.Clock0905
open Finset
noncomputable section

/-- Exchange the two distinguished labels. The first rank ignores the second
label, and the second rank includes the first label. -/
def exchangeSlots {m : ℕ} (p : Fin (m+1) × Fin (m+2)) : Fin (m+1) × Fin (m+2) :=
  if h : p.2.val ≤ p.1.val then
    (⟨p.2.val, by omega⟩, p.1.succ)
  else (⟨p.2.val-1, by omega⟩, p.1.castSucc)

theorem exchange_twice {m : ℕ} (p : Fin (m+1) × Fin (m+2)) :
    exchangeSlots (exchangeSlots p) = p := by
  rcases p with ⟨r,k⟩
  by_cases h : k.val ≤ r.val
  · simp [exchangeSlots,h,show ¬r.val+1 ≤ k.val by omega]
  · have pos : 0 < k.val := by omega
    have le : r.val ≤ k.val-1 := by omega
    apply Prod.ext <;> apply Fin.ext <;> simp [exchangeSlots,h,le] ; omega

def slotSwap (m : ℕ) : Equiv.Perm (Fin (m+1) × Fin (m+2)) :=
  ⟨exchangeSlots,exchangeSlots,exchange_twice,exchange_twice⟩

def slotMean (m : ℕ) (f : Fin (m+1) × Fin (m+2) → ℝ) :=
  (Law.uniform (Fin (m+1))).mean fun r => (Law.uniform (Fin (m+2))).mean fun k => f (r,k)

theorem slotMean_swap (m : ℕ) (f : Fin (m+1) × Fin (m+2) → ℝ) :
    slotMean m (f ∘ exchangeSlots) = slotMean m f := by
  have h := Equiv.sum_comp (slotSwap m) f
  simp only [Fintype.sum_prod_type] at h
  change (∑ r, ∑ k, f (exchangeSlots (r,k))) = ∑ r, ∑ k, f (r,k) at h
  simp only [slotMean, Law.uniform, Law.mean, Function.comp_apply, ← mul_sum]
  rw [h]

theorem _root_.Clock0905Private.Triangle.uniform_rank (m : ℕ) (f : ℕ → ℝ) :
    (Law.uniform (Fin (m+1))).mean (fun r => f r.val) = rankMean m f := by
  simp only [Law.uniform, Law.mean, ← mul_sum, Fintype.card_fin, Nat.cast_add, Nat.cast_one,
    Fin.sum_univ_eq_sum_range, rankMean, div_eq_inv_mul, mul_one]

/-- Dynamic charge with the full endpoint debit. The debit is evaluated at
the cut rank after deleting the coordinate, hence on its usual marginal. -/
theorem slot_charge {m : ℕ} (g c : ℕ → ℝ) (prior : ℝ)
    (lo : ∀ r ≤ m, prior ≤ g r) (hc : ∀ r ≤ m, 0 ≤ c r) :
    prior/2 - rankMean m c ≤ slotMean m (fun p =>
      if p.2 ≤ p.1.castSucc then 0 else g p.1.val - c (exchangeSlots p).1.val) := by
  let U := Law.uniform (Fin (m+1))
  let V := Law.uniform (Fin (m+2))
  let gain := fun (p : Fin (m+1) × Fin (m+2)) =>
    if p.2 ≤ p.1.castSucc then 0 else g p.1.val
  let charge := fun (p : Fin (m+1) × Fin (m+2)) => c p.1.val
  have a : prior/2 ≤ slotMean m gain := by
    change prior/2 ≤ U.mean (fun r => V.mean (fun k => if k ≤ r.castSucc then 0 else g r.val))
    simp_rw [show ∀ r : Fin (m+1), V.mean (fun k => if k ≤ r.castSucc then 0 else g r.val) =
      (1-cutFirst r)*g r.val from fun r => before_cut_average r _]
    unfold U cutFirst
    exact (uniform_rank m (fun r => (1-((r:ℝ)+1)/(m+2))*g r)).symm ▸ prefix_half g prior lo
  have b : slotMean m (charge ∘ exchangeSlots) = rankMean m c := by
    rw [slotMean_swap]; simpa [slotMean,charge] using uniform_rank m c
  rw [← b]
  apply (sub_le_sub_right a _).trans
  unfold slotMean
  rw [← Law.mean_sub]
  apply Law.mean_mono; intro r
  rw [← Law.mean_sub]
  apply Law.mean_mono; intro k
  dsimp only [gain,charge, Function.comp_apply]
  split_ifs
  · simpa using hc _ (Nat.le_of_lt_succ (exchangeSlots (r,k)).1.isLt)
  · rfl

theorem _root_.Clock0905Private.Triangle.afterMean_sub (m : ℕ) (f g : ℕ → ℝ) :
    afterMean m (fun r => f r-g r) = afterMean m f - afterMean m g := by
  simp [afterMean,rankMean,mul_sub,sum_sub_distrib,sub_div]

/-- Discrete current-interval surplus of insideBudget. A is the actual
remaining input and C a uniform lower bound on the shared-history bonus. -/
theorem inside_triangle (m : ℕ) (D G A : ℕ → ℝ) (C L U : ℝ)
    (hDG : ∀ r < m, D r + G r ≤ D (r+1) + G (r+1))
    (hG : ∀ r < m, G r ≤ G (r+1)) (hA : ∀ r < m, A (r+1) ≤ A r)
    (left : L ≤ G 0) (right : G m ≤ U) :
    (rankMean m D - rankMean m A)/2 + C/2 - (U-L)/8 ≤
      afterMean m (fun r => D r+C-A r) := by
  have h := (afterMean_bounds m _ hDG).1
  have j := (afterMean_bounds m _ hG).2
  have k := (afterMean_bounds m (fun r => -A r) (fun r hr => neg_le_neg (hA r hr))).1
  simp only [afterMean,rankMean,mul_add,sum_add_distrib,mul_neg,sum_neg_distrib,add_div,neg_div] at h k
  rw [afterMean_sub]
  have hc := afterMean_const m C
  simp only [afterMean,rankMean,mul_add,sum_add_distrib,add_div] at j hc ⊢
  linarith only [h,j,k,hc,left,right]

theorem slot_after_mean (m : ℕ) (f : ℕ → ℝ) :
    slotMean m (fun p => if p.2 ≤ p.1.castSucc then f p.1.val else 0) = afterMean m f := by
  unfold slotMean
  simp_rw [after_cut_average]
  exact uniform_rank m (fun r => ((r:ℝ)+1)/(m+2)*f r)

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.slot_charge
#print axioms Frankl.Clock0905.inside_triangle
