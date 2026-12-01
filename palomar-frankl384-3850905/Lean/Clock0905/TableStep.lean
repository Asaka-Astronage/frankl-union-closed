module

public import Clock0905.SupportLines
public import Clock0905.CapProof

@[expose] public section

namespace Frankl.Clock0905
open Finset History Real
noncomputable section
set_option maxRecDepth 8000
set_option maxHeartbeats 800000

def PhysicalTable (t : IntTable) : Prop :=
  ∀ {Ω α : Type} [Fintype Ω] [Fintype α] [DecidableEq α]
    (p : Law Ω) (A : Ω → Finset α) (T : Finset α) (i : α), i ∉ T →
    Advances p A 1 T i ((readLaw p A T i).mean (fun v => (scaled t v:ℝ)))

def signFeature (f : Fin 233 → ℝ) (i : Fin 233) (_ : Fin 1) := f i
theorem signDot (f : Fin 233 → ℝ) (i j) : Coupling.dot (signFeature f) i j = f i*f j := by
  simp [Coupling.dot,signFeature]

theorem sign_allowed (f : Fin 233 → ℝ) (bounds : ∀ i, 0 ≤ f i ∧ f i ≤ gridX i ∧ f i ≤ 1-gridX i) :
    Coupling.Allowed gridX (signFeature f) ∧ ∀ i, Coupling.dot (signFeature f) i i ≤ gridX i*(1-gridX i) := by
  constructor
  · intro i j a b
    obtain ⟨ip,ix,ic⟩ := bounds i
    obtain ⟨jp,jx,jc⟩ := bounds j
    cases a <;> cases b <;> simp only [bits,signDot,bitMass,signBit,neg_one_mul,one_mul,mul_one,neg_neg] <;>
      nlinarith only [mul_nonneg ip jp,mul_nonneg (grid_range i).1 (grid_range j).1,
        mul_nonneg (sub_nonneg.mpr (grid_range i).2) (sub_nonneg.mpr (grid_range j).2),
        mul_le_mul ix jc jp (grid_range i).1,mul_le_mul ic jx jp (sub_nonneg.mpr (grid_range i).2)]
  · intro i; rw [signDot]
    exact mul_le_mul (bounds i).2.1 (bounds i).2.2 (bounds i).1 (grid_range i).1

def crossPass (old cap : IntTable) (z : ℤ) (b : Bool) :=
  Packed.nonneg (Packed.sub (cap.block b).code
    (Packed.add (old.block b).code (Packed.fixed (z+1))))

theorem crossPass_sound (old cap : IntTable) (z : ℤ) (a : crossPass old cap z false)
    (b : crossPass old cap z true) (i : Fin 233) : z ≤ cap.get i.val-old.get i.val-1 := by
  let block := decide (141 ≤ i.val)
  have ok : crossPass old cap z block = true := by cases block <;> assumption
  have h := Packed.le_of_pass (((old.block block).rep (old.block_ok block)).add (Packed.rep_fixed (z+1)))
    ((cap.block block).rep (cap.block_ok block)) ok ⟨i.val % 141,Nat.mod_lt _ (by decide)⟩
  dsimp only [block] at h; simp only [IntTable.block_get] at h; omega

def liftTests (cap : Fin 233 → CapRecord) (old new : IntTable) (i : Fin 233) : Bool :=
  let n := new.get i.val
  let o := old.get i.val
  decide (o ≤ n) && (if o < n then
    decide (53000000 ≤ grid0905[i] ∧ 2*n ≤ (cap i).table.get i.val) &&
    crossPass old (cap i).table n false && crossPass old (cap i).table n true else true)

structure LiftWitness (old new : IntTable) where
  cap : Fin 233 → CapRecord
  aligned : ∀ i, (cap i).index = i
  tested : ∀ i, liftTests cap old new i = true

theorem LiftWitness.physical {old new : IntTable} (W : LiftWitness old new)
    {m d : ℕ} (u : Fin 233 → Fin m → ℝ) (c : Fin 233 → ℝ) (v : Fin 233 → Fin d → ℝ)
    (center : Fin d → ℝ) (allow : Coupling.Allowed gridX u)
    (norm : ∀ i, Coupling.dot u i i ≤ gridX i*(1-gridX i))
    (kern : ∀ i j, kernelFloor c v i j ≤ binEntropy (gridX i*gridX j+Coupling.dot u i j))
    (floor : ∀ i, (old.get i.val:ℝ)/10^10 ≤ tangent c v center i) : PhysicalTable new := by
  intro Ω α _ _ _ p A T i fresh
  have tests (j : Fin 233) := W.tested j
  simp only [liftTests,Bool.and_eq_true,decide_eq_true_eq] at tests
  have changed (j : Fin 233) (ch : old.get j.val < new.get j.val) :
      ((53000000 ≤ grid0905[j] ∧ 2*new.get j.val ≤ (W.cap j).table.get j.val) ∧
        crossPass old (W.cap j).table (new.get j.val) false = true) ∧
        crossPass old (W.cap j).table (new.get j.val) true = true := by
    have h := (tests j).2
    simpa only [ch,ite_true,Bool.and_eq_true,decide_eq_true_eq] using h
  have lower (j k : Fin 233) := (W.cap j).lower k
  simp only [W.aligned] at lower
  suffices gain : Advances p A 1 T i (((state p A T).mix (readCoin p A T i)).mean
      (fun j => (new.get j.val:ℝ)/((10^10:ℤ):ℝ))) by
    simpa only [readLaw,scaled,Rat.cast_div,Rat.cast_intCast,Rat.cast_pow,Rat.cast_ofNat,Int.cast_pow,Int.cast_ofNat] using gain
  apply lifted_history_step p A fresh (readCoin p A T i) gridX u grid_range
    (fun h => roundLaw_unbiased ..) allow norm c v center kern (10^10) (by decide)
    (fun j => old.get j.val) (fun j => new.get j.val) (fun j k => (W.cap j).table.get k.val)
  · norm_num at floor ⊢; exact floor
  · exact fun j => (tests j).1
  · intro j h
    have z := (changed j h).1.1.1
    have zz : (53000000:ℝ) ≤ (grid0905[j]:ℝ) := by exact_mod_cast z
    unfold gridX; linarith only [zz]
  · intro j _ k; norm_num at lower ⊢; exact lower j k
  · intro j h
    exact (changed j h).1.1.2
  · intro j h k
    exact crossPass_sound _ _ _ (changed j h).1.2 (changed j h).2 k

end
end Frankl.Clock0905
