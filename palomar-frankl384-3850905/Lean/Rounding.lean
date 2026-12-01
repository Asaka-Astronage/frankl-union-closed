module

public import Transition

@[expose] public section

namespace Frankl
open Finset Real
namespace Law
variable {ι κ : Type*} [Fintype ι] [Fintype κ] (p : Law ι)

def point [DecidableEq ι] (i : ι) : Law ι where
  mass j := if i=j then 1 else 0
  nonneg j := by split <;> norm_num
  total := by simp

@[simp] theorem point_mean [DecidableEq ι] (i : ι) (f : ι → ℝ) : (point i).mean f = f i := by
  simp [mean,point,ite_mul]

/-- The unconditional law after sampling the output of a state-dependent rounding kernel. -/
def mix (K : ι → Law κ) : Law κ where
  mass j := p.mean fun i => (K i).mass j
  nonneg j := p.mean_nonneg fun i => (K i).nonneg j
  total := by
    rw [← p.mean_sum]
    change p.mean (fun i => ∑ j, (K i).mass j) = 1
    simp only [Law.total,mean_const]

theorem mix_mean (K : ι → Law κ) (f : κ → ℝ) :
    (p.mix K).mean f = p.mean (fun i => (K i).mean f) := by
  simp only [mean, mix, sum_mul, mul_sum, mul_assoc]
  exact sum_comm

def map [DecidableEq κ] (f : ι → κ) : Law κ := p.mix fun i => point (f i)

theorem map_mean [DecidableEq κ] (f : ι → κ) (v : κ → ℝ) :
    (p.map f).mean v = p.mean (v ∘ f) := by simp [map,mix_mean,Function.comp_def]

theorem mean_bounds {v : ι → ℝ} {l r : ℝ} (h : ∀ i, v i ∈ Set.Icc l r) :
    p.mean v ∈ Set.Icc l r := by
  constructor
  · simpa only [p.mean_const] using p.mean_mono (f:=fun _ => l) (g:=v) fun i => (h i).1
  · simpa only [p.mean_const] using p.mean_mono (f:=v) (g:=fun _ => r) fun i => (h i).2

theorem mean_sq_le (f : ι → ℝ) : (p.mean f)^2 ≤ p.mean (fun i => (f i)^2) := by
  have h := p.mean_nonneg (fun i => sq_nonneg (f i-p.mean f))
  have e : (fun i => (f i-p.mean f)^2) = fun i => (f i)^2-2*p.mean f*f i+(p.mean f)^2 := by
    funext; ring
  rw [e,p.mean_add,p.mean_const,p.mean_sub,p.mean_smul] at h
  linarith only [h]

theorem mean_entropy_le {q : ι → ℝ} (hq : ∀ i, q i ∈ Set.Icc (0:ℝ) 1) :
    p.mean (binEntropy ∘ q) ≤ binEntropy (p.mean q) := by
  simpa only [mean,smul_eq_mul,Function.comp_apply] using
    strictConcave_binEntropy.concaveOn.le_map_sum (fun i _ => p.nonneg i) p.total (fun i _ => hq i)

theorem mix_variance (K : ι → Law κ) (f : κ → ℝ) :
    p.variance (fun i => (K i).mean f) ≤ (p.mix K).variance f := by
  unfold variance
  simp only [mix_mean]
  exact sub_le_sub_right (p.mean_mono fun i => (K i).mean_sq_le f) _

end Law
namespace Coupling
variable {ι κ γ : Type*} [Fintype ι] [Fintype κ] [Fintype γ] {p : Law ι} (J : Coupling p)

def law : Law (ι × ι) where
  mass s := J.mass s.1 s.2
  nonneg s := J.nonneg .. 
  total := by simp only [Fintype.sum_prod_type,J.row,p.total]

theorem law_mean (f : ι → ι → ℝ) :
    J.law.mean (fun s => f s.1 s.2) = J.mean f := by simp only [Law.mean,law,mean,Fintype.sum_prod_type]

/-- Independently round the left and right histories *conditionally* on the original pair. -/
def rounded (K : ι → Law κ) : Coupling (p.mix K) where
  mass a b := J.cross (fun i => (K i).mass a) (fun j => (K j).mass b)
  nonneg a b := J.mean_nonneg (fun i j => mul_nonneg ((K i).nonneg _) ((K j).nonneg _))
  symm a b := J.cross_symm _ _
  row a := by
    unfold cross
    rw [← J.mean_sum]
    simp only [← mul_sum,Law.total,mul_one,fst_mean,Law.mix]

theorem rounded_mean (K : ι → Law κ) (f : κ → κ → ℝ) :
    (J.rounded K).mean f = J.mean (fun i j => (K i).mean (fun a => (K j).mean (f a))) := by
  unfold mean rounded cross mean
  simp_rw [sum_mul]
  have eqn (a b : κ) (i j : ι) :
      J.mass i j*((K i).mass a*(K j).mass b)*f a b =
      J.mass i j*((K i).mass a*((K j).mass b*f a b)) := by ring
  simp_rw [eqn]
  unfold Law.mean; simp_rw [mul_sum]
  rw [sum_comm (s:=univ) (t:=univ) (f:=fun a b => _)]
  -- Swap the two outer sums with the two original history indices.
  conv_lhs =>
    arg 2; ext b
    rw [sum_comm]
  rw [sum_comm]
  apply sum_congr rfl; intro i _
  conv_lhs =>
    arg 2; ext b
    rw [sum_comm]
  rw [sum_comm]
  apply sum_congr rfl; intro j _
  exact sum_comm

theorem rounded_cross (K : ι → Law κ) (f g : κ → ℝ) :
    (J.rounded K).cross f g = J.cross (fun i => (K i).mean f) (fun i => (K i).mean g) := by
  unfold cross
  rw [rounded_mean]
  congr 1; funext i j
  simp only [Law.mean_smul]
  simpa only [mul_comm] using (K i).mean_smul ((K j).mean g) f

theorem rounded_control {rho : ℝ} (ctrl : J.Control rho) (hr : 0 ≤ rho) (K : ι → Law κ) :
    (J.rounded K).Control rho := by
  constructor
  · intro f; simpa only [cov,rounded_cross,Law.mix_mean] using ctrl.lower (fun i => (K i).mean f)
  · intro f; rw [cov,rounded_cross,Law.mix_mean]
    exact (ctrl.upper (fun i => (K i).mean f)).trans (mul_le_mul_of_nonneg_left (p.mix_variance K f) hr)

end Coupling
end Frankl
#print axioms Frankl.Coupling.rounded_control
