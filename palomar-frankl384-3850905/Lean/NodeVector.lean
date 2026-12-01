module

public import Candidate

@[expose] public section

namespace Frankl.Compact
open GridRounding Finset
open Packed (Table Code Represents)
noncomputable section

/-- The node function and the verified radix encoding travel together. -/
structure Vec where
  code : Code
  fn : N → ℤ
  rep : Represents code fn

def Vec.table (v : Table) (h : v.valid=true) : Vec := ⟨v.code,v.get,v.rep h⟩
def Vec.const (z : ℤ) : Vec := ⟨Packed.fixed z,fun _ => z,Packed.rep_fixed z⟩
def Vec.add (a b : Vec) : Vec := ⟨Packed.add a.code b.code,_,a.rep.add b.rep⟩
def Vec.scale (k : ℤ) (a : Vec) : Vec := ⟨Packed.scale k a.code,_,a.rep.scale k⟩
def Vec.sub (a b : Vec) : Vec := ⟨Packed.sub a.code b.code,_,a.rep.sub b.rep⟩

def Vec.listSum : List Vec → Vec
  | [] => .const 0
  | a::as => a.add (Vec.listSum as)

theorem Vec.fn_sum (vs : List Vec) (i : N) : (Vec.listSum vs).fn i=(vs.map (fun v => v.fn i)).sum := by
  induction vs with
  | nil => rfl
  | cons v vs ih => simp only [List.map_cons,List.sum_cons,Vec.listSum,Vec.add]; rw [ih]

def Vec.finSum {m : ℕ} (f : Fin m → Vec) := Vec.listSum (List.ofFn f)
theorem Vec.fn_finSum {m : ℕ} (f : Fin m → Vec) (i : N) : (Vec.finSum f).fn i=∑ k,(f k).fn i := by
  simp only [Vec.finSum,Vec.fn_sum,List.map_ofFn,Function.comp_def]
  exact List.sum_ofFn

def Vec.real (v : Vec) (i : N) : ℝ := (v.fn i:ℝ)/scaleA

theorem Vec.le_pass (a b : Vec) (pass : Packed.nonneg (Packed.sub b.code a.code)=true) (i : N) :
    a.fn i≤b.fn i := Packed.le_of_pass a.rep b.rep pass i

def Vec.eqOK (a b : Vec) : Bool := decide (a.code.total=b.code.total ∧ a.code.bound+b.code.bound<Packed.half)

theorem Vec.eq_of_pass (a b : Vec) (pass : a.eqOK b=true) : a.fn=b.fn := by
  obtain ⟨tot,bound⟩ := of_decide_eq_true pass
  have cmp (v w : Vec) (eq : v.code.total=w.code.total) (small : v.code.bound+w.code.bound<Packed.half) :
      ∀ i, v.fn i≤w.fn i := by
    apply v.le_pass w
    simp only [Packed.nonneg,Packed.sub,Packed.add,Packed.scale,Packed.mask,eq,neg_one_mul,add_neg_cancel,
      zero_add,Int.natAbs_neg,Int.natAbs_one,one_mul,Bool.and_eq_true,decide_eq_true_eq]
    exact ⟨by omega, Nat.and_self _⟩
  funext i
  exact le_antisymm (cmp a b tot bound i) (cmp b a tot.symm (by omega) i)
end
end Frankl.Compact
