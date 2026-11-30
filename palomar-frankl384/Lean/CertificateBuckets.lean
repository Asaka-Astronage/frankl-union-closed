module

public import CertificateRows

@[expose] public section

namespace Frankl.Certificate
variable {A : Type} [DecidableEq A]

def insertCoeff (q : ℚ) (a : A) : List (ℚ × A) → List (ℚ × A)
  | [] => [(q,a)]
  | r :: rs => if a = r.2 then (q+r.1,a) :: rs else r :: insertCoeff q a rs

def compress : List (ℚ × A) → List (ℚ × A)
  | [] => []
  | x :: xs => insertCoeff x.1 x.2 (compress xs)

theorem insertCoeff_value (eval : A → ℕ → ℕ → ℚ) (p : Port) (q : ℚ) (a : A) (ts : List (ℚ × A)) :
    partialValue eval p (insertCoeff q a ts) = q * eval a p.i p.j + partialValue eval p ts := by
  induction ts with
  | nil => simp [insertCoeff,partialValue]
  | cons r rs ih =>
    by_cases h : a = r.2
    · simp [insertCoeff,h,partialValue,add_mul,add_assoc]
    · simp only [insertCoeff,if_neg h,partialValue,List.map_cons,List.sum_cons] at ih ⊢
      rw [ih]; ring

theorem compress_value (eval : A → ℕ → ℕ → ℚ) (p : Port) (ts : List (ℚ × A)) :
    partialValue eval p (compress ts) = partialValue eval p ts := by
  induction ts with
  | nil => rfl
  | cons x xs ih => rw [compress,insertCoeff_value,ih]; rfl

theorem compiled_eq (eval : A → ℕ → ℕ → ℚ) {V} (ports : V → List Port)
    (ts : List (Term A)) (bucket : ℕ → List (ℚ × A)) (v : V)
    (ok : ∀ p ∈ ports v, bucket p.key = compress (pick p.key ts)) :
    gathered eval ports bucket v = column eval ports ts v := by
  unfold gathered column
  congr 1; apply List.map_congr_left
  intro p hp; rw [ok p hp,compress_value,partial_pick]

end Frankl.Certificate
