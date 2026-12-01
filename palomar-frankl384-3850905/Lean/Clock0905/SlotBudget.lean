module

public import Clock0905.MarkedOrder

@[expose] public section

namespace Clock0905Private.SlotBudget
end Clock0905Private.SlotBudget
open Clock0905Private.SlotBudget

namespace Frankl.Clock0905
open Finset
noncomputable section

theorem rank_mono {m : ℕ} {f g : ℕ → ℝ} (h : ∀ r ≤ m, f r ≤ g r) :
    rankMean m f ≤ rankMean m g := by
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact sum_le_sum fun r hr => h r (Nat.le_of_lt_succ (mem_range.mp hr))

theorem rank_constant (m : ℕ) (x : ℝ) : rankMean m (fun _ => x) = x := by
  simp [rankMean,nsmul_eq_mul]; field_simp

theorem _root_.Clock0905Private.SlotBudget.slot_rank (m : ℕ) (f : ℕ → ℝ) :
    slotMean m (fun p => f p.1.val) = rankMean m f := by
  unfold slotMean
  simp only [Law.mean_const]
  simp [Law.mean,Law.uniform,← mul_sum,Fin.sum_univ_eq_sum_range,
    rankMean,div_eq_inv_mul]

theorem _root_.Clock0905Private.SlotBudget.slot_other (m : ℕ) (f : ℕ → ℝ) :
    slotMean m (fun p => f (exchangeSlots p).1.val) = rankMean m f :=
  (slotMean_swap m (fun p => f p.1.val)).trans (slot_rank m f)

theorem slot_sub (m : ℕ) (f g : Fin (m+1) × Fin (m+2) → ℝ) :
    slotMean m (fun p => f p - g p) = slotMean m f - slotMean m g := by
  simp [slotMean,Law.mean_sub]

theorem slot_past (m : ℕ) (g c : ℕ → ℝ) (L : ℝ) :
    slotMean m (fun p => g p.1.val - c (exchangeSlots p).1.val * L) =
      rankMean m g - rankMean m c * L := by
  rw [slot_sub,slot_rank,slot_other m (fun r => c r * L)]
  simp [rankMean, ← sum_mul]; ring

theorem slot_future (m : ℕ) (A : ℕ → ℝ) :
    slotMean m (fun p => -A p.1.val) = -rankMean m A := by
  rw [slot_rank m (fun r => -A r)]; simp [rankMean,neg_div]

/-- The within-stage part of the adaptive row, for an arbitrary number of
other labels. Monotone gain and antitone input are required only on real ranks. -/
theorem slot_current {m : ℕ} (g c A : ℕ → ℝ) (prior L : ℝ)
    (lo : ∀ r ≤ m, prior ≤ g r) (hc : ∀ r ≤ m, 0 ≤ c r) (hL : 0 ≤ L)
    (anti : ∀ r < m, A (r+1) ≤ A r) :
    prior/2 - rankMean m c * L - rankMean m A/2 ≤ slotMean m (fun p =>
      if p.2 ≤ p.1.castSucc then -A p.1.val else g p.1.val - c (exchangeSlots p).1.val * L) := by
  have h := slot_charge g (fun r => c r * L) prior lo (fun r hr => mul_nonneg (hc r hr) hL)
  have eq : rankMean m (fun r => c r * L) = rankMean m c * L := by simp [rankMean,← sum_mul]; ring
  rw [eq] at h
  have a := (afterMean_bounds m (fun r => -A r) (fun r hr => neg_le_neg (anti r hr))).1
  simp only [afterMean,rankMean,mul_neg,sum_neg_distrib,neg_div] at a
  let x := fun (p : Fin (m+1) × Fin (m+2)) => if p.2 ≤ p.1.castSucc then (0:ℝ)
    else g p.1.val - c (exchangeSlots p).1.val * L
  let y := fun (p : Fin (m+1) × Fin (m+2)) => if p.2 ≤ p.1.castSucc then A p.1.val else 0
  have extn : (fun p : Fin (m+1) × Fin (m+2) =>
      if p.2 ≤ p.1.castSucc then -A p.1.val else g p.1.val - c (exchangeSlots p).1.val * L) =
      fun p => x p - y p := by funext p; dsimp [x,y]; split <;> simp
  rw [extn,slot_sub,show slotMean m y = afterMean m A from slot_after_mean m A]
  change prior/2 - rankMean m c * L ≤ slotMean m x at h
  unfold afterMean rankMean at *
  linarith only [a,h]

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.slot_current
