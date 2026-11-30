module

public import MeshPorts
public import CertData.Coding

@[expose] public section

namespace Frankl.Reduction
open Finset Frankl.Order History GridRounding Certificate Certificate.Data
noncomputable section
set_option maxRecDepth 6000
namespace Scene
variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)} (D : Scene p A)

def RawTest (r : Formula) : Prop :=
  if r.isEq then score D.raw r.entries = (r.right:ℝ)*D.normalizer
  else score D.raw r.entries ≤ (r.right:ℝ)*D.normalizer

theorem e_read (s : Slot) (q : ℚ) (a : Atom) :
    Entry.readWith (value tables) D.raw ⟨s,q,a⟩=(q:ℝ)*D.port s a := rfl

theorem score_empty : scoreWith (value tables) D.raw []=0 := rfl

local macro "read_row" : tactic => `(tactic|
  simp only [RawTest,Formula.isEq,Formula.right,Bool.false_eq_true,ite_true,ite_false,
    Formula.entries,score,score_append,score_cons,score_each,e_read,score_empty,Rat.cast_one,
    Rat.cast_zero,Rat.cast_neg,one_mul,zero_mul,neg_one_mul,add_zero])

theorem sum_rewards (s : Later) : scoreWith (value tables) D.raw (rewardTerms s) = ∑ k,D.reward s k := by
  simp only [rewardTerms,score_each,score_cons,e_read,score_empty,Rat.cast_one,one_mul,add_zero,D.rewardPort]

theorem prof_score (k : ℕ) (b : Stage) : scoreWith (value tables) D.raw (profTerm k b) = -(D.prof k b) := by
  simp only [profTerm,score_cons,e_read,score_empty,Rat.cast_neg,Rat.cast_one,neg_one_mul,add_zero,D.profilePort]

theorem low0 : D.port (.low 0) .one=D.lowE := D.lowPort 0
theorem low1 : D.port (.low 1) .one=D.lowU := D.lowPort 1
theorem low2 : D.port (.low 2) .one=D.lowV := D.lowPort 2

theorem row_sound (src : Source p A) (r : Formula) (valid : r.valid=true) : D.RawTest r := by
  cases r with
  | localW b i t =>
    read_row
    exact D.local_nonpos b i t
  | mass b =>
    read_row
    rw [D.massPort,D.massPort,show D.classMass 0=_ from D.high_mass 0,D.high_mass]; ring
  | first b =>
    read_row
    rw [D.firstPort,D.firstPort]
    have same (t : Fin 3) : D.single t.castSucc x=
        highMass D.H (fun h => p.mean (Law.indicator ∘ bit A h.1)) := D.shared_first t id
    rw [show D.single 0 x=_ from same 0,same]; ring
  | second b =>
    read_row
    rw [D.secondPort,D.secondPort]
    have same := fun (t : Fin 3) => D.shared_first t (fun u => u^2)
    rw [show D.stages 0 (fun c => ((nodeLaw p A c).mean x)^2)=_ from same 0,same b]; ring
  | square b k =>
    read_row
    exact neg_nonpos.mpr (D.squarePort b k)
  | marginal s i =>
    read_row
    rw [D.nodePort,D.localOne]; change D.single (laterStage s).castSucc (mark i) + -D.single (laterStage s).castSucc (mark i)=0
    ring
  | equalMass k =>
    read_row
    rw [D.binPort 1 k .one (fun _ => 1) (fun _ => Rat.cast_one),
      D.binPort 0 k .one (fun _ => 1) (fun _ => Rat.cast_one),
      D.gamma_mass_same (s:=1) (t:=0) (by decide) k]; ring
  | equalFirst k =>
    read_row
    rw [D.binPort 1 k .x x (fun _ => rfl),D.binPort 0 k .x x (fun _ => rfl),
      D.gamma_first_same (s:=1) (t:=0) (by decide) k]; ring
  | drift s k t =>
    read_row
    exact D.driftPort s k t
  | stop s b u =>
    have before : b.val<boundaryIndex s := of_decide_eq_true valid
    read_row
    simp only [D.oldPort,D.stopPort,sum_neg_distrib]
    exact sub_nonpos.mpr (D.gamma_stop s b before u)
  | phase s k ix u =>
    read_row
    rw [D.rewardPort s k]
    rw [← sub_eq_add_neg,sub_nonpos]
    exact D.phasePort s k (ix:=ix) (of_decide_eq_true valid) u
  | finiteTan s k ix =>
    read_row
    rw [D.rewardPort s k]
    obtain ⟨mem,len⟩ : (tanInfo ix).1∈finiteIds ∧ (tanInfo ix).2.length≤Grid.dim := of_decide_eq_true valid
    rw [← sub_eq_add_neg,sub_nonpos]
    exact D.finiteTanPort s k (ix:=ix) mem len
  | finiteG b ix =>
    read_row
    rw [D.finitePort,D.gainPort]; exact sub_nonpos.mpr (D.finite_gain b (of_decide_eq_true valid))
  | blend =>
    read_row
    rw [D.low0,D.low1,D.low2]
    change (((Low.L1*2*(615538/10^6):ℚ):ℝ))*D.lowE+(-(Low.L1:ℝ)*D.lowU+ -D.lowV) ≤ 0
    push_cast
    have h : (Low.L1:ℝ)*(2*(615538/10^6)*D.lowE-D.lowU) ≤ D.lowV := D.low_blend Low.L1
    linarith only [h]
  | curve k =>
    read_row
    rw [D.low1]
    have h (b : Stage) : D.port (.global b) .productLo+
        (((-2:ℚ):ℝ)*D.port (.directed b) (.curveError k b)+ -D.port (.directed b) .width)=D.curveStage k b := by
      have h := D.curve_ports b k; push_cast; linarith only [h]
    simp only [Rat.cast_neg,Rat.cast_ofNat] at h
    simp only [Rat.cast_ofNat,h]
    exact D.mesh_curve src (of_decide_eq_true valid)
  | entropy =>
    read_row
    simp only [D.low0,D.lowerPort,normalizer]; ring
  | meshV k =>
    read_row
    simp only [D.low2,D.gainPort,D.lowerPort,D.profilePort]
    simpa only [sub_eq_add_neg,add_assoc] using D.mesh_finite src (k:=k) (of_decide_eq_true valid)
  | spectral k =>
    read_row
    simp only [D.low0,D.low1,D.spectralPort,D.lowerPort,D.profilePort]
    have h := D.mesh_spec src (k:=k) (of_decide_eq_true valid)
    change _ ≤ D.normalizer
    simp only [Rat.cast_mul,Rat.cast_ofNat,sub_eq_add_neg,add_assoc] at h ⊢
    change _ ≤ D.normalizer at h
    have eq : (Certificate.blendSpec:ℝ)=(Low.L53:ℝ) := rfl
    have sq : (Certificate.s₀:ℝ)=615538/10^6 := by unfold Certificate.s₀; push_cast; rfl
    rw [eq,sq]; linarith only [h]
  | tailOne k =>
    read_row
    simp only [D.gainPort,D.low2,D.low0,D.sum_rewards,D.prof_score]
    linarith only [D.tail_one src (k:=k) (of_decide_eq_true valid)]
  | tailTwo k =>
    read_row
    simp only [D.gainPort,D.low2,D.low0,D.sum_rewards,D.prof_score]
    linarith only [D.tail_two src (k:=k) (of_decide_eq_true valid)]

end Scene
end
end Frankl.Reduction
#print axioms Frankl.Reduction.Scene.row_sound
