module

public import Clock0905.CommonRows
public import BitBudget

@[expose] public section

namespace Clock0905Private.FiberGrid
end Clock0905Private.FiberGrid
open Clock0905Private.FiberGrid

namespace Frankl.Clock0905
open Finset History
noncomputable section

theorem _root_.Clock0905Private.FiberGrid.exists_roundLaw (q : ℝ) (hq : q ∈ Set.Icc (0:ℝ) 1) :
    ∃ Q : Law (Fin 233), ∀ f, Q.mean f = roundEval q hq f := by
  unfold roundEval
  generalize_proofs hc
  let i := hc.choose
  let t := (q-gridX i.castSucc)/(gridX i.succ-gridX i.castSucc)
  have edges : gridX i.castSucc ≤ q ∧ q ≤ gridX i.succ := hc.choose_spec
  have width := sub_pos.mpr (grid_strict (Fin.castSucc_lt_succ (i:=i)))
  have ht : t ∈ Set.Icc (0:ℝ) 1 := ⟨div_nonneg (sub_nonneg.mpr edges.1) width.le,
    (div_le_one width).mpr (sub_le_sub_right edges.2 _)⟩
  refine ⟨(Law.bern t ht).map (fun b => if b then i.succ else i.castSucc),?_⟩
  intro f; rw [Law.map_mean,Law.bern_mean]; rfl

def roundLaw (q : ℝ) (hq : q ∈ Set.Icc (0:ℝ) 1) := (exists_roundLaw q hq).choose
theorem roundLaw_mean (q : ℝ) (hq) (f) :
    (roundLaw q hq).mean f = roundEval q hq f := (exists_roundLaw q hq).choose_spec f

theorem roundLaw_unbiased (q : ℝ) (hq) : (roundLaw q hq).mean gridX = q := by
  obtain ⟨k,t,_,a,b⟩ := round_cell q hq gridX
  exact (roundLaw_mean ..).trans (b.trans a.symm)

variable {Ω α : Type*} [Fintype Ω] [Fintype α] [DecidableEq α]
variable (p : Law Ω) (A : Ω → Finset α)

def readCoin (T : Finset α) (i : α) (h : Finset α) :=
  roundLaw (rate p A T i h) (rate_bounds p A T i h)

def readLaw (T : Finset α) (i : α) := (state p A T).mix (readCoin p A T i)

def sharedLaw (S T : Finset α) (i : α) (h : Finset α) :=
  (fiberLaw p A S h).mix (readCoin p A T i ∘ obs A T)

theorem readLaw_samples (T : Finset α) (i : α) (f) :
    (readLaw p A T i).mean f = p.mean (fun w => (readCoin p A T i (obs A T w)).mean f) := by
  rw [readLaw,Law.mix_mean,state,Law.map_mean]; rfl

theorem sharedLaw_mix (S T : Finset α) (i : α) :
    (state p A S).mix (sharedLaw p A S T i) = readLaw p A T i := by
  apply Law.eq_of_mean; intro f
  simp only [Law.mix_mean,sharedLaw,Function.comp_apply,readLaw_samples]
  exact p.tower (obs A S) _

theorem sharedLaw_rate {S T : Finset α} (hST : S ⊆ T) (i : α) (h : Finset α) :
    (sharedLaw p A S T i h).mean gridX = rate p A S i h := by
  simp only [sharedLaw,Law.mix_mean,Function.comp_apply,readCoin,roundLaw_unbiased]
  have e := p.tower_refine (obs A T) (trace S) (Law.indicator ∘ bit A i) h
  rwa [trace_refine A hST] at e

theorem readLaw_nodePay {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F]
    (T : Finset (Coords n)) (i : Coords n) (f : Table0905) :
    (readLaw (FamilyLaw.p F) (FamilyLaw.member F) T i).mean (fun v => (f v:ℝ)) = nodePay F T i f := by
  simp only [readLaw,Law.mix_mean,readCoin,roundLaw_mean,nodePay]

