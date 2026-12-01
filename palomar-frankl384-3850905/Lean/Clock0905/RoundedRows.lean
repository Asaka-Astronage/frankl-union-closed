module

public import Clock0905.HingeData

@[expose] public section

namespace Clock0905Private.RoundedRows
end Clock0905Private.RoundedRows
open Clock0905Private.RoundedRows

namespace Frankl.Clock0905
open Finset History
noncomputable section

def gridX (i : Fin 233) : ℝ := (grid0905[i]:ℝ)/100000000

set_option maxRecDepth 4096 in
theorem _root_.Clock0905Private.RoundedRows.adjacent : ∀ i : Fin 232, grid0905[i.castSucc] < grid0905[i.succ] := by decide +kernel

theorem grid_strict : StrictMono gridX := by
  apply Fin.strictMono_iff_lt_succ.mpr
  intro i
  exact div_lt_div_of_pos_right (Nat.cast_lt.mpr (adjacent i)) (by norm_num)

theorem _root_.Clock0905Private.RoundedRows.cell_exists {q : ℝ} (hq : q ∈ Set.Icc (0:ℝ) 1) :
    ∃ i : Fin 232, gridX i.castSucc ≤ q ∧ q ≤ gridX i.succ := by
  have first : gridX 0 = 0 := by
    unfold gridX; rw [show grid0905[(0 : Fin 233)] = 0 by decide +kernel]; norm_num
  have last : gridX (Fin.last 232) = 1 := by
    unfold gridX; rw [show grid0905[Fin.last 232] = 100000000 by decide +kernel]; norm_num
  have scan (k : Fin 233) : q ≤ gridX k → ∃ i : Fin 232, gridX i.castSucc ≤ q ∧ q ≤ gridX i.succ := by
    induction k using Fin.induction with
    | zero => intro h; exact ⟨0,first ▸ hq.1,h.trans (grid_strict (Fin.castSucc_lt_succ (i:=(0 : Fin 232)))).le⟩
    | succ i ih =>
      intro h; rcases le_total q (gridX i.castSucc) with h'|h'
      · exact ih h'
      · exact ⟨i,h',h⟩
  exact scan _ (last ▸ hq.2)

/-- Adjacent-node interpolation used for the certificate marginal. -/
def roundEval (q : ℝ) (hq : q ∈ Set.Icc (0:ℝ) 1) (f : Fin 233 → ℝ) :=
  let i := (cell_exists hq).choose
  let t := (q-gridX i.castSucc)/(gridX i.succ-gridX i.castSucc)
  (1-t)*f i.castSucc + t*f i.succ

theorem round_hinge (q : ℝ) (hq : q ∈ Set.Icc (0:ℝ) 1) (k : Fin 233) :
    roundEval q hq (leftHinge (gridX k) ∘ gridX) = leftHinge (gridX k) q := by
  let i := (cell_exists hq).choose
  have bounds := (cell_exists hq).choose_spec
  let l := gridX i.castSucc
  let r := gridX i.succ
  let t := (q-l)/(r-l)
  have h : l≤q ∧ q≤r := bounds
  have pos : 0<r-l := sub_pos.mpr (grid_strict (Fin.castSucc_lt_succ (i:=i)))
  have ht : 0≤t := div_nonneg (sub_nonneg.mpr h.1) pos.le
  have ht' : t≤1 := (div_le_one pos).mpr (sub_le_sub_right h.2 l)
  have side : r ≤ gridX k ∨ gridX k ≤ l := by
    by_cases sk : i.succ ≤ k
    · exact Or.inl (grid_strict.monotone sk)
    · exact Or.inr (grid_strict.monotone (show k ≤ i.castSucc by change k.val ≤ i.val; change ¬ i.val+1 ≤ k.val at sk; omega))
  have exactq : (1-t)*l+t*r=q := by dsimp [t]; field_simp [pos.ne']; ring
  change (1-t)*leftHinge (gridX k) l + t*leftHinge (gridX k) r = _
  rw [← hinge_round ht ht' (by linarith only [pos]) side,exactq]

def roundedStage {α Ω : Type*} [Fintype α] [LinearOrder α] [Fintype Ω]
    (p : Law Ω) (A : Ω → Finset α) (H : Finset α) (b : Fin 122) (f : Fin 233 → ℝ) :=
  ∑ i ∈ H, (1/(122:ℝ))*(labelLaw α (stageLaw length0905 length0905_pos)).mean fun θ =>
    let P := seen H i b θ
    (state p A P).mean fun h => roundEval (rate p A P i h) (rate_bounds p A P i h) f

theorem rounded_certificate_pairOrder {α Ω : Type*} [Fintype α] [LinearOrder α] [Fintype Ω]
    (p : Law Ω) (A : Ω → Finset α) (H : Finset α) (r : HingeRow) (hr : r ∈ hingeRows) :
    let f := leftHinge (gridX r.knot) ∘ gridX
    (r.price:ℝ)*(roundedStage p A H r.first f - roundedStage p A H r.last f) ≤ 0 := by
  dsimp only
  simp only [roundedStage,round_hinge]
  exact certificate_pairOrder p A H r hr

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.rounded_certificate_pairOrder
