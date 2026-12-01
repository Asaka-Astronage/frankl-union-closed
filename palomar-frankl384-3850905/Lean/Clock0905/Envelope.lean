module

public import Clock0905.WideVector
public import Clock0905.Cash
public import Clock0905.Primal

@[expose] public section

namespace Clock0905Private.Envelope
end Clock0905Private.Envelope
open Clock0905Private.Envelope

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data WideVector
noncomputable section

abbrev envelopeScale : ℤ := 10^15
def roundedQ (t : IntTable) (v : Fin 233) : ℚ := t.get v.val / (envelopeScale:ℚ)

structure LowerTable (f : Table0905) where
  tab : IntTable
  down : ∀ i, roundedQ tab i ≤ f i
structure UpperTable (f : Table0905) where
  tab : IntTable
  up : ∀ i, f i ≤ roundedQ tab i

/-- Enclose both recurrences by local checks. This avoids replaying all earlier
rational slope changes every time a single node is read. -/
structure BendWitness (f : Table0905) where
  sl : IntTable
  su : IntTable
  lo : IntTable
  hi : IntTable
  start : roundedQ sl 0 ≤ 0 ∧ 0 ≤ roundedQ su 0 ∧ roundedQ lo 0 ≤ 0 ∧ 0 ≤ roundedQ hi 0
  slope : ∀ i : Fin 231,
    let delta := max 0 (slopeQ f i.castSucc-slopeQ f i.succ)
    roundedQ sl i.succ.castSucc ≤ roundedQ sl i.castSucc.castSucc + delta ∧
    roundedQ su i.castSucc.castSucc + delta ≤ roundedQ su i.succ.castSucc
  value : ∀ i : Fin 232,
    roundedQ lo i.succ ≤ roundedQ lo i.castSucc + roundedQ sl i.castSucc*dx i ∧
    roundedQ hi i.castSucc + roundedQ su i.castSucc*dx i ≤ roundedQ hi i.succ

theorem _root_.Clock0905Private.Envelope.slope_next (f : Table0905) (k : Fin 231) : compSlope f k.succ =
    compSlope f k.castSucc + max 0 (slopeQ f k.castSucc - slopeQ f k.succ) := Fin.induction_succ ..
theorem _root_.Clock0905Private.Envelope.bend_next (f : Table0905) (k : Fin 232) : compensator f k.succ =
    compensator f k.castSucc + compSlope f k * dx k := Fin.induction_succ ..

theorem BendWitness.slopes {f} (w : BendWitness f) (i : Fin 232) :
    roundedQ w.sl i.castSucc ≤ compSlope f i ∧ compSlope f i ≤ roundedQ w.su i.castSucc := by
  induction i using Fin.induction with
  | zero => exact ⟨w.start.1,w.start.2.1⟩
  | succ k ih =>
    rw [slope_next]
    obtain ⟨a,b⟩ := w.slope k
    obtain ⟨u,v⟩ := ih
    exact ⟨a.trans (add_le_add u (le_refl _)),(add_le_add v (le_refl _)).trans b⟩

theorem BendWitness.values {f} (w : BendWitness f) (i : Fin 233) :
    roundedQ w.lo i ≤ compensator f i ∧ compensator f i ≤ roundedQ w.hi i := by
  induction i using Fin.induction with
  | zero => exact w.start.2.2
  | succ k ih =>
    rw [bend_next]
    have pos := (dx_pos k).le
    exact ⟨(w.value k).1.trans (add_le_add ih.1 (mul_le_mul_of_nonneg_right (w.slopes k).1 pos)),
      (add_le_add ih.2 (mul_le_mul_of_nonneg_right (w.slopes k).2 pos)).trans (w.value k).2⟩

def BendWitness.lower {f} (w : BendWitness f) : LowerTable (compensator f) := ⟨w.lo,fun i => (w.values i).1⟩
def BendWitness.upper {f} (w : BendWitness f) : UpperTable (compensator f) := ⟨w.hi,fun i => (w.values i).2⟩

end
end Frankl.Clock0905
