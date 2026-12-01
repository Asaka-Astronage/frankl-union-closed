module

public import Mathlib.Tactic

@[expose] public section

/-! Sparse rational linear certificates. A port attaches a column to a block of row
coefficients. The numerical pass gathers terms by block. The semantic pass evaluates each
signed equality or nonnegatively weighted inequality on its own. -/
namespace Frankl.Certificate
open Finset

structure Port where
  key : ℕ
  i : ℕ := 0
  j : ℕ := 0
  factor : ℚ := 1
  deriving DecidableEq, Inhabited

structure Term (A : Type) where
  key : ℕ
  coeff : ℚ
  atom : A
  deriving DecidableEq, Inhabited

structure Row (A : Type) where
  equality : Bool
  weight : ℤ
  rhs : ℚ
  terms : List (Term A)
  deriving Inhabited

variable {A V : Type}

def pick (k : ℕ) (ts : List (Term A)) : List (ℚ × A) :=
  (ts.filter (fun t => t.key == k)).map (fun t => (t.coeff,t.atom))

def partialValue (eval : A → ℕ → ℕ → ℚ) (p : Port) (ts : List (ℚ × A)) : ℚ :=
  (ts.map fun t => t.1 * eval t.2 p.i p.j).sum

def termValue (eval : A → ℕ → ℕ → ℚ) (p : Port) (t : Term A) : ℚ :=
  if t.key = p.key then t.coeff * eval t.atom p.i p.j else 0

def blockValue (eval : A → ℕ → ℕ → ℚ) (p : Port) (ts : List (Term A)) : ℚ :=
  (ts.map (termValue eval p)).sum

theorem partial_pick (eval : A → ℕ → ℕ → ℚ) (p : Port) (ts : List (Term A)) :
    partialValue eval p (pick p.key ts) = blockValue eval p ts := by
  induction ts with
  | nil => rfl
  | cons t rest ih =>
    by_cases h : t.key = p.key <;> simp_all [pick,partialValue,blockValue,termValue]

def column (eval : A → ℕ → ℕ → ℚ) (ports : V → List Port) (ts : List (Term A)) (v : V) : ℚ :=
  ((ports v).map fun p => p.factor * blockValue eval p ts).sum

def gathered (eval : A → ℕ → ℕ → ℚ) (ports : V → List Port) (bucket : ℕ → List (ℚ × A))
    (v : V) : ℚ :=
  ((ports v).map fun p => p.factor * partialValue eval p (bucket p.key)).sum

theorem gathered_eq (eval : A → ℕ → ℕ → ℚ) (ports : V → List Port)
    (ts : List (Term A)) (bucket : ℕ → List (ℚ × A)) (v : V)
    (ok : ∀ p ∈ ports v, bucket p.key = pick p.key ts) :
    gathered eval ports bucket v = column eval ports ts v := by
  unfold gathered column
  congr 1
  apply List.map_congr_left
  intro p hp
  rw [ok p hp,partial_pick]

def scaled (r : Row A) := r.terms.map (fun t => { t with coeff := r.weight*t.coeff })
def packed (rs : List (Row A)) := rs.flatMap scaled
def rightSide (rs : List (Row A)) : ℚ := (rs.map (fun r => (r.weight : ℚ)*r.rhs)).sum

