import Mathlib

namespace WeightedPower
open Finset
variable {L : Type*} [Fintype L]

def mass (p : L → ℚ) {k : ℕ} (u : Fin k → L) := ∏ i, p (u i)
def statistic (g : L → ℚ) {k : ℕ} (u : Fin k → L) := ∑ i, g (u i)

theorem split {k : ℕ} (f : (Fin (k+1) → L) → ℚ) :
    ∑ u, f u=∑ a : L, ∑ v : Fin k → L, f (Fin.cons a v) := by
  have he := (Equiv.sum_comp (Fin.consEquiv (fun _ : Fin (k+1) => L)) f).symm
  rw [Fintype.sum_prod_type] at he
  exact he

@[simp] theorem mass_cons (p : L → ℚ) {k : ℕ} (a : L) (v : Fin k → L) :
    mass p (Fin.cons a v)=p a*mass p v := by simp [mass,Fin.prod_univ_succ]

@[simp] theorem statistic_cons (g : L → ℚ) {k : ℕ} (a : L) (v : Fin k → L) :
    statistic g (Fin.cons a v)=g a+statistic g v := by simp [statistic,Fin.sum_univ_succ]

theorem mass_sum (p : L → ℚ) (hp : ∑ a, p a=1) (k : ℕ) :
    ∑ u : Fin k → L, mass p u=1 := by
  induction k with
  | zero => simp [mass]
  | succ k ih => rw [split]; simp_rw [mass_cons,← mul_sum,ih,mul_one]; exact hp

theorem centered_sum (p g : L → ℚ) (hp : ∑ a, p a=1) (hg : ∑ a, p a*g a=0) (k : ℕ) :
    ∑ u : Fin k → L, mass p u*statistic g u=0 := by
  induction k with
  | zero => simp [statistic]
  | succ k ih =>
    rw [split]
    have id (a : L) (u : Fin k → L) : mass p (Fin.cons a u)*statistic g (Fin.cons a u)=
        (p a*g a)*mass p u+p a*(mass p u*statistic g u) := by simp only [mass_cons,statistic_cons]; ring
    simp_rw [id,sum_add_distrib,← mul_sum,mass_sum p hp k,ih]
    simpa using hg

theorem variance_sum (p g : L → ℚ) (hp : ∑ a, p a=1) (hg : ∑ a, p a*g a=0) (k : ℕ) :
    ∑ u : Fin k → L, mass p u*(statistic g u)^2=(k : ℚ)*(∑ a, p a*(g a)^2) := by
  induction k with
  | zero => simp [statistic]
  | succ k ih =>
    rw [split]
    have id (a : L) (u : Fin k → L) :
        mass p (Fin.cons a u)*(statistic g (Fin.cons a u))^2=
        (p a*(g a)^2)*mass p u+(2*p a*g a)*(mass p u*statistic g u)+p a*(mass p u*(statistic g u)^2) := by
      simp only [mass_cons,statistic_cons]; ring
    simp_rw [id,sum_add_distrib,← mul_sum,mass_sum p hp k,centered_sum p g hp hg k,ih]
    simp only [mul_one,mul_zero,sum_const_zero,add_zero]
    rw [←sum_mul,hp,one_mul]
    push_cast; ring

#print axioms variance_sum
end WeightedPower
