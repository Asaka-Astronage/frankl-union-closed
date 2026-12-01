import Mathlib

open scoped BigOperators
namespace FranklMon

variable {A : Type*} [Fintype A]

noncomputable def productMass (P : A → ℝ) {k : ℕ} (a : Fin k → A) : ℝ :=
  ∏ i, P (a i)

/-- Factorization of a finite product expectation. -/
theorem product_expectation (P : A → ℝ) {k : ℕ} (f : Fin k → A → ℝ) :
    (∑ a : Fin k → A, productMass P a * ∏ i, f i (a i)) =
      ∏ i, ∑ b, P b * f i b := by
  simp only [productMass, ← Finset.prod_mul_distrib]
  exact (Fintype.prod_sum (fun (i : Fin k) (b : A) => P b * f i b)).symm

theorem product_normalized (P : A → ℝ) (hP : ∑ b, P b = 1) (k : ℕ) :
    ∑ a : Fin k → A, productMass P a = 1 := by
  simpa [hP] using product_expectation P (k := k) (fun _ _ => 1)

private theorem centered_pair (P h : A → ℝ) (hP : ∑ b, P b = 1)
    (hm : ∑ b, P b * h b = 0) {k : ℕ} (i j : Fin k) :
    (∑ a : Fin k → A, productMass P a * (h (a i) * h (a j))) =
      if i = j then ∑ b, P b * h b ^ 2 else 0 := by
  classical
  let f (l : Fin k) (b : A) : ℝ :=
    (if i = l then h b else 1) * (if j = l then h b else 1)
  have hf (a : Fin k → A) : (∏ l, f l (a l)) = h (a i) * h (a j) := by
    unfold f
    rw [Finset.prod_mul_distrib]
    simp
  simp_rw [← hf, product_expectation]
  by_cases hij : i = j
  · subst j
    have hfactor (l : Fin k) : (∑ b, P b * f l b) =
        if i = l then ∑ b, P b * h b ^ 2 else 1 := by
      by_cases hi : i = l <;> simp [f, hi, ← sq, hP]
    simp [hfactor]
  · rw [ite_eq_right hij]
    apply Finset.prod_eq_zero (Finset.mem_univ i)
    simpa [f, Ne.symm hij] using hm

/-- Second moment of the arithmetic mean of independent centered observations. -/
theorem centered_mean_square (P h : A → ℝ) (hP : ∑ b, P b = 1)
    (hm : ∑ b, P b * h b = 0) {k : ℕ} (hk : 0 < k) :
    (∑ a : Fin k → A, productMass P a * ((∑ i, h (a i)) / k) ^ 2) =
      (∑ b, P b * h b ^ 2) / k := by
  classical
  have cross (a : Fin k → A) :
      productMass P a * (∑ i, h (a i)) ^ 2 =
        ∑ i, ∑ j, productMass P a * (h (a i) * h (a j)) := by
    simp only [sq, Finset.sum_mul, Finset.mul_sum]
    exact Finset.sum_comm
  have hsum : (∑ a : Fin k → A, productMass P a * (∑ i, h (a i)) ^ 2) =
      k * (∑ b, P b * h b ^ 2) := by
    simp_rw [cross]
    rw [Finset.sum_comm]
    simp_rw [Finset.sum_comm (s := (Finset.univ : Finset (Fin k → A)))
      (t := (Finset.univ : Finset (Fin k))), centered_pair P h hP hm]
    simp
  simp only [div_pow, mul_div_assoc', ← Finset.sum_div, hsum]
  field_simp

/-- The mean of a 0/1 observable and its centered second moment. -/
theorem indicator_moments (P b : A → ℝ) (hP : ∑ a, P a = 1)
    (hb : ∀ a, b a ^ 2 = b a) (p : ℝ) (hp : ∑ a, P a * b a = p) :
    (∑ a, P a * (b a - p)) = 0 ∧
    (∑ a, P a * (b a - p) ^ 2) = p * (1 - p) := by
  constructor
  · simp [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hP, hp]
  · have term (a : A) : P a * (b a - p) ^ 2 =
        P a * b a - (P a * b a) * (2*p) + P a * p^2 := by
      linear_combination P a * hb a
    simp_rw [term]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul,
      ← Finset.sum_mul, hP, hp]
    ring

end FranklMon
