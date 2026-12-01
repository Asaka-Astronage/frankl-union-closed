module

public import Mathlib.Tactic
public import Mathlib.Analysis.Real.Sqrt

@[expose] public section

namespace Frankl
open Finset Real

/-- A finite distribution with real masses. Zeros are allowed. -/
structure Law (ι : Type*) [Fintype ι] where
  mass : ι → ℝ
  nonneg : ∀ i, 0 ≤ mass i
  total : ∑ i, mass i = 1

namespace Law
variable {ι : Type*} [Fintype ι] (p : Law ι)
def mean (f : ι → ℝ) := ∑ i, p.mass i * f i

theorem mean_mono {f g : ι → ℝ} (h : ∀ i, f i ≤ g i) : p.mean f ≤ p.mean g :=
  sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (h i) (p.nonneg i)

theorem mean_nonneg {f : ι → ℝ} (h : ∀ i, 0 ≤ f i) : 0 ≤ p.mean f :=
  sum_nonneg fun i _ => mul_nonneg (p.nonneg i) (h i)

@[simp] theorem mean_const (a : ℝ) : p.mean (fun _ => a) = a := by simp [mean, ← sum_mul, p.total]
theorem mean_add (f g : ι → ℝ) : p.mean (fun i => f i+g i) = p.mean f + p.mean g := by
  simp [mean,mul_add,sum_add_distrib]
theorem mean_sub (f g : ι → ℝ) : p.mean (fun i => f i-g i) = p.mean f - p.mean g := by
  simp [mean,mul_sub,sum_sub_distrib]
theorem mean_smul (a : ℝ) (f : ι → ℝ) : p.mean (fun i => a*f i) = a*p.mean f := by
  simp [mean,mul_left_comm, mul_sum]

def variance (f : ι → ℝ) := p.mean (fun i => (f i)^2) - (p.mean f)^2

theorem variance_le_centered (f : ι → ℝ) (t : ℝ) :
    p.variance f ≤ p.mean (fun i => (f i-t)^2) := by
  have e : (fun i => (f i-t)^2) = fun i => ((f i)^2-(2*t)*f i)+t^2 := by funext i; ring
  rw [e,mean_add,mean_sub,mean_smul,mean_const,variance]
  nlinarith only [sq_nonneg (p.mean f-t)]

/-- Average over independent draws from p (no mixing of coordinates or reading orders). -/
def iid (p : Law ι) (g : ι → ι → ℝ) := p.mean fun i => p.mean fun j => g i j

theorem iid_mul (f g : ι → ℝ) : p.iid (fun i j => f i*g j) = p.mean f * p.mean g := by
  simp only [iid,mean_smul]
  simpa only [mul_comm] using p.mean_smul (p.mean g) f

end Law

/-- A symmetric coupling specified by its row sums. Symmetry fixes its column sums. -/
structure Coupling {ι : Type*} [Fintype ι] (p : Law ι) where
  mass : ι → ι → ℝ
  nonneg : ∀ i j, 0 ≤ mass i j
  symm : ∀ i j, mass i j = mass j i
  row : ∀ i, ∑ j, mass i j = p.mass i

namespace Coupling
variable {ι : Type*} [Fintype ι] {p : Law ι} (J : Coupling p)

def mean (f : ι → ι → ℝ) := ∑ i, ∑ j, J.mass i j * f i j
def cross (f g : ι → ℝ) := J.mean fun i j => f i*g j
def cov (f g : ι → ℝ) := J.cross f g - p.mean f * p.mean g

structure Control (J : Coupling p) (rho : ℝ) : Prop where
  lower : ∀ f, 0 ≤ J.cov f f
  upper : ∀ f, J.cov f f ≤ rho * p.variance f

theorem mean_mono {f g : ι → ι → ℝ} (h : ∀ i j, f i j ≤ g i j) : J.mean f ≤ J.mean g :=
  sum_le_sum fun i _ => sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (h i j) (J.nonneg i j)
