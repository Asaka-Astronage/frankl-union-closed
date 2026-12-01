module

public import Clock0905.ChargeColumns

@[expose] public section

namespace Clock0905Private.GridConvex
end Clock0905Private.GridConvex
open Clock0905Private.GridConvex

namespace Frankl.Clock0905
open Finset History Real
noncomputable section

def dx (k : Fin 232) := gridQ k.succ - gridQ k.castSucc
theorem dx_pos (k : Fin 232) : 0 < dx k := by
  apply sub_pos.mpr
  exact (Rat.cast_lt (K:=ℝ)).mp (by simpa only [gridQ_cast] using grid_strict (Fin.castSucc_lt_succ (i:=k)))

def slopeQ (D : Table0905) (k : Fin 232) := (D k.succ-D k.castSucc)/dx k
def compSlope (D : Table0905) : Fin 232 → ℚ := Fin.induction 0
  (fun k a => a + max 0 (slopeQ D k.castSucc - slopeQ D k.succ))
def compensator (D : Table0905) : Table0905 := Fin.induction 0
  (fun k a => a + compSlope D k * dx k)

theorem _root_.Clock0905Private.GridConvex.slope_inc (D : Table0905) (k : Fin 232) :
    D k.succ-D k.castSucc = slopeQ D k * dx k := by
  simp [slopeQ, (dx_pos k).ne']

theorem _root_.Clock0905Private.GridConvex.comp_slope (D : Table0905) (k : Fin 232) : slopeQ (compensator D) k = compSlope D k := by
  simp [slopeQ,compensator,Fin.induction_succ,(dx_pos k).ne']

theorem comp_monotone (D : Table0905) :
    Monotone (slopeQ (compensator D)) ∧ Monotone (slopeQ (fun v => D v + compensator D v)) := by
  have add (i : Fin 232) : slopeQ (fun v => D v + compensator D v) i =
      slopeQ D i + compSlope D i := by rw [← comp_slope]; simp only [slopeQ]; ring
  constructor <;> apply Fin.monotone_iff_le_succ.mpr <;> intro i
  · rw [comp_slope,comp_slope]
    change compSlope D i.castSucc ≤ compSlope D i.castSucc + max 0 _
    simp
  · rw [add,add]
    change _ ≤ slopeQ D i.succ + (compSlope D i.castSucc + max 0 (slopeQ D i.castSucc - slopeQ D i.succ))
    linarith only [le_max_right 0 (slopeQ D i.castSucc - slopeQ D i.succ)]

theorem _root_.Clock0905Private.GridConvex.within {m : ℕ} (f : Fin (m+1) → ℚ) (a b : Fin (m+1)) (hab : a ≤ b)
    (step : ∀ k : Fin m, a ≤ k.castSucc → k.succ ≤ b → f k.castSucc ≤ f k.succ) : f a ≤ f b := by
  induction b using Fin.induction with
  | zero => have eq := le_antisymm hab (Fin.zero_le _); simp [eq]
  | succ k ih =>
    by_cases eq : a = k.succ
    · simp [eq]
    · have le : a ≤ k.castSucc := by
        have h := lt_of_le_of_ne hab eq
        change a.val < k.val+1 at h
        exact Nat.le_of_lt_succ h
      exact (ih le (fun j ha hj => step j ha (hj.trans (Fin.castSucc_lt_succ (i:=k)).le))).trans (step k le le_rfl)

def supportLine (D : Table0905) (i : Fin 232) (x : ℚ) :=
  D i.castSucc + slopeQ D i * (x - gridQ i.castSucc)

theorem grid_support (D : Table0905) (mono : Monotone (slopeQ D)) (i : Fin 232) (v : Fin 233) :
    supportLine D i (gridQ v) ≤ D v := by
  let f := fun v => D v - supportLine D i (gridQ v)
  have inc (k : Fin 232) : f k.succ-f k.castSucc = (slopeQ D k-slopeQ D i)*dx k := by
    dsimp [f,supportLine]
    have e := slope_inc D k
    dsimp [dx] at *
    linarith only [e]
  have zero : f i.castSucc=0 := by simp [f,supportLine]
  suffices 0 ≤ f v by simpa [f] using this
  rcases le_total i.castSucc v with h | h
  · rw [← zero]
    apply within f _ _ h; intro k hk _
    have t := mul_nonneg (sub_nonneg.mpr (mono (show i ≤ k from hk))) (dx_pos k).le
    linarith only [inc k,t]
  · have t := within (fun j => -f j) _ _ h (fun k _ hk => by
      have le : k ≤ i := by change k.val + 1 ≤ i.val at hk; exact show k.val ≤ i.val by omega
      have h' := mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (mono le)) (dx_pos k).le
      linarith only [inc k,h'])
    rw [zero] at t; linarith

theorem _root_.Clock0905Private.GridConvex.round_line (D : Table0905) (mono : Monotone (slopeQ D)) (q : ℝ)
    (hq : q ∈ Set.Icc (0:ℝ) 1) (i : Fin 232) :
    D i.castSucc + (slopeQ D i:ℝ)*(q-gridX i.castSucc) ≤ roundEval q hq (fun v => (D v:ℝ)) := by
  obtain ⟨k,t,ht,eq,e⟩ := round_cell q hq (fun v => (D v:ℝ))
  have bound (v : Fin 233) := (Rat.cast_le (K:=ℝ)).mpr (grid_support D mono i v)
  simp only [supportLine,Rat.cast_add,Rat.cast_mul,Rat.cast_sub,gridQ_cast] at bound
  rw [e,eq]
  unfold Mesh.mix
  linarith only [mul_le_mul_of_nonneg_left (bound k.castSucc) (sub_nonneg.mpr ht.2),
    mul_le_mul_of_nonneg_left (bound k.succ) ht.1]

theorem _root_.Clock0905Private.GridConvex.active_line (D : Table0905) (q : ℝ) (hq : q ∈ Set.Icc (0:ℝ) 1) :
    ∃ i : Fin 232, roundEval q hq (fun v => (D v:ℝ)) =
      D i.castSucc + (slopeQ D i:ℝ)*(q-gridX i.castSucc) := by
  obtain ⟨i,t,_,eq,e⟩ := round_cell q hq (fun v => (D v:ℝ))
  use i
  have h := congrArg (fun z : ℚ => (z:ℝ)) (slope_inc D i)
  simp only [dx,Rat.cast_mul,Rat.cast_sub,gridQ_cast] at h
  rw [e,eq]
  unfold Mesh.mix
  linarith only [congrArg (t*·) h]

variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F]

theorem nodePay_mono_history {P Q : Finset (Coords n)} (sub : P ⊆ Q)
    (i : Coords n) (D : Table0905) (mono : Monotone (slopeQ D)) :
    nodePay F P i D ≤ nodePay F Q i D := by
  let u := FamilyLaw.p F
  let A := FamilyLaw.member F
  let x := Law.indicator ∘ bit A i
  let z := fun w => rate u A Q i (obs A Q w)
  have nested : trace P ∘ obs A Q = obs A P := by
    funext a; simp [Function.comp_def,obs,trace,inter_assoc,inter_eq_right.mpr sub]
  have tower (h) : (u.given (obs A P) h).mean z = rate u A P i h := by
    unfold rate Law.rate; rw [← nested]; exact u.tower_refine (obs A Q) (trace P) x h
  let w := fun ω => roundEval (z ω) (rate_bounds u A Q i _) (fun v => (D v:ℝ))
  change (u.map (obs A P)).mean _ ≤ (u.map (obs A Q)).mean _
  rw [Law.map_mean (f:=obs A Q)]
  change _ ≤ u.mean w
  rw [← u.tower (obs A P) w]
  apply Law.mean_mono; intro h
  obtain ⟨k,e⟩ := active_line D _ (rate_bounds u A P i h)
  rw [e,← tower h]
  have bound := (u.given (obs A P) h).mean_mono (fun ω => round_line D mono (z ω)
    (rate_bounds u A Q i _) k)
  rw [Law.mean_add,Law.mean_const,Law.mean_smul,Law.mean_sub,Law.mean_const] at bound
  exact bound

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.nodePay_mono_history
