module

public import Clock0905.Projection

@[expose] public section

namespace Frankl.Clock0905
open Finset Real
noncomputable section
variable {α : Type*} [LinearOrder α]

def cubeWeight (S : Finset (Finset α)) (R A : Finset α) (b : α → Finset α → ℝ) :=
  (∏ i ∈ A, (1-bias b A i)) * ∏ i ∈ addable S R A, (1+bias b A i)

variable (b : α → Finset α → ℝ) (hb : ∀ i P, b i P ∈ Set.Ico (0:ℝ) 1)
include hb in
theorem decoder_nonneg (A Y : Finset α) : 0 ≤ decoder b A Y := by
  apply prod_nonneg; intro i _
  split_ifs
  · exact sub_nonneg.mpr (hb i _).2.le
  · exact (hb i _).1

include hb in
theorem cubeWeight_pos (S : Finset (Finset α)) (R A : Finset α) : 0 < cubeWeight S R A b := by
  apply mul_pos
  · exact prod_pos fun i _ => sub_pos.mpr (hb i _).2
  · apply prod_pos; intro i _
    exact add_pos_of_pos_of_nonneg zero_lt_one (hb i _).1

include hb in
theorem row_mass (S : Finset (Finset α)) (hS : Closed S) (R : Finset α) {A : Finset α}
    (hA : A ∈ S) :
    cubeWeight S R A b ≤ ∑ Y ∈ S, if A ⊆ Y then decoder b A Y else 0 := by
  let J := addable S R A
  have sep {B : Finset α} (hB : B ∈ J.powerset) : Disjoint A B := by
    apply disjoint_left.mpr
    intro i hi h
    exact (mem_sdiff.mp (mem_filter.mp (mem_powerset.mp hB h)).1).2 hi
  have inj : Set.InjOn (fun B => A ∪ B) (↑J.powerset : Set (Finset α)) := by
    intro B hB C hC eq
    ext i
    by_cases hi : i∈A
    · simp [(disjoint_left.mp (sep hB) hi), (disjoint_left.mp (sep hC) hi)]
    · simpa [hi] using (Finset.ext_iff.mp eq i)
  have subs : J.powerset.image (fun B => A ∪ B) ⊆ S := by
    intro Y hy; obtain ⟨B,hB,rfl⟩ := mem_image.mp hy
    exact add_cube hS hA (mem_powerset.mp hB)
  apply le_trans _ (sum_le_sum_of_subset_of_nonneg (f := fun Y => if A ⊆ Y then decoder b A Y else 0)
    subs (fun Y _ _ => by split_ifs; exact decoder_nonneg b hb A Y; rfl))
  rw [sum_image inj]
  unfold cubeWeight; rw [prod_one_add,mul_sum]
  apply sum_le_sum; intro B hB
  rw [ite_eq_left subset_union_left, decoder, prod_union (sep hB)]
  have bnot (i) (hi : i ∈ B) : i ∉ A := fun m => disjoint_left.mp (sep hB) m hi
  apply le_of_eq
  congr 1
  · exact prod_congr rfl fun i hi => by simp [hi]
  · exact prod_congr rfl fun i hi => by simp [bnot i hi]

include hb in
theorem cube_partition_bound (S : Finset (Finset α)) (hS : Closed S) (R : Finset α) :
    ∑ A ∈ S, cubeWeight S R A b ≤ (S.card:ℝ) := by
  calc
    _ ≤ ∑ A ∈ S, ∑ Y ∈ S, if A ⊆ Y then decoder b A Y else 0 :=
      sum_le_sum fun A hA => row_mass b hb S hS R hA
    _ = ∑ Y ∈ S, ∑ A ∈ S, if A ⊆ Y then decoder b A Y else 0 := sum_comm
    _ ≤ ∑ Y ∈ S, (1:ℝ) := by
      apply sum_le_sum; intro Y _
      rw [← decoder_normalized b Y, ← sum_filter]
      exact sum_le_sum_of_subset_of_nonneg (fun A hA => mem_powerset.mpr (mem_filter.mp hA).2)
        (fun A _ _ => decoder_nonneg b hb A Y)
    _ = _ := by simp

/-- Gibbs' variational inequality in the form needed for a positive, unnormalized weight. -/
theorem entropy_weight {Ω : Type*} [Fintype Ω] (p : Law Ω) (w : Ω → ℝ) (hw : ∀ i, 0 < w i)
    (M : ℝ) (hM : 0 < M) (sumw : ∑ i, w i ≤ M) :
    p.entropy + p.mean (log ∘ w) ≤ log M := by
  have point (i : Ω) : negMulLog (p.mass i) + p.mass i * log (w i) ≤
      w i/M - p.mass i + p.mass i * log M := by
    rcases (p.nonneg i).eq_or_lt with hz | hp
    · rw [← hz]; simp [div_nonneg (hw i).le hM.le]
    have h := mul_le_mul_of_nonneg_left
      (Real.log_le_sub_one_of_pos (div_pos (hw i) (mul_pos hp hM))) hp.le
    rw [log_div (hw i).ne' (mul_pos hp hM).ne', log_mul hp.ne' hM.ne'] at h
    unfold negMulLog
    have e : p.mass i * (w i/(p.mass i*M)) = w i/M := by field_simp
    linarith only [h,e]
  have h := sum_le_sum (s := univ) fun i _ => point i
  simp only [sum_add_distrib, sum_sub_distrib, ← sum_mul, ← sum_div, p.total, one_mul] at h
  exact le_trans h (by linarith only [(div_le_one hM).mpr sumw])

include hb in
/-- Finite ordered charge for the law of any trace, including nonuniform trace laws. -/
theorem ordered_projection (S : Finset (Finset α)) (hS : Closed S) (R : Finset α)
    (p : Law ↥S) :
    p.entropy + p.mean (fun A => (∑ i ∈ A.val, log (1-bias b A i)) +
        ∑ i ∈ addable S R A, log (1+bias b A i)) ≤ log S.card := by
  have ne : S.Nonempty := by
    by_contra! he; subst S; simpa using p.total
  have hp := fun A : ↥S => cubeWeight_pos b hb S R A
  have bound := entropy_weight p _ hp (S.card:ℝ) (by exact_mod_cast card_pos.mpr ne)
    (by
      change ∑ A ∈ S.attach, cubeWeight S R A.val b ≤ _
      rw [S.sum_attach (fun A => cubeWeight S R A b)]
      exact cube_partition_bound b hb S hS R)
  convert bound using 2
  apply congrArg p.mean
  funext A
  change _ = log (_ * _)
  have hpres (i : α) : 0 < 1-bias b A i := sub_pos.mpr (hb i _).2
  have hadd (i : α) : 0 < 1+bias b A i := add_pos_of_pos_of_nonneg zero_lt_one (hb i _).1
  rw [log_mul (prod_pos (fun i _ => hpres i)).ne' (prod_pos (fun i _ => hadd i)).ne',
    log_prod (fun i _ => (hpres i).ne'), log_prod (fun i _ => (hadd i).ne')]

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.ordered_projection
