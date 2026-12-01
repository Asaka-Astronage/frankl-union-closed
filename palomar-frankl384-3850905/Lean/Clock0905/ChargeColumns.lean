module

public import Clock0905.EntropyData
public import Clock0905.ChargeData
public import Clock0905.MeshData
public import Walk

@[expose] public section

namespace Clock0905Private.ChargeColumns
end Clock0905Private.ChargeColumns
open Clock0905Private.ChargeColumns

namespace Frankl.Clock0905
open Finset History Real
noncomputable section
variable {n : ℕ}
abbrev Table0905 := Fin 233 → ℚ
def height0905 (profile : Fin 12) (stage : Fin 123) (v : Fin 233) :=
  meshVectors[meshIndex[profile][stage]][v]
def costTable (p : Fin 12) (stage : Fin 123) := meshTable hi0905 (height0905 p stage)
def rowGain (row : ChargeRow) (b : Fin 122) := gainTable (fittedCap row b) hi0905 lowerLogTwo

theorem hi0905_sound (v : Fin 233) : binEntropy (gridX v) ≤ (hi0905 v:ℝ) := by
  simpa only [gridX, show (10:ℝ)^8 = 100000000 by norm_num] using
    entropyOK_sound (x:=grid0905[v]) (H:=hi0905 v) (hi0905_OK v)

variable (F : Finset (Finset (Coords n))) [Nonempty ↥F] (H : Finset (Coords n))

def nodePay (P : Finset (Coords n)) (i : Coords n) (f : Table0905) :=
  (state (FamilyLaw.p F) (FamilyLaw.member F) P).mean fun h =>
    roundEval (rate (FamilyLaw.p F) (FamilyLaw.member F) P i h)
      (rate_bounds _ _ _ _ _) (fun v => (f v:ℝ))

theorem nodePay_gain (P : Finset (Coords n)) (i : Coords n) (row : ChargeRow) (b : Fin 122) :
    nodePay F P i (rowGain row b) ≤ capGain F P i (fittedCap row b).B := by
  apply Law.mean_mono
  intro h
  exact gainTable_sound (fittedCap_ok row b) _ hi0905_sound lowerLogTwo_sound _ _

theorem nodePay_input (P : Finset (Coords n)) (i : Coords n) (profile : Fin 12) (b : Fin 123) :
    input (FamilyLaw.p F) (FamilyLaw.member F) P i ≤ nodePay F P i (costTable profile b) := by
  unfold input Law.inputEntropy nodePay state
  apply Law.mean_mono; intro h
  exact meshTable_sound hi0905 (height0905 profile b) hi0905_sound
    (mesh_vectors_OK (meshIndex[profile][b])) _ _

theorem nodePay_end (P : Finset (Coords n)) (i : Coords n) :
    endpointMass F P i ≤ nodePay F P i endNode := by
  apply Law.mean_mono; intro h
  exact endNode_sound _ _

abbrev clockLaw := stageLaw length0905 length0905_pos

