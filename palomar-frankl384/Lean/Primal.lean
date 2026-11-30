module

public import CertificateRows

@[expose] public section

namespace Frankl.Certificate
open Finset
abbrev B := Fin 4
abbrev N := Fin 141
abbrev S := Fin 3
abbrev K := Fin 23

inductive Slot where
  | global (b : B)
  | directed (b : B)
  | localW (b : B) (n : N)
  | bin (s : S) (k : K)
  | node (s : S) (n : N)
  | reward (s : S) (k : K)
  | gain (b : B)
  | low (k : Fin 3)
  deriving DecidableEq

def Slot.code : Slot → ℕ
  | .global b => globalKey b
  | .directed b => directedKey b
  | .localW b n => localKey b n
  | .bin s k => binKey s k
  | .node s n => nodeKey s n
  | .reward s k => rewardKey s k
  | .gain b => gainKey b
  | .low k => lowKey k

theorem Slot.injective : Function.Injective Slot.code := by
  intro a b eq
  cases a <;> cases b <;> simp only [Slot.code,globalKey,directedKey,localKey,binKey,nodeKey,
    rewardKey,gainKey,lowKey] at eq <;> first | omega | congr 1 <;> apply Fin.ext <;> omega

structure Hit where
  slot : Slot
  i : ℕ
  j : ℕ
  q : ℚ

def Hit.port (h : Hit) : Port := ⟨h.slot.code,h.i,h.j,h.q⟩
def hitW (b : B) (i j : N) : List Hit :=
  [⟨.global b,i,j,1⟩,⟨.directed b,i,j,1/2⟩,⟨.directed b,j,i,1/2⟩,
   ⟨.localW b i,j,i,1/2⟩,⟨.localW b j,i,j,1/2⟩]
def hits : Var → List Hit
  | .w b i j => hitW b (min i j) (max i j)
  | .gamma s k i => [⟨.bin s k,i,0,1⟩,⟨.node s i,i,0,1⟩]
  | .reward s k => [⟨.reward s k,0,0,1⟩]
  | .g b => [⟨.gain b,0,0,1⟩]
  | .low k => [⟨.low k,0,0,1⟩]

theorem ports_hits (v : Var) : ports v=(hits v).map Hit.port := by cases v <;> rfl

def hitSum (s : Slot) (f : ℕ → ℕ → ℚ) (v : Var) : ℚ :=
  ((hits v).map fun h => if h.slot=s then h.q*f h.i h.j else 0).sum

theorem single_column (s : Slot) (a : Atom) (q : ℚ) (eval : Atom → ℕ → ℕ → ℚ) (v : Var) :
    column eval ports [t s.code q a] v=q*hitSum s (eval a) v := by
  unfold column hitSum
  rw [ports_hits,List.map_map]
  generalize hits v=hs
  induction hs with
  | nil => simp
  | cons h hs ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [ih]
    simp only [Function.comp_apply,Hit.port,blockValue,termValue,
      List.map_singleton,List.sum_singleton]
    by_cases eq : h.slot=s
    · simp [eq,t]; ring
    · have ne : s.code≠h.slot.code := fun e => eq (Slot.injective e.symm)
      simp [eq,ne,t]

noncomputable def tap (z : Var → ℝ) (s : Slot) (f : ℕ → ℕ → ℚ) := linear z (hitSum s f)

abbrev Shape := (B × N × N) ⊕ (S × K × N) ⊕ (S × K) ⊕ B ⊕ Fin 3
def vars : Shape ≃ Var where
  toFun
    | .inl (b,i,j) => .w b i j
    | .inr (.inl (s,k,n)) => .gamma s k n
    | .inr (.inr (.inl (s,k))) => .reward s k
    | .inr (.inr (.inr (.inl b))) => .g b
    | .inr (.inr (.inr (.inr k))) => .low k
  invFun
    | .w b i j => .inl (b,i,j)
    | .gamma s k n => .inr (.inl (s,k,n))
    | .reward s k => .inr (.inr (.inl (s,k)))
    | .g b => .inr (.inr (.inr (.inl b)))
    | .low k => .inr (.inr (.inr (.inr k)))
  left_inv := by rintro (⟨_,_,_⟩ | ⟨_,_,_⟩ | ⟨_,_⟩ | _ | _) <;> rfl
  right_inv := by intro v; cases v <;> rfl

theorem sum_cases (f : Var → ℝ) :
    ∑ v, f v = (∑ b, ∑ i, ∑ j, f (.w b i j)) + (∑ s, ∑ k, ∑ i, f (.gamma s k i)) +
    (∑ s, ∑ k, f (.reward s k)) + (∑ b, f (.g b)) + ∑ k, f (.low k) := by
  rw [← vars.sum_comp f]
  simp only [Fintype.sum_sum_type,Fintype.sum_prod_type,add_assoc]; rfl

theorem linear_add (z : Var → ℝ) (f g : Var → ℚ) :
    linear z (fun v => f v+g v)=linear z f+linear z g := by
  simp only [linear,Rat.cast_add,add_mul,sum_add_distrib]
theorem linear_scale (z : Var → ℝ) (q : ℚ) (f : Var → ℚ) :
    linear z (fun v => q*f v)=(q:ℝ)*linear z f := by
  simp only [linear,Rat.cast_mul,mul_assoc,mul_sum]

theorem eval_cons (eval : Atom → ℕ → ℕ → ℚ) (z : Var → ℝ) (s : Slot) (a : Atom) (q : ℚ) (ts : List (Term Atom)) :
    linear z (column eval ports (t s.code q a :: ts)) =
      (q:ℝ)*tap z s (eval a)+linear z (column eval ports ts) := by
  change linear z (column eval ports ([t s.code q a]++ts))=_
  rw [funext (column_append eval ports [t s.code q a] ts)]
  rw [linear_add,funext (single_column s a q eval),linear_scale]; rfl

theorem eval_nil (eval : Atom → ℕ → ℕ → ℚ) (z : Var → ℝ) : linear z (column eval ports [])=0 := by
  simp [linear,column,blockValue]

end Frankl.Certificate
