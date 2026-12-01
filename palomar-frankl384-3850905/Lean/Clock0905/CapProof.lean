module

public import Clock0905.GridTable
public import Clock0905.LiftTable

@[expose] public section

namespace Frankl.Clock0905
open Finset History Real
noncomputable section
set_option maxRecDepth 8000

/-- Test H(num/den) ≥ target/scale by the verified binary log implementation,
without requiring a reduced fraction. -/
def entropyTest (num den : ℕ) (target : ℤ) (scale : ℕ) : Bool :=
  decide (0 < den ∧ num ≤ den ∧ 0 < scale ∧
    target * (FastLog.scale:ℤ) ≤ (scale:ℤ) * (FastLog.entropyNat num den).1)

theorem entropyTest_sound {num den scale : ℕ} {target : ℤ} (ok : entropyTest num den target scale) :
    (target:ℝ) ≤ scale * binEntropy ((num:ℝ)/den) := by
  obtain ⟨hd,le,_,h⟩ := of_decide_eq_true ok
  have hr := (Int.cast_le (R:=ℝ)).mpr h
  push_cast at hr
  have e := mul_le_mul_of_nonneg_left (FastLog.entropyNat_spec num den hd le).1
    (Nat.cast_nonneg (α:=ℝ) scale)
  have pos : (0:ℝ) < (FastLog.scale:ℝ) := by norm_num [FastLog.scale]
  apply (mul_le_mul_iff_of_pos_right pos).mp
  linarith only [hr,e]

def capOK (idx : Fin 233) (t : IntTable) : Bool :=
  (List.range 233).all fun k => entropyTest (grid0905[idx]*grid0905.toArray[k]!) (10^16)
    (t.get k) (2*10^10)

structure CapRecord where
  index : Fin 233
  table : IntTable
  lower : ∀ j : Fin 233, (table.get j.val:ℝ) ≤ 2*(10^10:ℝ)*binEntropy (gridX index*gridX j)

def CapRecord.checked (i : Fin 233) (t : IntTable) (ok : capOK i t) : CapRecord :=
  ⟨i,t,fun j => by
    have h := entropyTest_sound (List.all_eq_true.mp ok j.val (List.mem_range.mpr j.isLt))
    have eq : grid0905.toArray[j.val]! = grid0905[j] := by rw [getElem!_pos]; rfl
    rw [eq] at h
    push_cast at h
    rw [show gridX i * gridX j = (grid0905[i]:ℝ)*grid0905[j]/10000000000000000 by unfold gridX; ring]
    norm_num at ⊢; exact h⟩

def zeroTab : IntTable := ⟨⟨0,0,0⟩,⟨0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem zeroTab_get (k : ℕ) : zeroTab.get k = 0 := by
  simp [IntTable.get,zeroTab,Packed.digit]

def emptyCap (i : Fin 233) : CapRecord :=
  ⟨i,zeroTab,fun j => by
    rw [zeroTab_get,Int.cast_zero]
    apply mul_nonneg (by norm_num)
    exact binEntropy_nonneg (mul_nonneg (grid_range i).1 (grid_range j).1)
      ((mul_le_mul_of_nonneg_left (grid_range j).2 (grid_range i).1).trans (by simpa using (grid_range i).2))⟩

end
end Frankl.Clock0905
