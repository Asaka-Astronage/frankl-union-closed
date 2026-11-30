module

public import Rounding

@[expose] public section

namespace Frankl
open Real Finset
variable {ι κ γ : Type*} [Fintype ι] [Fintype κ] [Fintype γ] {p : Law ι}

noncomputable def distanceHalf (v : ι → κ → ℝ) (i j : ι) := ∑ t, (v i t-v j t)^2/2
noncomputable def kernelFloor (c : ι → ℝ) (v : ι → κ → ℝ) (i j : ι) := c i+c j-distanceHalf v i j

/-- A product coupling with identical marginals. -/
def Law.product (p : Law ι) : Coupling p where
  mass i j := p.mass i*p.mass j
  nonneg i j := mul_nonneg (p.nonneg _) (p.nonneg _)
  symm i j := mul_comm ..
  row i := by rw [← mul_sum,p.total,mul_one]

theorem Law.product_mean (p : Law ι) (f : ι → ι → ℝ) : p.product.mean f = p.iid f := by
  simp only [Coupling.mean, Law.product,Law.iid,Law.mean, mul_sum,mul_assoc]

theorem Law.product_cross (p : Law ι) (f g : ι → ℝ) : p.product.cross f g = p.mean f*p.mean g := by
  rw [Coupling.cross,p.product_mean,p.iid_mul]

theorem Law.product_control (p : Law ι) {rho : ℝ} (hn : 0 ≤ rho) : p.product.Control rho := by
  constructor
  · intro f; rw [Coupling.cov,p.product_cross,sub_self]
  · intro f; rw [Coupling.cov,p.product_cross,sub_self,Law.variance]
    exact mul_nonneg hn (sub_nonneg.mpr (p.mean_sq_le _))

namespace Coupling
variable (J : Coupling p)
theorem mean_dist_one (f : ι → ℝ) :
    J.mean (fun i j => (f i-f j)^2/2) = p.mean (fun i => (f i)^2)-J.cross f f := by
  have e : (fun i j => (f i-f j)^2/2) =
      fun i j => (1/2)*((f i)^2+(f j)^2)-f i*f j := by funext i j; ring
  rw [e,J.mean_sub,J.mean_smul,J.mean_add,J.fst_mean,J.snd_mean,cross]
  ring

theorem distance_linear (v : ι → κ → ℝ) :
    J.mean (distanceHalf v) = ∑ t, (p.variance (fun i => v i t)-J.cov (fun i => v i t) (fun i => v i t)) := by
  unfold distanceHalf
  rw [J.mean_sum]
  apply sum_congr rfl
  intro t _
  rw [J.mean_dist_one,Law.variance,cov,pow_two]
  ring

theorem independent_distance (v : ι → κ → ℝ) :
    p.iid (distanceHalf v) = ∑ t, p.variance (fun i => v i t) := by
  rw [← p.product_mean,p.product.distance_linear]
  simp only [cov,p.product_cross,sub_self,sub_zero]

/-- Sign-sensitive bounds for distance terms in a spectral kernel. -/
theorem distance_bounds {rho : ℝ} (ctrl : J.Control rho) (v : ι → κ → ℝ) :
    (1-rho)*p.iid (distanceHalf v) ≤ J.mean (distanceHalf v) ∧
    J.mean (distanceHalf v) ≤ p.iid (distanceHalf v) := by
  rw [distance_linear,independent_distance,mul_sum]
  constructor
  · exact sum_le_sum fun t _ => by linarith only [ctrl.upper (fun i => v i t)]
  · exact sum_le_sum fun t _ => by linarith only [ctrl.lower (fun i => v i t)]

theorem mean_kernel (c : ι → ℝ) (v : ι → κ → ℝ) :
    J.mean (kernelFloor c v) = 2*p.mean c-J.mean (distanceHalf v) := by
  unfold kernelFloor
  rw [J.mean_sub,J.mean_add,J.fst_mean,J.snd_mean]; ring

/-- The spectral lower bound uses the independent product distribution of the nodes for
one fixed coordinate and order. -/
theorem spectral_floor {rho : ℝ} (ctrl : J.Control rho) (c : ι → ℝ)
    (v : ι → κ → ℝ) (w : ι → γ → ℝ) (h : ι → ι → ℝ)
    (pointwise : ∀ i j, kernelFloor c v i j+distanceHalf w i j ≤ h i j) :
    p.iid (fun i j => kernelFloor c v i j+(1-rho)*distanceHalf w i j) ≤ J.mean h := by
  have all := J.mean_mono pointwise
  rw [J.mean_add,J.mean_kernel] at all
  rw [← p.product_mean,p.product.mean_add,p.product.mean_kernel,p.product.mean_smul,
    p.product_mean, p.product_mean]
  linarith only [all,(J.distance_bounds ctrl v).2,(J.distance_bounds ctrl w).1]

theorem finite_floor {rho : ℝ} (ctrl : J.Control rho) (c : ι → ℝ) (v : ι → κ → ℝ)
    (h : ι → ι → ℝ) (pointwise : ∀ i j, kernelFloor c v i j ≤ h i j) :
    p.iid (kernelFloor c v) ≤ J.mean h := by
  have all := J.mean_mono pointwise
  change J.mean (kernelFloor c v) ≤ _ at all
  rw [J.mean_kernel] at all
  rw [← p.product_mean,p.product.mean_kernel,p.product_mean]
  linarith only [all,(J.distance_bounds ctrl v).2]

theorem phase_tangent {rho : ℝ} (ctrl : J.Control rho) (f : ι → ℝ) (t : ℝ)
    (h : ι → ι → ℝ) (pointwise : ∀ i j, f i*f j ≤ h i j) :
    p.mean (fun i => 2*t*f i-t^2) ≤ J.mean h := by
  have all := J.mean_mono pointwise
  change J.cross f f ≤ _ at all
  have low := ctrl.lower f
  unfold cov at low
  rw [p.mean_sub,p.mean_smul,p.mean_const]
  nlinarith only [sq_nonneg (p.mean f-t),low,all]

theorem finite_tangent (c : ι → ℝ) (v : ι → κ → ℝ) (d : κ → ℝ) :
    p.mean (fun i => 2*c i-∑ t, (v i t-d t)^2) ≤ p.iid (kernelFloor c v) := by
  rw [← p.product_mean,p.product.mean_kernel,p.product_mean,independent_distance,
    p.mean_sub,p.mean_smul,p.mean_sum]
  exact sub_le_sub_left (sum_le_sum fun t _ => p.variance_le_centered (fun i => v i t) (d t)) _

end Coupling
end Frankl
#print axioms Frankl.Coupling.spectral_floor
#print axioms Frankl.Coupling.finite_tangent