/-- Unnormalized occupation of physical histories at one unit of stage probability. -/
def overRanks (f : (i : Coords n) → OtherStages i 122 → Equiv.Perm (Fin n) → ℝ) :=
  ∑ i ∈ H, (labelLaw {v : Coords n // v ≠ i} clockLaw).mean fun θ =>
    (Law.uniform (Equiv.Perm (Fin n))).mean (f i θ)

def gridMarginal (b : Fin 122) (f : Table0905) := overRanks H
  (fun i θ τ => rankStat H i θ τ b (fun P => nodePay F P i f)) / 122

def marginalCharge (row : ChargeRow) (b : Fin 122) :=
  let j := row.previous.succ
  let pay := gridMarginal F H
  let debit := pay j endNode * (binary (fittedCap row b).plusHi:ℝ)
  let cost := pay b (costTable row.profile b.castSucc)
  if b < j then pay b (rowGain row b) - debit
  else if b=j then pay row.previous.castSucc (rowGain row b)/2 - debit - cost/2 else -cost

theorem _root_.Clock0905Private.ChargeColumns.over_sub (f g : (i : Coords n) → OtherStages i 122 → Equiv.Perm (Fin n) → ℝ) :
    overRanks H (fun i θ τ => f i θ τ-g i θ τ) = overRanks H f-overRanks H g := by
  simp [overRanks,Law.mean_sub,sum_sub_distrib]
theorem _root_.Clock0905Private.ChargeColumns.over_scale (a : ℝ) (f : (i : Coords n) → OtherStages i 122 → Equiv.Perm (Fin n) → ℝ) :
    overRanks H (fun i θ τ => a*f i θ τ) = a*overRanks H f := by
  simp [overRanks,Law.mean_smul,mul_sum]
theorem _root_.Clock0905Private.ChargeColumns.over_mono {f g : (i : Coords n) → OtherStages i 122 → Equiv.Perm (Fin n) → ℝ}
    (h : ∀ i θ τ, f i θ τ ≤ g i θ τ) : overRanks H f ≤ overRanks H g :=
  sum_le_sum fun i _ => Law.mean_mono _ fun θ => Law.mean_mono _ (h i θ)

theorem _root_.Clock0905Private.ChargeColumns.stat_mono (i : Coords n) (θ : OtherStages i 122) (τ : Equiv.Perm (Fin n))
    (b : Fin 122) {f g : Finset (Coords n) → ℝ} (h : ∀ P, f P ≤ g P) :
    rankStat H i θ τ b f ≤ rankStat H i θ τ b g := rank_mono fun _ _ => h _

theorem _root_.Clock0905Private.ChargeColumns.marginal_sound (row : ChargeRow) (b : Fin 122) :
    122 * marginalCharge F H row b ≤ overRanks H (fun i θ τ =>
      stageCharge F H i θ τ b row.previous.succ row.previous.castSucc (fun t => (fittedCap row t).B)) := by
  let j := row.previous.succ
  let L : ℝ := binary (fittedCap row b).plusHi
  let G := fun (t : Fin 122) i θ τ => rankStat H i θ τ t (fun P => nodePay F P i (rowGain row b))
  let C := fun i θ τ => rankStat H i θ τ j (fun P => nodePay F P i endNode)
  let A := fun i θ τ => rankStat H i θ τ b (fun P => nodePay F P i (costTable row.profile b.castSucc))
  have gains (t i θ τ) := stat_mono H i θ τ t (fun P => nodePay_gain F P i row b)
  have costs (i θ τ) := stat_mono H i θ τ b (fun P => nodePay_input F P i row.profile b.castSucc)
  have debits (i θ τ) :
      rankStat H i θ τ j (fun P => endpointMass F P i) * log (1+(fittedCap row b).B) ≤ L*C i θ τ := by
    have bounds := (fittedCap row b).sound (fittedCap_ok row b)
    have nonneg : 0 ≤ rankStat H i θ τ j (fun P => endpointMass F P i) := by
      rw [← rank_constant n 0]
      apply rank_mono
      intro r _; apply Law.mean_nonneg; intro h; split <;> norm_num
    have le := stat_mono H i θ τ j (fun P => nodePay_end F P i)
    rw [mul_comm L]
    exact mul_le_mul le bounds.2.1.2 (log_nonneg (by linarith [bounds.1.1])) (nonneg.trans le)
  rcases lt_trichotomy b j with h|h|h
  · change b < row.previous.succ at h
    simp only [marginalCharge,stageCharge,h,ite_true]
    change 122*(overRanks H (G b)/122-overRanks H C/122*L) ≤ _
    calc
      _ = overRanks H (fun i θ τ => G b i θ τ-L*C i θ τ) := by rw [over_sub,over_scale]; ring
      _ ≤ _ := over_mono H (fun i θ τ => sub_le_sub (gains b i θ τ) (debits i θ τ))
  · change b = row.previous.succ at h; subst b
    simp only [marginalCharge,stageCharge,lt_irrefl,ite_false,ite_true]
    change 122*(overRanks H (G row.previous.castSucc)/122/2-overRanks H C/122*L-overRanks H A/122/2) ≤ _
    calc
      _ = overRanks H (fun i θ τ => (1/2)*G row.previous.castSucc i θ τ-L*C i θ τ-(1/2)*A i θ τ) := by
        rw [over_sub,over_sub,over_scale,over_scale,over_scale]; ring
      _ ≤ _ := by
        apply over_mono; intro i θ τ
        linarith only [gains row.previous.castSucc i θ τ,debits i θ τ,costs i θ τ]
  · change row.previous.succ < b at h
    simp only [marginalCharge,stageCharge,not_lt.mpr h.le,h.ne',ite_false]
    change 122 * -(overRanks H A/122) ≤ _
    calc
      _ = overRanks H (fun i θ τ => (-1)*A i θ τ) := by rw [over_scale]; ring
      _ ≤ _ := by apply over_mono; intro i θ τ; simpa [A] using neg_le_neg (costs i θ τ)

/-- All 72 priced adaptive rows, with the actual certificate gain and mesh tables.
M and L are any fresh middle/low suffix reaching the full family. -/
theorem certificate_adaptiveCharge (closed : Closed F) (t : Fin 72)
    (M L : List (Coords n)) (hM : Order.Reads (fun _ _ => True) H M)
    (hL : Order.Reads (fun _ _ => True) (Order.finish H M) L)
    (full : Order.finish (Order.finish H M) L = univ) :
    let row := chargeRows[t]
    (row.price:ℝ)*((∑ b, columnWeight length0905 length0905_pos b * marginalCharge F H row b) -
      Order.cost (fun P i => nodePay F P i (costTable row.profile (Fin.last 122))) H M -
      Order.cost (input (FamilyLaw.p F) (FamilyLaw.member F)) (Order.finish H M) L) ≤ 0 := by
  dsimp only
  let row := chargeRows[t]
  let B := fun b => ((fittedCap row b).B:ℝ)
  let u := FamilyLaw.p F
  let A := FamilyLaw.member F
  have h := weighted_adaptive_charge F H closed clockLaw row.previous.succ row.previous.castSucc
    (Fin.castSucc_lt_succ (i:=row.previous)) B (fun b => ((fittedCap row b).sound (fittedCap_ok row b)).1)
  let f := fun b i θ τ => stageCharge F H i θ τ b row.previous.succ row.previous.castSucc B
  have comm : (∑ i ∈ H, clockLaw.mean (fun b => (labelLaw {v : Coords n // v ≠ i} clockLaw).mean
      (fun θ => (Law.uniform (Equiv.Perm (Fin n))).mean (f b i θ)))) =
      ∑ b, clockLaw.mass b * overRanks H (f b) := by
    unfold overRanks Law.mean
    simp_rw [mul_sum]; rw [sum_comm]
  rw [show (∑ b, columnWeight length0905 length0905_pos b * marginalCharge F H row b) =
      ∑ b, clockLaw.mass b * (122*marginalCharge F H row b) from
      sum_congr rfl fun b _ => by unfold columnWeight clockLaw; ring]
  have a := sum_le_sum (s:=univ) fun b _ =>
    mul_le_mul_of_nonneg_left (marginal_sound F H row b) (clockLaw.nonneg b)
  have mid := walk_input u A M H hM
  have low := walk_input u A L (Order.finish H M) hL
  rw [full,FamilyLaw.full_entropy] at low
  have mc := Order.cost_mono (Order.reads_mono hM (fun P i _ _ _ _ => nodePay_input F P i row.profile (Fin.last 122)))
  change (row.price:ℝ)*_ ≤ 0
  apply mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _)
  change _ ≤ log F.card - (state u A H).entropy at h
  rw [← comm] at a
  linarith only [a,h,mid,low,mc]

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.certificate_adaptiveCharge