theorem mean_nonneg {f : ι → ι → ℝ} (h : ∀ i j, 0 ≤ f i j) : 0 ≤ J.mean f :=
  sum_nonneg fun i _ => sum_nonneg fun j _ => mul_nonneg (J.nonneg i j) (h i j)
theorem mean_add (f g : ι → ι → ℝ) :
    J.mean (fun i j => f i j + g i j) = J.mean f + J.mean g := by
  simp [mean, mul_add,sum_add_distrib]
theorem mean_sub (f g : ι → ι → ℝ) :
    J.mean (fun i j => f i j - g i j) = J.mean f - J.mean g := by
  simp [mean, mul_sub,sum_sub_distrib]
theorem mean_smul (a : ℝ) (f : ι → ι → ℝ) :
    J.mean (fun i j => a*f i j) = a*J.mean f := by
  simp [mean, mul_left_comm, mul_sum]
theorem mean_swap (f : ι → ι → ℝ) : J.mean (fun i j => f j i) = J.mean f := by
  unfold mean
  rw [sum_comm]
  exact sum_congr rfl fun j _ => sum_congr rfl fun i _ => by rw [J.symm i j]

theorem fst_mean (f : ι → ℝ) : J.mean (fun i _ => f i) = p.mean f := by
  simp [mean,Law.mean,← sum_mul,J.row]
theorem snd_mean (f : ι → ℝ) : J.mean (fun _ j => f j) = p.mean f :=
  (J.mean_swap (fun i _ => f i)).trans (J.fst_mean f)
theorem cross_symm (f g : ι → ℝ) : J.cross f g = J.cross g f := by
  simpa only [cross,mul_comm] using J.mean_swap (fun i j => g i*f j)

theorem cross_le_square (f : ι → ℝ) : J.cross f f ≤ p.mean (fun i => (f i)^2) := by
  have h := J.mean_mono (f:=fun i j => 2*(f i*f j)) (g:=fun i j => (f i)^2+(f j)^2)
    (fun i j => by nlinarith only [sq_nonneg (f i-f j)])
  rw [J.mean_smul,J.mean_add,J.fst_mean,J.snd_mean] at h
  unfold cross
  linarith only [h]

/-- Cauchy–Schwarz for the centred history form. The test function is arbitrary and can
in particular be a conditional expectation after stochastic rounding. -/
theorem cov_sq_le {rho : ℝ} (control : Control J rho) (f g : ι → ℝ) :
    (J.cov f g)^2 ≤ J.cov f f * J.cov g g := by
  have form (t : ℝ) :
      0 ≤ J.cov f f*(t*t) + (2*J.cov f g)*t + J.cov g g := by
    have h := control.lower (fun i => t*f i+g i)
    unfold cov cross at h ⊢
    have eqf : (fun i j => (t*f i+g i)*(t*f j+g j)) =
        fun i j => (t*t)*(f i*f j)+t*(f i*g j)+t*(g i*f j)+g i*g j := by funext i j; ring
    rw [eqf, J.mean_add,J.mean_add,J.mean_add,J.mean_smul,J.mean_smul,J.mean_smul,
      p.mean_add,p.mean_smul] at h
    have sym := J.cross_symm g f
    unfold cross at sym
    rw [sym] at h
    linarith only [h]
  have hd := discrim_le_zero form
  unfold discrim at hd
  linarith only [hd]

/-- A finite feature sum can be interchanged with the pair average. -/
theorem mean_sum {κ : Type*} [Fintype κ] (f : κ → ι → ι → ℝ) :
    J.mean (fun i j => ∑ k, f k i j) = ∑ k, J.mean (f k) := by
  unfold mean
  simp_rw [mul_sum]
  calc
    _ = ∑ i, ∑ k, ∑ j, J.mass i j * f k i j := sum_congr rfl fun _ _ => sum_comm
    _ = _ := sum_comm

end Coupling
end Frankl
