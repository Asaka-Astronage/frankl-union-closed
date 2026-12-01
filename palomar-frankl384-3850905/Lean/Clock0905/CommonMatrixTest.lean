module

public import Clock0905.CommonMatrix

@[expose] public section

namespace Frankl.Clock0905
open Data
def commonSlice (b : Fin 123) (i : Fin 233) (t : IntTable) (a : ℕ) : Bool :=
  (List.range (min 32 (233-a))).all fun d =>
    let j : Fin 233 := ⟨(a+d)%233,Nat.mod_lt _ (by decide)⟩
    decide ((t.get j.val:ℚ) ≤ commonQ b i j)

theorem common_slices {b i t} (ok : ∀ k : Fin 8, commonSlice b i t (32*k.val) = true) (j : Fin 233) :
    (t.get j.val:ℚ) ≤ commonQ b i j := by
  let k : Fin 8 := ⟨j.val/32,by omega⟩
  have h := List.all_eq_true.mp (ok k) (j.val%32) (List.mem_range.mpr (show j.val%32 < min 32 (233-32*k.val) by dsimp [k]; omega))
  have eq : 32*k.val+j.val%32 = j.val := by dsimp [k]; omega
  simp only [eq,Nat.mod_eq_of_lt j.isLt,decide_eq_true_eq] at h
  exact h
end Frankl.Clock0905