/-- Both endpoint tests belong to a single line. The upper bound can choose
a different valid continuation for each conditional law. -/
structure CellSupport (D C : Table0905) (value : Law (Fin 233) → ℝ) : Prop where
  cell : ∀ k : Fin 232, ∃ a b : ℝ,
    C k.castSucc ≤ a*gridX k.castSucc+b ∧ C k.succ ≤ a*gridX k.succ+b ∧
    ∀ Q, Q.mean (fun v => (D v:ℝ)) + (a*Q.mean gridX+b) ≤ value Q

theorem support_at_rate {Y : Type*} [Fintype Y] {D C : Table0905} {value}
    (cert : CellSupport D C value) (q : ℝ) (hq) (μ : Law Y) (Q : Y → Law (Fin 233))
    (tower : μ.mean (fun w => (Q w).mean gridX) = q) :
    roundEval q hq (fun v => (C v:ℝ)) ≤
      μ.mean (fun w => value (Q w) - (Q w).mean (fun v => (D v:ℝ))) := by
  obtain ⟨k,t,ht,eq,ec⟩ := round_cell q hq (fun v => (C v:ℝ))
  obtain ⟨a,b,hl,hr,line⟩ := cert.cell k
  calc
    _ ≤ a*q+b := by
      rw [ec,eq]; unfold Mesh.mix
      linarith only [mul_le_mul_of_nonneg_left hl (sub_nonneg.mpr ht.2),
        mul_le_mul_of_nonneg_left hr ht.1]
    _ = μ.mean (fun w => a*(Q w).mean gridX+b) := by
      rw [Law.mean_add,Law.mean_smul,Law.mean_const,tower]
    _ ≤ _ := μ.mean_mono fun w => by linarith only [line (Q w)]

def sharedValue (value : Law (Fin 233) → ℝ) (S T : Finset α) (i : α) :=
  (state p A S).mean (value ∘ sharedLaw p A S T i)

theorem fiber_support {P S T : Finset α} (early : P ⊆ S) (late : S ⊆ T) (i : α)
    {D C : Table0905} {value} (cert : CellSupport D C value) :
    (readLaw p A T i).mean (fun v => (D v:ℝ)) + (readLaw p A P i).mean (fun v => (C v:ℝ)) ≤
      sharedValue p A value S T i := by
  let Q := sharedLaw p A S T i
  let extra := fun k => value (Q k) - (Q k).mean (fun v => (D v:ℝ))
  have paid : (readLaw p A P i).mean (fun v => (C v:ℝ)) ≤ (state p A S).mean extra := by
    rw [readLaw, Law.mix_mean,state,state,Law.map_mean (f:=obs A S),← p.tower (obs A P) (extra ∘ obs A S)]
    apply Law.mean_mono; intro h
    simp only [readCoin,roundLaw_mean]
    apply support_at_rate cert _ _ (fiberLaw p A P h) (Q ∘ obs A S)
    simp only [Q,Function.comp_apply,sharedLaw_rate p A late]
    have e := p.tower_refine (obs A S) (trace P) (Law.indicator ∘ bit A i) h
    rwa [trace_refine A early] at e
  have unmix := congrArg (fun L : Law (Fin 233) => L.mean (fun v => (D v:ℝ))) (sharedLaw_mix p A S T i)
  simp only [Law.mix_mean] at unmix
  dsimp only [extra] at paid
  rw [Law.mean_sub] at paid
  change _ ≤ sharedValue p A value S T i - _ at paid
  linarith only [paid,unmix]

theorem fiber_base (S T : Finset α) (i : α) {D : Table0905} {value}
    (base : ∀ Q : Law (Fin 233), Q.mean (fun v => (D v:ℝ)) ≤ value Q) :
    (readLaw p A T i).mean (fun v => (D v:ℝ)) ≤ sharedValue p A value S T i := by
  rw [← sharedLaw_mix p A S T i,Law.mix_mean]
  exact Law.mean_mono _ fun k => base _

end
end Frankl.Clock0905
