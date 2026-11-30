module

public import Nodal
public import CertData.Registry

@[expose] public section

namespace Frankl.History
open Finset Real Grid GridRounding Certificate Certificate.Data
noncomputable section
variable {α Ω : Type*} [Fintype α] [DecidableEq α] [Fintype Ω]
variable (p : Law Ω) (A : Ω → Finset α) (P : Finset α) (i : α)

theorem bank_advances {node : N → Grid.Node} (M : Model node) (fresh : i∉P) {rho cost : ℝ}
    (bound : (M.k.rho:ℝ) ≤ rho)
    (floor : ∀ J : Coupling (nodes p A P i), J.Control rho →
      cost ≤ J.mean (fun n m => binEntropy (x n*x m+Coupling.dot M.u n m))) :
    Advances p A rho P i cost := by
  have hp : (0:ℝ) ≤ M.k.rho := by exact_mod_cast M.good.2.2.1
  let K := coins p A P i
  let U : Finset α → Fin dim → ℝ := fun h k => (K h).mean (fun n => M.u n k)
  have nodeNorm (n : N) : Coupling.dot M.u n n ≤ rho*x n*(1-x n) := (M.norm n).trans
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right bound (x_range n).1) (sub_nonneg.mpr (x_range n).2))
  have ub : ∀ h, (K h).mean x = rate p A P i h := coins_unbiased p A P i
  apply advances_kernel p A fresh (hp.trans bound)
  intro J ctrl
  refine ⟨dim,U,?_,?_,?_⟩
  · have ok := Coupling.integrated_allowed K M.allows
    simpa only [ub,U] using ok
  · intro h
    simpa only [ub,U] using Coupling.integrated_norm (hp.trans bound) K x M.u nodeNorm h
  · have lo := floor (J.rounded K) (J.rounded_control ctrl (hp.trans bound) K)
    have h := J.integrated_entropy K x M.u x_range M.allows
    simp only [ub] at h
    exact le_trans lo h

theorem zero_advances (fresh : i∉P) {rho : ℝ} (hn : 0≤rho) : Advances p A rho P i 0 := by
  apply advances_kernel p A fresh hn
  intro J _
  refine ⟨0,fun _ _ => 0,Coupling.independent_allowed _ (rate_bounds p A P i),?_,?_⟩
  · intro h; simp only [Coupling.dot,Finset.univ_eq_empty,Finset.sum_empty]
    exact mul_nonneg (mul_nonneg hn (rate_bounds p A P i h).1) (sub_nonneg.mpr (rate_bounds p A P i h).2)
  · apply J.mean_nonneg; intro h j
    have r := Coupling.rate_interval (rate_bounds p A P i) (Coupling.independent_allowed _ (rate_bounds p A P i)) h j
    exact binEntropy_nonneg r.1 r.2

def finiteForm (k : ℕ) (n m : N) : ℝ := finiteValue (finiteNode k n) (finiteNode k m)
def spectralForm (b : ℕ) (n m : N) : ℝ := (value tables (.spectral b) n m : ℚ)
def phaseForm (k : ℕ) (t : ℚ) (n : N) : ℝ := (value tables (.phase k t) n 0 : ℚ)
def tanForm (j : ℕ) (n : N) : ℝ := (value tables (.finiteTan j) n 0 : ℚ)

theorem finite_advances (fresh : i∉P) {k : ℕ} (mem : k∈finiteIds) :
    Advances p A 1 P i ((nodes p A P i).iid (finiteForm k)) := by
  obtain ⟨M⟩ := finiteRegistered mem
  apply bank_advances p A P i M.toModel fresh (rho:=1) (by rw [M.rho_eq]; norm_num)
  intro J ctrl
  have eq := M.real_finite
  change (nodes p A P i).iid (fun n m => (finiteValue _ _ : ℝ)) ≤ _
  simp_rw [eq]
  apply J.finite_floor ctrl
  intro n m
  have h := M.point_spectral M.phase_eq n m
  exact (le_add_of_nonneg_right (sum_nonneg fun _ _ => div_nonneg (sq_nonneg _) (by norm_num))).trans h

