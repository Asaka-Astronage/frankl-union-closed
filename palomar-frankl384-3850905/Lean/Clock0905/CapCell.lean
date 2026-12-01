module

public import Clock0905.CapRounding
public import Clock0905.RoundedRows

@[expose] public section

namespace Frankl.Clock0905
open Real Set
noncomputable section

def cellDebit (B l r : ℝ) :=
  if l < (1+B)/2 ∧ 1/2 < r then (r-l)^2/(2*(1-B^2)) else 0

theorem cap_cell {B l r t : ℝ} (hB : B ∈ Ico (0:ℝ) 1) (ht : t ∈ Icc (0:ℝ) 1) (hlr : l ≤ r) :
    (1-t)*phi B l + t*phi B r - phi B ((1-t)*l+t*r) ≤ cellDebit B l r := by
  unfold cellDebit; split_ifs with active
  · exact phi_chord hB ht
  · have left := mul_nonneg ht.1 (sub_nonneg.mpr hlr)
    have right := mul_nonneg (sub_nonneg.mpr ht.2) (sub_nonneg.mpr hlr)
    by_cases low : r ≤ 1/2
    · simp [phi_lower_branch hB.1 low, phi_lower_branch hB.1 (hlr.trans low),
        phi_lower_branch hB.1 (show (1-t)*l+t*r ≤ 1/2 by linarith)]
    · have h : (1+B)/2 ≤ l := le_of_not_gt (fun h => active ⟨h,lt_of_not_ge low⟩)
      rw [phi_upper_branch h,phi_upper_branch (h.trans hlr),
        phi_upper_branch (show (1+B)/2 ≤ (1-t)*l+t*r by linarith)]
      unfold gainAt; linarith only

/-- The same nodal debit must dominate the error of each incident cell, as in the JSON
checker. This form accepts a table already rounded down by the logarithm evaluator. -/
theorem cap_round_table (B q : ℝ) (hB : B ∈ Ico (0:ℝ) 1) (hq : q ∈ Icc (0:ℝ) 1)
    (table : Fin 233 → ℝ)
    (both : ∀ i : Fin 232, let e := cellDebit B (gridX i.castSucc) (gridX i.succ)
      table i.castSucc ≤ phi B (gridX i.castSucc)-e ∧ table i.succ ≤ phi B (gridX i.succ)-e) :
    roundEval q hq table ≤ phi B q := by
  unfold roundEval
  generalize_proofs h
  let i := h.choose
  let l := gridX i.castSucc
  let r := gridX i.succ
  have edges : l≤q ∧ q≤r := h.choose_spec
  let t := (q-l)/(r-l)
  have pos : 0<r-l := sub_pos.mpr (grid_strict (Fin.castSucc_lt_succ (i:=i)))
  have ht : t ∈ Icc (0:ℝ) 1 := ⟨div_nonneg (sub_nonneg.mpr edges.1) pos.le,
    (div_le_one pos).mpr (sub_le_sub_right edges.2 _)⟩
  have eq : (1-t)*l+t*r=q := by dsimp [t]; field_simp [pos.ne']; ring
  have a := mul_le_mul_of_nonneg_left (both i).1 (sub_nonneg.mpr ht.2)
  have b := mul_le_mul_of_nonneg_left (both i).2 ht.1
  have u := cap_cell hB ht (le_of_lt (lt_of_sub_pos pos))
  rw [eq] at u
  change (1-t)*table i.castSucc+t*table i.succ ≤ _
  change (1-t)*table i.castSucc ≤ (1-t)*(phi B l-cellDebit B l r) at a
  change t*table i.succ ≤ t*(phi B r-cellDebit B l r) at b
  linarith only [a,b,u]

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.cap_round_table