private theorem map_add_sum {ι : Type*} (xs : List ι) (f g : ι → ℚ) :
    (xs.map (fun x => f x+g x)).sum = (xs.map f).sum+(xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; ring

private theorem map_mul_sum {ι : Type*} (xs : List ι) (k : ℚ) (f : ι → ℚ) :
    (xs.map (fun x => k*f x)).sum = k*(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; ring

private theorem block_scaled (eval : A → ℕ → ℕ → ℚ) (p : Port) (r : Row A) :
    blockValue eval p (scaled r) = r.weight*blockValue eval p r.terms := by
  unfold scaled blockValue
  rw [List.map_map,← map_mul_sum]
  congr 1
  apply List.map_congr_left
  intro t _
  by_cases h : t.key = p.key <;> simp [termValue,h,mul_assoc]

theorem column_scaled (eval : A → ℕ → ℕ → ℚ) (ports : V → List Port) (r : Row A) (v : V) :
    column eval ports (scaled r) v = r.weight*column eval ports r.terms v := by
  unfold column
  rw [← map_mul_sum]
  congr 1
  apply List.map_congr_left
  intro p _
  rw [block_scaled]; ring

theorem column_append (eval : A → ℕ → ℕ → ℚ) (ports : V → List Port)
    (l r : List (Term A)) (v : V) :
    column eval ports (l++r) v = column eval ports l v + column eval ports r v := by
  unfold column blockValue
  simp only [List.map_append,List.sum_append,mul_add]
  exact map_add_sum _ _ _

variable [Fintype V]

noncomputable def linear (z : V → ℝ) (cs : V → ℚ) : ℝ := ∑ v, (cs v : ℝ)*z v

def Satisfies (eval : A → ℕ → ℕ → ℚ) (ports : V → List Port) (z : V → ℝ) (r : Row A) : Prop :=
  if r.equality then linear z (column eval ports r.terms) = r.rhs
  else linear z (column eval ports r.terms) ≤ r.rhs

/-- A concrete column check can use any bucket table whose selected entries match the rows. -/
theorem farkas (eval : A → ℕ → ℕ → ℚ) (ports : V → List Port) (z : V → ℝ)
    (rs : List (Row A)) (sign : ∀ r ∈ rs, r.equality = false → 0 ≤ r.weight)
    (sat : ∀ r ∈ rs, Satisfies eval ports z r) :
    linear z (column eval ports (packed rs)) ≤ (rightSide rs : ℝ) := by
  induction rs with
  | nil =>
    simp [packed,column,blockValue,rightSide,linear]
  | cons r rs ih =>
    have tail := ih (fun a h => sign a (List.mem_cons_of_mem _ h))
      (fun a h => sat a (List.mem_cons_of_mem _ h))
    have hr := sat r (List.mem_cons_self ..)
    have part : (r.weight:ℝ)*linear z (column eval ports r.terms) ≤ (r.weight:ℝ)*r.rhs := by
      cases h : r.equality with
      | false =>
        exact mul_le_mul_of_nonneg_left (by simpa [Satisfies,h] using hr)
          (by exact_mod_cast sign r (List.mem_cons_self ..) h)
      | true => simp [Satisfies,h] at hr; rw [hr]
    have eqL : linear z (column eval ports (packed (r :: rs))) =
        (r.weight:ℝ)*linear z (column eval ports r.terms)+linear z (column eval ports (packed rs)) := by
      simp only [linear,packed,List.flatMap_cons,column_append,column_scaled,Rat.cast_add,
        Rat.cast_mul,Rat.cast_intCast,add_mul,Finset.sum_add_distrib,mul_assoc,Finset.mul_sum]
    rw [eqL]
    simpa [rightSide] using add_le_add part tail

/-- A single conservative column floor is enough if the normalized total mass is bounded. -/
theorem impossible (eval : A → ℕ → ℕ → ℚ) (ports : V → List Port) (rs : List (Row A))
    (sign : ∀ r ∈ rs, r.equality = false → 0 ≤ r.weight)
    (floor : ∀ v, (-4096 : ℚ) ≤ column eval ports (packed rs) v)
    (rhs : rightSide rs < -98304) (z : V → ℝ) (pos : ∀ v, 0 ≤ z v)
    (mass : ∑ v, z v ≤ 24) (sat : ∀ r ∈ rs, Satisfies eval ports z r) : False := by
  have h := farkas eval ports z rs sign sat
  have hcols := Finset.sum_le_sum (s:=Finset.univ) (fun v _ =>
    mul_le_mul_of_nonneg_right ((Rat.cast_le (K:=ℝ)).mpr (floor v)) (pos v))
  change ∑ v, ((-4096 : ℚ) : ℝ)*z v ≤ linear z (column eval ports (packed rs)) at hcols
  rw [← Finset.mul_sum] at hcols
  norm_num only [Rat.cast_neg,Rat.cast_ofNat] at hcols
  have hr : (rightSide rs : ℝ) < -98304 := by exact_mod_cast rhs
  linarith only [h,hcols,hr,mass]

end Frankl.Certificate
#print axioms Frankl.Certificate.farkas
