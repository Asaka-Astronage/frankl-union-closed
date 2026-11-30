module

public import SceneBudgets

@[expose] public section

set_option maxHeartbeats 300000
set_option maxRecDepth 8000

namespace Frankl.Reduction
open Finset Frankl.Order History GridRounding
noncomputable section

/-- A supporting line may depend on the earlier rounding cell. Its guarantee must hold
for every conditional law at the later read. -/
structure TailSupport (base bonus : N → ℝ) : Prop where
  cell : ∀ t : I, ∃ a c : ℝ,
    bonus t.castSucc ≤ a*x t.castSucc+c ∧ bonus t.succ ≤ a*x t.succ+c ∧
    ∀ Q : Law N, Q.mean base+(a*Q.mean x+c) ≤ bestTail Q

private theorem cell_bound {Y : Type*} [Fintype Y] {q : ℝ} (C : Cell q)
    (μ : Law Y) (Q : Y → Law N) {d c : N → ℝ} (cert : TailSupport d c)
    (tower : μ.mean (fun w => (Q w).mean x)=q) :
    C.law.mean c ≤ μ.mean (fun w => bestTail (Q w) - (Q w).mean d) := by
  obtain ⟨a,b,hl,hr,line⟩ := cert.cell C.idx
  calc
    C.law.mean c ≤ C.law.mean (fun v => a*x v+b) := by
      apply C.support_mono
      intro z; cases z
      · exact hl
      · exact hr
    _ = μ.mean (fun w => a*(Q w).mean x+b) := by
      simp only [Law.mean_add,Law.mean_smul,Law.mean_const,C.mean_x,tower]
    _ ≤ _ := μ.mean_mono fun w => (le_sub_iff_add_le').mpr (line (Q w))

variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)}

theorem fiber_bonus (P S T : Finset (Fin n)) (i : Fin n) (earlier : P⊆S) (later : S⊆T)
    {d c : N → ℝ} (cert : TailSupport d c) :
    (nodes p A T i).mean d + (nodes p A P i).mean c ≤
      (state p A S).mean (fun k => bestTail (fiberNodes p A T i S k)) := by
  let Q := fun k => fiberNodes p A T i S k
  let extra := fun k => bestTail (Q k) - (Q k).mean d
  have bound : (nodes p A P i).mean c ≤ (state p A S).mean extra := by
    rw [nodes,Law.mix_mean]
    change _ ≤ (p.map (obs A S)).mean extra
    rw [Law.map_mean, ← p.tower (obs A P) (extra ∘ obs A S)]
    apply Law.mean_mono
    intro h
    apply cell_bound (roundedCell p A P i h) (fiberLaw p A P h) (fun w => Q (obs A S w)) cert
    change (fiberLaw p A P h).mean (fun w => (fiberNodes p A T i S (obs A S w)).mean x)=_
    simp only [fiber_node_x p A T i later]
    exact rate_tower p A i earlier h
  have unmix : (state p A S).mean (fun k => (Q k).mean d)=(nodes p A T i).mean d := by
    rw [← node_mixture p A T i S,Law.mix_mean]
  change _ ≤ (state p A S).mean (fun k => bestTail (Q k)-(Q k).mean d) at bound
  rw [Law.mean_sub,unmix] at bound
  linarith only [bound]

namespace Scene
variable (D : Scene p A)
def marginal (b : Stage) (f : N → ℝ) := D.stages b (fun c => (nodeLaw p A c).mean f)

theorem affineTail (j b : Fin 96) (jb : j.val+1≤b.val) {d c : N → ℝ} (test : TailSupport d c) :
    D.marginal b.castSucc d+D.marginal j.castSucc c ≤ D.tailStage (j.val+1) b := by
  unfold marginal tailStage
  rw [D.high_stage,D.high_stage]
  simp only [Mass.map_apply,Function.comp_def]
  rw [← Mass.add]
  apply Mass.mono
  intro h
  exact fiber_bonus _ _ _ h.1 (previous_subset D.H h.1 j h.2 (Nat.lt_succ_self _))
    (subsequent_superset D.H h.1 b h.2 jb) test

theorem affineTail_zero (b : Fin 96) (d : N → ℝ) (valid : ∀ Q : Law N, Q.mean d ≤ bestTail Q) :
    D.marginal b.castSucc d ≤ D.tailStage 0 b := by
  unfold marginal tailStage
  rw [D.high_stage,Mass.map_apply]
  apply (highMass D.H).mono
  intro h
  change (nodes p A (D.highCtx b h).1 h.1).mean d ≤ (state p A _).mean _
  rw [← node_mixture p A (D.highCtx b h).1 h.1 (D.boundary 0 h),Law.mix_mean]
  exact Law.mean_mono _ fun k => valid _

theorem affineBudget (src : Source p A) (j : ℕ) :
    (∑ b : Fin 96, if j≤b.val then D.tailStage j b else 0) + D.gain 96 + D.lowV ≤
      (∑ b : Fin 96, if j≤b.val then D.prof 10 b.castSucc else 0)+D.prof 10 96+D.lowE := by
  have k : 10∈Frankl.Certificate.Data.activeProfiles := by decide
  apply (D.tail_averaged src j).trans
  refine add_le_add (add_le_add ?_ (D.profile_input k 96)) (le_refl D.lowE)
  apply sum_le_sum
  intro b _
  split_ifs
  · exact D.profile_input k b.castSucc
  · exact le_rfl

theorem spectralBlend (src : Source p A) :
    (Low.L53:ℝ)*(2*(61505352/10^8)*D.lowE-D.lowU) +
      (∑ b,(D.specStage b+D.nodeL b-D.prof 9 b)) ≤ D.normalizer :=
  D.mesh_spec src (by decide)
end Scene
end
end Frankl.Reduction
#print axioms Frankl.Reduction.Scene.spectralBlend
#print axioms Frankl.Reduction.Scene.affineBudget
#print axioms Frankl.Reduction.Scene.affineTail
