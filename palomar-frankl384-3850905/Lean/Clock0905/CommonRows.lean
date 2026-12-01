module

public import Clock0905.GridConvex

@[expose] public section

namespace Clock0905Private.CommonRows
end Clock0905Private.CommonRows
open Clock0905Private.CommonRows

namespace Frankl.Clock0905
open Finset History Real
noncomputable section
variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (H : Finset (Coords n))

def hingeTable (k v : Fin 233) : ℚ := max 0 (gridQ k - gridQ v) / gridQ k

theorem _root_.Clock0905Private.CommonRows.hingePay (P : Finset (Coords n)) (i : Coords n) (k : Fin 233) :
    nodePay F P i (hingeTable k) =
      (state (FamilyLaw.p F) (FamilyLaw.member F) P).mean
        (leftHinge (gridX k) ∘ rate (FamilyLaw.p F) (FamilyLaw.member F) P i) := by
  have eq : (fun v => (hingeTable k v:ℝ)) = leftHinge (gridX k) ∘ gridX := by
    funext v; simp [hingeTable,leftHinge,gridQ_cast]
  simp only [nodePay,eq,round_hinge]; rfl

theorem _root_.Clock0905Private.CommonRows.hinge_valid : hingeRows.all (fun r =>
    decide (r.first < r.last ∧ 0 < grid0905[r.knot])) := by decide +kernel

/-- The same physical marginal used for the ordered charges satisfies the
certificate's pair order rows after the random permutation is included. -/
theorem certificate_common_pairOrder (r : HingeRow) (hr : r ∈ hingeRows) :
    (r.price:ℝ)*(gridMarginal F H r.first (hingeTable r.knot) -
      gridMarginal F H r.last (hingeTable r.knot)) ≤ 0 := by
  have ok := of_decide_eq_true (List.all_eq_true.mp hinge_valid r hr)
  apply mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _)
  apply sub_nonpos.mpr
  apply div_le_div_of_nonneg_right _ (by norm_num)
  apply sum_le_sum; intro i _
  apply Law.mean_mono; intro θ
  apply Law.mean_mono; intro τ
  apply rank_mono; intro u _
  simp only [hingePay]
  let A := FamilyLaw.member F
  let P := readPast H i θ τ r.first u
  let Q := readPast H i θ τ r.last u
  have sub : P ⊆ Q := readPast_stage ok.1 u u
  have eq : trace P ∘ obs A Q = obs A P := by
    funext a; simp [Function.comp_def,trace,obs,inter_assoc,inter_eq_right.mpr sub]
  have h := pairOrder (FamilyLaw.p F) (obs A Q) (trace P) (Law.indicator ∘ bit A i)
    (t:=gridX r.knot) (div_pos (Nat.cast_pos.mpr ok.2) (by norm_num))
  rw [eq] at h; exact h

theorem _root_.Clock0905Private.CommonRows.node_add (P : Finset (Coords n)) (i : Coords n) (D G : Table0905) :
    nodePay F P i (fun v => D v+G v) = nodePay F P i D + nodePay F P i G := by
  unfold nodePay; rw [← Law.mean_add]
  congr 1; funext h
  unfold roundEval; push_cast; ring

theorem _root_.Clock0905Private.CommonRows.comp_nonneg (D : Table0905) (v : Fin 233) : 0 ≤ compensator D v := by
  have aux (k : Fin 232) : 0 ≤ compSlope D k := by
    induction k using Fin.induction with
    | zero => exact le_rfl
    | succ k ih => exact add_nonneg ih (le_max_left ..)
  induction v using Fin.induction with
  | zero => exact le_rfl
  | succ k ih => exact add_nonneg ih (mul_nonneg (aux k) (dx_pos k).le)

