module

public import Clock0905.TableStep
public import Clock0905.PhaseDiagonal

@[expose] public section

namespace Frankl.Clock0905
open Finset History Real
noncomputable section
set_option maxRecDepth 8000

def qMark (a x : ℚ) := min ((1-a)/a*x) (1-x)
def qDiagonal (a x : ℚ) := x*x + qMark a x*qMark a x
def fRat (f : IntTable) (i : Fin 233) : ℚ := (f.get i.val:ℚ)/10^14

/-- Only a diagonal entropy check per node is required for the entire
symmetric phase kernel. A center is checked separately from its bank. -/
def phaseOK (a : ℚ) (f : IntTable) (i : Fin 233) : Bool :=
  let q := qDiagonal a (gridQ i)
  decide (0 ≤ q ∧ q ≤ 1 ∧ 0 ≤ fRat f i ∧ (fRat f i)^2 ≤ (Grid.hBounds q).1)

structure PhaseBank where
  cut : ℚ
  inRange : 1/2 < cut ∧ cut < 1
  feature : IntTable
  checked : ∀ i, phaseOK cut feature i = true

def PhaseBank.threshold (B : PhaseBank) : Clipping.Threshold :=
  ⟨B.cut,by simpa using (Rat.cast_lt (K:=ℝ)).mpr B.inRange.1,by exact_mod_cast B.inRange.2⟩

theorem PhaseBank.feature_bound (B : PhaseBank) (i : Fin 233) :
    let a := B.threshold
    0 ≤ (fRat B.feature i:ℝ) ∧ (fRat B.feature i:ℝ) ≤ sqrt (binEntropy (a.rate (gridX i) (gridX i))) := by
  dsimp only
  obtain ⟨hl,hr,pos,ff⟩ := of_decide_eq_true (B.checked i)
  have e := (Rat.cast_le (K:=ℝ)).mpr ff |>.trans (Grid.hBounds_sound hl hr).1
  simp only [qDiagonal,qMark,Rat.cast_add,Rat.cast_mul,Rat.cast_min,Rat.cast_div,Rat.cast_sub,
    Rat.cast_one,Rat.cast_pow,gridQ_cast] at e
  refine ⟨by exact_mod_cast pos, Real.le_sqrt_of_sq_le ?_⟩
  exact e

theorem PhaseBank.step (B : PhaseBank) (center : ℚ) {old new : IntTable}
    (floor : ∀ i, scaled old i ≤ 2*center*fRat B.feature i - center^2)
    (W : LiftWitness old new) : PhysicalTable new := by
  let a := B.threshold
  let u := fun i => a.mark (gridX i)
  let f := fun i => (fRat B.feature i:ℝ)
  have ratio : 0 ≤ a.ratio ∧ a.ratio ≤ 1 := by
    exact ⟨div_nonneg (sub_nonneg.mpr a.lt_one.le) a.pos.le,
      (div_le_one a.pos).mpr (by linarith [a.half_lt])⟩
  have bounds (i) : 0 ≤ u i ∧ u i ≤ gridX i ∧ u i ≤ 1-gridX i := by
    have h := grid_range i
    refine ⟨le_min (mul_nonneg ratio.1 h.1) (sub_nonneg.mpr h.2),?_,min_le_right ..⟩
    exact (min_le_left ..).trans (by simpa using mul_le_mul_of_nonneg_right ratio.2 h.1)
  apply W.physical (signFeature u) (fun i => (f i)^2/2) (signFeature f) (fun _ => (center:ℝ))
    (sign_allowed u bounds).1 (sign_allowed u bounds).2
  · intro i j
    rw [signDot]; unfold signFeature; rw [(phase_as_finite f center i j).1]
    have h := mul_le_mul (B.feature_bound i).2 (B.feature_bound j).2 (B.feature_bound j).1 (sqrt_nonneg _)
    have hi : 0 ≤ binEntropy (a.rate (gridX i) (gridX i)) := by
      obtain ⟨p,q,r,_⟩ := of_decide_eq_true (B.checked i)
      have h := binEntropy_nonneg (Rat.cast_nonneg (K:=ℝ).mpr (show 0 ≤ qDiagonal B.cut (gridQ i) from p))
        ((Rat.cast_le (K:=ℝ)).mpr q |>.trans_eq Rat.cast_one)
      simpa only [qDiagonal,qMark,Rat.cast_add,Rat.cast_mul,Rat.cast_min,Rat.cast_div,Rat.cast_sub,
        Rat.cast_one,gridQ_cast,a,PhaseBank.threshold,Clipping.Threshold.rate,Clipping.Threshold.mark,Clipping.Threshold.ratio] using h
    rw [← Real.sqrt_mul hi] at h
    exact h.trans (Clipping.clipped_diagonal (a:=a) _ _ (grid_range i) (grid_range j))
  · intro i
    unfold signFeature; rw [(phase_as_finite f center i i).2]
    simpa only [scaled,Rat.cast_div,Rat.cast_pow,Rat.cast_intCast,Rat.cast_ofNat,Rat.cast_sub,
      Rat.cast_mul] using (Rat.cast_le (K:=ℝ)).mpr (floor i)

end
end Frankl.Clock0905
