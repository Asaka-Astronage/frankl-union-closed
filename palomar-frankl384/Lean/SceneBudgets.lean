module

public import SceneTail

@[expose] public section

namespace Frankl.Reduction
open Finset Frankl.Order History GridRounding Certificate.Data
noncomputable section
variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)}

theorem iid_sub (Q : Law N) (f g : N → N → ℝ) :
    Q.iid (fun i j => f i j-g i j)=Q.iid f-Q.iid g := by
  simp only [Law.iid,Law.mean_sub]

theorem curve_physical (P : Finset (Fin n)) (i : Fin n) {k : ℕ} (b : Stage) (mem : k∈activeProfiles) :
    (nodes p A P i).iid (curve k b)-(nodes p A P i).mean lower ≤ independentGain p A P i-input p A P i := by
  have h := independent_curve p A P i mem b.isLt
  rw [show (fun n m : N => curve k b n m-(lower n+lower m)/2)=
      (fun n m => curve k b n m-Certificate.avg (fun v _ => lower v) n m) from rfl,
      iid_sub,iid_avg,iid_first] at h
  exact h

namespace Scene
variable (D : Scene p A)

def prof (k : ℕ) (b : Stage) := D.stages b (fun c => (nodeLaw p A c).mean (GridRounding.D k b))
def curveStage (k : ℕ) (b : Stage) := D.stages b (fun c => (nodeLaw p A c).iid (curve k b))
def specStage (b : Stage) := D.stages b (fun c => (nodeLaw p A c).iid (spectralForm b))

theorem profile_input {k : ℕ} (mem : k∈activeProfiles) (b : Stage) :
    D.inputStage b ≤ D.prof k b := (D.stages b).mono (fun c => nodes_profile p A c.1 c.2 mem b.isLt)

theorem total_profile {k : ℕ} (mem : k∈activeProfiles) :
    D.total (fun _ => inputCost p A) (inputCost p A) ≤ (∑ b,D.prof k b)+D.lowE :=
  add_le_add (sum_le_sum (s:=univ) fun b _ => D.profile_input mem b) (le_refl D.lowE)

theorem mesh_finite (src : Source p A) {k : ℕ} (mem : k∈activeProfiles) :
    D.lowV+(∑ b, (D.gain b+D.nodeL b-D.prof k b)) ≤ D.normalizer := by
  have h := (D.finite_budget src).trans (D.total_profile mem)
  simp only [sum_sub_distrib,sum_add_distrib,normalizer]; linarith only [h]

theorem mesh_spec (src : Source p A) {k : ℕ} (mem : k∈activeProfiles) :
    (Low.L53:ℝ)*(2*(615538/10^6)*D.lowE-D.lowU) +
      (∑ b,(D.specStage b+D.nodeL b-D.prof k b)) ≤ D.normalizer := by
  have h := (D.spectral_budget src).trans (D.total_profile mem)
  change (∑ b,D.specStage b)+_ ≤ _ at h
  simp only [sum_sub_distrib,sum_add_distrib,normalizer]; linarith only [h,D.low_blend Low.L53]

theorem mesh_curve (src : Source p A) {k : ℕ} (mem : k∈activeProfiles) :
    D.lowU+(∑ b,D.curveStage k b) ≤ D.normalizer := by
  have row (b : Stage) : D.curveStage k b-D.nodeL b ≤
      D.stages b (indCost p A)-D.stages b (inputCost p A) := by
    rw [curveStage,nodeL,← Mass.sub,← Mass.sub]
    exact (D.stages b).mono (fun c => curve_physical c.1 c.2 b mem)
  have sum := sum_le_sum (s:=univ) (fun b _ => row b)
  simp only [sum_sub_distrib] at sum
  have out := D.total_independent src
  change (∑ b,D.stages b (indCost p A))+D.lowU ≤ (∑ b,D.stages b (inputCost p A))+D.lowE at out
  unfold normalizer; linarith only [sum,out]

theorem tail_one (src : Source p A) {k : ℕ} (mem : k∈activeProfiles) :
    D.gain 3+D.lowV-D.lowE+(∑ t,D.reward 0 t)+(∑ t,D.reward 1 t)-
       (D.prof k 1+D.prof k 2+D.prof k 3) ≤ 0 := by
  have h := D.tail_averaged src 1
  rw [Fin.sum_univ_three,Fin.sum_univ_three] at h
  change (0+D.tailStage 1 1+D.tailStage 1 2)+D.gain 3+D.lowV ≤
    (0+D.inputStage 1+D.inputStage 2)+D.inputStage 3+D.lowE at h
  rw [show D.tailStage 1 1=_ from D.reward_stage 0,show D.tailStage 1 2=_ from D.reward_stage 1] at h
  linarith only [h,D.profile_input mem 1,D.profile_input mem 2,D.profile_input mem 3]

theorem tail_two (src : Source p A) {k : ℕ} (mem : k∈activeProfiles) :
    D.gain 3+D.lowV-D.lowE+(∑ t,D.reward 2 t)-
       (D.prof k 2+D.prof k 3) ≤ 0 := by
  have h := D.tail_averaged src 2
  rw [Fin.sum_univ_three,Fin.sum_univ_three] at h
  change (0+0+D.tailStage 2 2)+D.gain 3+D.lowV ≤
    (0+0+D.inputStage 2)+D.inputStage 3+D.lowE at h
  rw [show D.tailStage 2 2=_ from D.reward_stage 2] at h
  linarith only [h,D.profile_input mem 2,D.profile_input mem 3]

end Scene
end
end Frankl.Reduction
#print axioms Frankl.Reduction.Scene.mesh_finite
#print axioms Frankl.Reduction.Scene.mesh_curve
#print axioms Frankl.Reduction.Scene.tail_one