theorem spectral_advances (fresh : i∉P) {b : ℕ} (mem : b∈spectralIds) :
    Advances p A (53/100) P i ((nodes p A P i).iid (spectralForm b)) := by
  obtain ⟨M⟩ := spectralRegistered mem
  apply bank_advances p A P i M.toModel fresh (rho:=53/100) (by rw [M.rho_eq]; norm_num)
  intro J ctrl
  have eq (n m : N) : spectralForm b n m =
      kernelFloor (Model.c (node:=fun n => spectralNode b n)) (Model.v (node:=fun n => spectralNode b n)) n m +
      (1-53/100)*distanceHalf (Model.w (node:=fun n => spectralNode b n)) n m := by
    change ((finiteValue (spectralNode b n) (spectralNode b m) + (1-53/100)*halfDist (spectralNode b n).w (spectralNode b m).w : ℚ) : ℝ)=_
    push_cast; rw [M.real_finite n m,M.real_w n m]
  rw [funext (fun n => funext (eq n))]
  exact J.spectral_floor ctrl _ _ _ _ (M.point_spectral M.phase_eq)

theorem phase_advances (fresh : i∉P) {k : ℕ} (mem : k∈phaseIds) (t : ℚ) :
    Advances p A 1 P i ((nodes p A P i).mean (phaseForm k t)) := by
  obtain ⟨M⟩ := phaseRegistered mem
  apply bank_advances p A P i M.toModel fresh (rho:=1) (by rw [M.rho_eq]; norm_num)
  intro J ctrl
  have eq (n : N) : phaseForm k t n = 2*(t:ℝ)*Model.f (node:=fun n => phaseNode k n) n-(t:ℝ)^2 := by
    change ((2*t*fQ (phaseNode k n)-t^2:ℚ):ℝ)=_; push_cast; rfl
  rw [funext eq]
  exact J.phase_tangent ctrl _ _ _ (M.point_phase M.phase_eq)

theorem tangent_lower {j : ℕ} (mem : (tanInfo j).1∈finiteIds) (len : (tanInfo j).2.length≤dim)
    (Q : Law N) :
    Q.mean (tanForm j) ≤ Q.iid (finiteForm (tanInfo j).1) := by
  obtain ⟨M⟩ := finiteRegistered mem
  let a := fun n : N => finiteNode (tanInfo j).1 n
  let d := (tanInfo j).2
  have eq (n : N) : tanForm j n = 2*Model.c (node:=a) n-∑ l, (Model.v (node:=a) n l-vec d l)^2 := by
    change ((2*cQ (a n)-distZ (a n).v d/(unit:ℚ)^2 : ℚ):ℝ)=_
    have dist := halfDist_vec (a n).v d (M.shape n).2.1 len
    unfold halfDist at dist
    push_cast at dist ⊢
    unfold Model.c Model.v
    rw [← sum_div] at dist
    linarith only [dist]
  rw [funext eq]
  have lo := Coupling.finite_tangent (p:=Q) (Model.c (node:=a)) (Model.v (node:=a)) (vec d)
  have same : finiteForm (tanInfo j).1 = kernelFloor (Model.c (node:=a)) (Model.v (node:=a)) :=
    funext (fun n => funext (fun m => M.real_finite n m))
  rwa [same]

theorem tangent_advances (fresh : i∉P) {j : ℕ} (mem : (tanInfo j).1∈finiteIds) (len : (tanInfo j).2.length≤dim) :
    Advances p A 1 P i ((nodes p A P i).mean (tanForm j)) :=
  advances_mono p A (finite_advances p A P i fresh mem) (tangent_lower mem len _)

end
end Frankl.History
#print axioms Frankl.History.spectral_advances
#print axioms Frankl.History.tangent_advances
