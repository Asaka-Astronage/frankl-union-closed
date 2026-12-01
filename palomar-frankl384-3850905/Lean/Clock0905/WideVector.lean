module

public import Clock0905.GridTable
public import NodeVector

@[expose] public section

namespace Frankl.Clock0905
open Finset Compact
noncomputable section
abbrev WideVector := Bool → Compact.Vec

namespace WideVector
def get (v : WideVector) (i : Fin 233) : ℤ :=
  (v (decide (141 ≤ i.val))).fn ⟨i.val%141,Nat.mod_lt _ (by decide)⟩
def ofTable (t : IntTable) : WideVector := fun b => Compact.Vec.table (t.block b) (t.block_ok b)
theorem get_table (t : IntTable) (i) : get (ofTable t) i = t.get i.val := t.block_get i
def constant (x : ℤ) : WideVector := fun _ => Compact.Vec.const x
def plus (a b : WideVector) : WideVector := fun k => (a k).add (b k)
def times (k : ℤ) (a : WideVector) : WideVector := fun b => Compact.Vec.scale k (a b)
def minus (a b : WideVector) : WideVector := fun k => (a k).sub (b k)
def sigma {m : ℕ} (f : Fin m → WideVector) : WideVector := fun b => Compact.Vec.finSum (fun i => f i b)
theorem get_constant (z : ℤ) (i) : get (constant z) i = z := rfl
theorem get_plus (a b : WideVector) (i) : get (plus a b) i = get a i+get b i := rfl
theorem get_times (z : ℤ) (a : WideVector) (i) : get (times z a) i = z*get a i := rfl
theorem get_minus (a b : WideVector) (i) : get (minus a b) i = get a i-get b i := rfl
theorem get_sigma {m : ℕ} (f : Fin m → WideVector) (i) : get (sigma f) i = ∑ k, get (f k) i := Compact.Vec.fn_finSum .. 
def below (a b : WideVector) := (Packed.nonneg (Packed.sub (b false).code (a false).code)) &&
  (Packed.nonneg (Packed.sub (b true).code (a true).code))
theorem below_sound {a b : WideVector} (ok : below a b = true) (i : Fin 233) : get a i ≤ get b i := by
  obtain ⟨l,r⟩ := Bool.and_eq_true_iff.mp ok
  unfold get; cases decide (141 ≤ i.val) with
  | false => exact Compact.Vec.le_pass _ _ l _
  | true => exact Compact.Vec.le_pass _ _ r _

end WideVector
end
end Frankl.Clock0905
