import Sharp
open Research
namespace Control
structure Reduction (P Q : Prop) where
  back : Q → P
theorem chain {P Q R : Prop} (a : Reduction P Q) (b : Reduction Q R) : Reduction P R :=
  ⟨a.back ∘ b.back⟩
theorem forwardFailure {P Q : Prop} (a : Reduction P Q) (h : ¬ P) : ¬ Q :=
  fun q => h (a.back q)
theorem reversible {P Q : Prop} (e : P ↔ Q) : Reduction P Q ∧ Reduction Q P :=
  ⟨⟨e.mpr⟩,⟨e.mp⟩⟩
example : Nonempty (Reduction True False) ∧ ¬ False ∧ True :=
  ⟨⟨⟨False.elim⟩⟩,id,trivial⟩
structure Barrier {α : Type} (model target : α → Prop) where
  point : α
  fits : model point
  fails : ¬ target point
variable {α : Type} {M T : α → Prop}
theorem blocked (b : Barrier M T) : ¬ (∀ a, M a → T a) :=
  fun h => b.fails (h _ b.fits)
theorem mustExclude (b : Barrier M T) (extra : α → Prop)
    (win : ∀ a, M a ∧ extra a → T a) : ¬ extra b.point :=
  fun h => b.fails (win _ ⟨b.fits,h⟩)
open WP2
def weak (x : Stats) := eligible x ∧ x.k = 4 ∧ Nonempty (Decomposition x) ∧ 3*x.s ≥ 2*x.N
def stronger (x : Stats) := 3*x.b + padding x.N + 3 ≤ 2*x.N
theorem wall (n : Nat) (hn : n ≥ 9) :
    Nonempty (Barrier (fun x => x.N = n ∧ weak x) stronger) := by
  obtain ⟨x,h,e,k,d,v,eq⟩ := relaxationSharp n hn
  exact ⟨⟨x,⟨h,e,k,d,v⟩,by unfold stronger; omega⟩⟩
#print axioms wall
end Control