theorem _root_.Clock0905Private.CommonRows.compPay_nonneg (D : Table0905) (P : Finset (Coords n)) (i : Coords n) :
    0 ≤ nodePay F P i (compensator D) := by
  apply Law.mean_nonneg; intro h
  obtain ⟨k,t,ht,_,e⟩ := round_cell _ (rate_bounds (FamilyLaw.p F) (FamilyLaw.member F) P i h)
    (fun v => (compensator D v:ℝ))
  rw [e]
  exact add_nonneg (mul_nonneg (sub_nonneg.mpr ht.2) (Rat.cast_nonneg.mpr (comp_nonneg D _)))
    (mul_nonneg ht.1 (Rat.cast_nonneg.mpr (comp_nonneg D _)))

def previousStat (f : Fin 122 → ℝ) (b : Fin 122) :=
  if h : b.val = 0 then 0 else f ⟨b.val-1,by omega⟩

/-- The current-interval part of an insideBudget row on the physical
read/cut distribution. C is the (constant in this experiment) earlier bonus.
The upper endpoint uses the next stage, including when the current rank is last. -/
theorem physical_inside_triangle (i : Coords n) (θ : OtherStages i 122) (τ : Equiv.Perm (Fin n))
    (b : Fin 121) (D : Table0905) (profile : Fin 12) (C : ℝ) :
    let j := b.castSucc
    let stat := fun t f => rankStat H i θ τ t (fun P => nodePay F P i f)
    (stat j D - stat j (costTable profile j.castSucc))/2 + C/2 -
      (stat b.succ (compensator D) - previousStat (fun t => stat t (compensator D)) j)/8 ≤
      slotMean n (fun p =>
        if p.2 ≤ p.1.castSucc then
          let P := readPast H i θ τ j p.1.val
          nodePay F P i D + C - input (FamilyLaw.p F) (FamilyLaw.member F) P i
        else 0) := by
  dsimp only
  let j := b.castSucc
  let P := readPast H i θ τ
  let d := fun r => nodePay F (P j r) i D
  let g := fun r => nodePay F (P j r) i (compensator D)
  let a := fun r => input (FamilyLaw.p F) (FamilyLaw.member F) (P j r) i
  let stat := fun (t : Fin 122) f => rankStat H i θ τ t (fun X => nodePay F X i f)
  have gm := (comp_monotone D).1
  have dm := (comp_monotone D).2
  have down : previousStat (fun t => stat t (compensator D)) j ≤ g 0 := by
    unfold previousStat; split_ifs with hz
    · exact compPay_nonneg F D _ _
    · let k : Fin 122 := ⟨j.val-1,by omega⟩
      have lt : k < j := by change j.val-1 < j.val; omega
      rw [← rank_constant n (g 0)]
      exact rank_mono (fun r _ => nodePay_mono_history F (readPast_stage lt r 0) i _ gm)
  have up : g n ≤ stat b.succ (compensator D) := by
    rw [← rank_constant n (g n)]
    exact rank_mono (fun r _ => nodePay_mono_history F (readPast_stage (Fin.castSucc_lt_succ (i:=b)) n r) i _ gm)
  have bound := inside_triangle n d g a C _ _ (fun r _ => by
    dsimp [d,g]; rw [← node_add,← node_add]
    exact nodePay_mono_history F (readPast_rank (Nat.le_succ r)) i _ dm)
    (fun r _ => nodePay_mono_history F (readPast_rank (Nat.le_succ r)) i _ gm)
    (fun r _ => input_antitone _ _ (readPast_rank (Nat.le_succ r)) i) down up
  have ac : rankMean n a ≤ stat j (costTable profile j.castSucc) :=
    rank_mono fun r _ => nodePay_input F _ _ _ _
  rw [slot_after_mean n (fun r => d r+C-a r)]
  apply le_trans _ bound
  change (rankMean n d - stat j (costTable profile j.castSucc)) / 2 + _ - _ ≤ _
  linarith only [ac]

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.certificate_common_pairOrder
#print axioms Frankl.Clock0905.physical_inside_triangle
