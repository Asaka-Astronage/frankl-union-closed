module

public import Conditioning
public import Mathlib.GroupTheory.Perm.Fin
public import Mathlib.Order.Interval.Finset.Fin

@[expose] public section

namespace Clock0905Private.CutRanks
end Clock0905Private.CutRanks
open Clock0905Private.CutRanks

namespace Frankl.Clock0905
open Finset
noncomputable section

/-- Remove the cut (label zero) from a uniformly permuted block. The rank of
the cut and the order of the remaining labels are independent uniform draws. -/
theorem uniform_insert (n : ℕ) (f : Equiv.Perm (Fin (n+2)) → ℝ) :
    (Law.uniform _).mean f = (Law.uniform (Fin (n+2))).mean fun k =>
      (Law.uniform (Equiv.Perm (Fin (n+1)))).mean fun σ =>
        f (Equiv.Perm.decomposeFin'Symm k σ) := by
  let e := @Equiv.Perm.decomposeFin' n
  have card := Fintype.card_congr e
  rw [Fintype.card_prod] at card
  simp only [Law.mean, Law.uniform, ← mul_sum]
  rw [card, Nat.cast_mul, ← e.symm.sum_comp f, Fintype.sum_prod_type]
  simp only [mul_sum, mul_assoc, one_div, mul_inv_rev]
  apply sum_congr rfl
  intro k _
  apply sum_congr rfl
  intro σ _
  change _ * (_ * f (e.symm (k,σ))) = _ * (_ * f (e.symm (k,σ)))
  ring

/-- The designated coordinate has rank r after deletion of the marker. -/
theorem cut_first_iff {n : ℕ} (k : Fin (n+2)) (σ : Equiv.Perm (Fin (n+1)))
    (i : Fin (n+1)) :
    Equiv.Perm.decomposeFin'Symm k σ 0 < Equiv.Perm.decomposeFin'Symm k σ i.succ ↔
      k ≤ (σ i).castSucc := by simp [Fin.lt_succAbove_iff_le_castSucc]

def cutFirst {m : ℕ} (r : Fin (m+1)) : ℝ := ((r:ℕ)+1:ℝ)/(m+2)

theorem after_cut_average {m : ℕ} (r : Fin (m+1)) (a : ℝ) :
    (Law.uniform (Fin (m+2))).mean (fun k => if k ≤ r.castSucc then a else 0) =
      cutFirst r * a := by
  unfold Law.mean Law.uniform cutFirst
  simp only [← mul_sum, Fintype.card_fin, Nat.cast_add, Nat.cast_ofNat]
  rw [← sum_filter]
  have eq : univ.filter (fun k => k ≤ r.castSucc) = Iic r.castSucc := by ext; simp
  rw [eq, sum_const, Fin.card_Iic]
  simp [nsmul_eq_mul, Fin.val_castSucc]
  ring

theorem before_cut_average {m : ℕ} (r : Fin (m+1)) (a : ℝ) :
    (Law.uniform (Fin (m+2))).mean (fun k => if k ≤ r.castSucc then 0 else a) =
      (1-cutFirst r) * a := by
  have h := (Law.uniform (Fin (m+2))).mean_sub (fun _ => a)
    (fun k => if k ≤ r.castSucc then a else 0)
  rw [Law.mean_const, after_cut_average] at h
  have eq : (fun k : Fin (m+2) => a - (if k ≤ r.castSucc then a else 0)) =
      fun k => if k ≤ r.castSucc then 0 else a := by funext k; split <;> simp
  rw [eq] at h
  linarith

/-- Mean over all possible designated-coordinate ranks among the other labels. -/
def rankMean (m : ℕ) (f : ℕ → ℝ) := (∑ r ∈ range (m+1), f r)/((m:ℝ)+1)

/-- Contribution on the event that the cut is reached before the coordinate. -/
def afterMean (m : ℕ) (f : ℕ → ℝ) :=
  rankMean m (fun r => ((r:ℝ)+1)/((m:ℝ)+2)*f r)

theorem _root_.Clock0905Private.CutRanks.parts (m : ℕ) (f : ℕ → ℝ) :
    (∑ r ∈ range (m+1), (2*(r:ℝ)-m)*f r) =
    ∑ r ∈ range m, ((r:ℝ)+1)*(m-r:ℝ)*(f (r+1)-f r) := by
  let w (r : ℕ) : ℝ := (r:ℝ)*(m+1-r:ℝ)
  have tel (k : ℕ) :
      (∑ r ∈ range (k+1), (2*(r:ℝ)-m)*f r) =
      (∑ r ∈ range k, w (r+1)*(f (r+1)-f r)) - w (k+1)*f k := by
    induction k with
    | zero => simp [w]
    | succ k ih =>
      rw [sum_range_succ _ (k+1), ih, sum_range_succ _ k]
      push_cast [w]; ring
  simpa [w] using tel m

theorem _root_.Clock0905Private.CutRanks.tilt_identity (m : ℕ) (f : ℕ → ℝ) :
    (2*afterMean m f-rankMean m f)*(((m:ℝ)+1)*(m+2)) =
    ∑ r ∈ range m, ((r:ℝ)+1)*(m-r:ℝ)*(f (r+1)-f r) := by
  rw [← parts]
  unfold afterMean rankMean
  field_simp
  simp only [mul_sum, ← sum_sub_distrib]
  apply sum_congr rfl
  intro r _
  field_simp
  ring

theorem afterMean_bounds (m : ℕ) (f : ℕ → ℝ)
    (inc : ∀ r < m, f r ≤ f (r+1)) :
    0 ≤ 2*afterMean m f-rankMean m f ∧
      2*afterMean m f-rankMean m f ≤ (f m-f 0)/4 := by
  have den : 0 < ((m:ℝ)+1)*(m+2) := by positivity
  have idn := tilt_identity m f
  have nonneg (r : ℕ) (h : r ∈ range m) : 0 ≤ ((m:ℝ)-r) := by
    exact sub_nonneg.mpr (Nat.cast_le.mpr (mem_range.mp h).le)
  have bound (r : ℕ) : ((r:ℝ)+1)*(m-r:ℝ) ≤ (((m:ℝ)+1)*(m+2))/4 := by
    nlinarith only [sq_nonneg ((m:ℝ)-2*r-1), Nat.cast_nonneg (α:=ℝ) m]
  constructor
  · apply nonneg_of_mul_nonneg_left _ den
    rw [idn]
    exact sum_nonneg fun r hr => mul_nonneg (mul_nonneg (by positivity) (nonneg r hr))
      (sub_nonneg.mpr (inc r (mem_range.mp hr)))
  · apply (mul_le_mul_iff_of_pos_right den).mp
    rw [idn]
    calc
      _ ≤ ∑ r ∈ range m, ((((m:ℝ)+1)*(m+2))/4)*(f (r+1)-f r) :=
        sum_le_sum fun r hr => mul_le_mul_of_nonneg_right (bound r)
          (sub_nonneg.mpr (inc r (mem_range.mp hr)))
      _ = _ := by rw [← mul_sum, sum_range_sub]; ring

theorem afterMean_const (m : ℕ) (a : ℝ) : afterMean m (fun _ => a) = a/2 := by
  have h := afterMean_bounds m (fun _ => a) (fun _ _ => le_rfl)
  have u : rankMean m (fun _ => a) = a := by simp [rankMean, nsmul_eq_mul]; field_simp
  rw [u] at h
  linarith only [h.1,h.2]

/-- On the read-before-cut triangle every lower bound on the gain receives
half the interval length. The cost of forced absence can depend on the cut. -/
theorem prefix_half {m : ℕ} (f : ℕ → ℝ) (v : ℝ) (lo : ∀ r ≤ m, v ≤ f r) :
    v/2 ≤ rankMean m (fun r => (1-((r:ℝ)+1)/(m+2))*f r) := by
  have eq : rankMean m (fun r => (1-((r:ℝ)+1)/(m+2))*v) = v/2 := by
    have h := afterMean_const m v
    have sub : rankMean m (fun r => (1-((r:ℝ)+1)/(m+2))*v) =
        rankMean m (fun _ => v) - afterMean m (fun _ => v) := by
      simp only [rankMean, afterMean, sub_mul, one_mul, sum_sub_distrib, sub_div]
    rw [sub,h]
    simp [rankMean,nsmul_eq_mul]; field_simp; ring
  rw [← eq]
  apply div_le_div_of_nonneg_right _ (by positivity)
  apply sum_le_sum
  intro r hr
  have le := Nat.cast_le (α:=ℝ).mpr (Nat.le_of_lt_succ (mem_range.mp hr))
  exact mul_le_mul_of_nonneg_left (lo r (Nat.le_of_lt_succ (mem_range.mp hr)))
    (sub_nonneg.mpr ((div_le_one (by positivity)).mpr (by linarith)))

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.afterMean_bounds
#print axioms Frankl.Clock0905.uniform_insert
