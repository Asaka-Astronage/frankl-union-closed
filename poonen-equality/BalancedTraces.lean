import TraceGate

namespace TightEquality
open Finset FranklCyclic

variable {X : Type} [Fintype X] [DecidableEq X]

def Tight (F : Finset (Finset X)) : Prop := ∀ x, 2*freq F x ≤ F.card

def slice (F : Finset (Finset X)) (x : X) (v : Bool) : Finset (Finset X) :=
  F.filter fun r => decide (x ∈ r) = v

omit [Fintype X] in
theorem slice_sum (F : Finset (Finset X)) (x : X) :
    (slice F x false).card + (slice F x true).card = F.card := by
  simpa [slice, add_comm] using card_filter_add_card_filter_not (s:=F) (fun r => x ∈ r)

omit [Fintype X] in
theorem slice_true_card (F : Finset (Finset X)) (x : X) : (slice F x true).card = freq F x := by
  simp [slice,freq]

omit [Fintype X] in
theorem absent_slice (F : Finset (Finset X)) (x : X) : absent F x = slice F x false := by
  simp [absent,slice]

omit [Fintype X] in
theorem slice_comm (F : Finset (Finset X)) (x y : X) (i j : Bool) :
    slice (slice F x i) y j = slice (slice F y j) x i := by
  ext r
  simp [slice,and_left_comm,and_comm]

theorem slice_freq_sum (F : Finset (Finset X)) (x y : X) :
    freq (slice F x false) y + freq (slice F x true) y = freq F y := by
  rw [←slice_true_card,←slice_true_card,←slice_true_card,
    slice_comm F x y false true,slice_comm F x y true true]
  exact slice_sum _ _

omit [Fintype X] in
theorem slice_closed {F : Finset (Finset X)} (hc : Closed F) (x : X) (v : Bool) :
    Closed (slice F x v) := by
  intro R hr T ht
  cases v <;> simp [slice] at hr ht ⊢ <;> grind [Closed]

theorem empty_of_tight (h : ¬Counterexample) {F : Finset (Finset X)}
    (ne : F.Nonempty) (hc : Closed F) (ht : Tight F) : ∅ ∈ F := by
  classical
  by_contra h0
  obtain ⟨r,hr⟩ := ne
  have hrn : r.Nonempty := ne_empty_iff_nonempty.mp fun eq => h0 (eq ▸ hr)
  apply h
  refine ⟨X,inferInstance,inferInstance,insert ∅ F,?_,⟨r,mem_insert_of_mem hr,hrn⟩,?_⟩
  · intro U hu V hv
    simp only [mem_insert] at *
    rcases hu with rfl | hu
    · simpa using hv
    · rcases hv with rfl | hv
      · exact Or.inr (by simpa using hu)
      · exact Or.inr (hc _ hu _ hv)
  · intro y
    have same : freq (insert ∅ F) y = freq F y := by simp [freq,filter_insert]
    rw [same,card_insert_of_notMem h0]
    exact Nat.lt_succ_of_le (ht y)

omit [Fintype X] in
private theorem trace_iff (V A B : Finset X) :
    A ∩ V = B ∩ V ↔ ∀ x ∈ V, (x ∈ A ↔ x ∈ B) := by
  constructor
  · intro h x hx
    have e := Finset.ext_iff.mp h x
    simpa [hx] using e
  · intro h
    ext x
    by_cases hx : x ∈ V <;> simp [hx, h]

private theorem one_cell (F : Finset (Finset X)) (x : X) (R : Finset X) :
    cell F {x} (R ∩ {x}) = slice F x (decide (x ∈ R)) := by
  ext S
  simp [cell,slice,trace_iff]

private theorem two_cell (F : Finset (Finset X)) (x y : X) (R : Finset X) :
    cell F {x,y} (R ∩ {x,y}) = slice (slice F x (decide (x∈R))) y (decide (y∈R)) := by
  ext S
  simp [cell,slice,trace_iff,and_assoc]

/-- Under the ordinary conjecture, a tight family cannot have an active point
below half. The proof uses only the two fibres at that point. -/
theorem every_half (h : ¬ Counterexample) {F : Finset (Finset X)}
    (hc : Closed F) (ht : Tight F) (x : X) (hx : 0 < freq F x) :
    2*freq F x = F.card := by
  classical
  apply le_antisymm (ht x)
  by_contra! hsmall
  have ne : F.Nonempty := (card_pos.mp hx).mono (filter_subset ..)
  let a := freq F x
  let b := (absent F x).card
  have s : b + a = F.card := by
    simpa [b,a,absent_slice,slice_true_card] using slice_sum F x
  have ab : a < b := by change 2*a < F.card at hsmall; omega
  have sizes (R : Finset X) : (cell F {x} (R ∩ {x})).card = if x∈R then a else b := by
    rw [one_cell]; by_cases hxR : x∈R <;> simp [hxR,a,b,absent_slice,slice_true_card]
  have large : largeRows F {x} b = absent F x := by
    ext R
    by_cases hxR : x∈R <;> simp [largeRows,absent,sizes,hxR,ab.ne]
  apply h
  apply trace_gate F {x} hc (empty_of_tight h ne hc ht) ht a b hx ab
  · intro R _; rw [sizes]; split <;> simp
  · have z := sizes ({x} : Finset X)
    simpa [ab.ne] using (show (cell F {x} (({x}:Finset X) ∩ {x})).card ≠ b by
      rw [z]; simp [ab.ne])
  · rw [large,sum_singleton]
    change b^2 < F.card*b
    rw [←s]
    nlinarith [Nat.mul_pos hx (lt_trans hx ab)]

/-- An exact-half pair with negative covariance also forces a genuine strict
counterexample, through the two large unequal-bit fibres. -/
theorem joint_quarter (h : ¬ Counterexample) {F : Finset (Finset X)}
    (hc : Closed F) (ht : Tight F) (x y : X) (hxy : x ≠ y)
    (hx : 2*freq F x = F.card) (hy : 2*freq F y = F.card) :
    F.card ≤ 4*freq (slice F x true) y := by
  classical
  by_contra! bad
  let c := fun i j => (slice (slice F x i) y j).card
  let a := c true true
  let b := c true false
  have t0 : c false false + c false true = (slice F x false).card := slice_sum _ _
  have t1 : b + a = freq F x := (slice_sum _ _).trans (slice_true_card F x)
  have t2 : c false true + a = freq F y := by
    simpa only [c,a,← slice_comm F y x true false,← slice_comm F y x true true] using
      (slice_sum (slice F y true) x).trans (slice_true_card F y)
  have t3 : (slice F x false).card + freq F x = F.card := by
    simpa only [slice_true_card] using slice_sum F x
  have sa : a = freq (slice F x true) y := slice_true_card _ _
  have aa : c false false = a := by omega
  have bb : c false true = b := by omega
  have ab : a < b := by omega
  have ne : F.Nonempty := card_pos.mp (by omega)
  have hxpos : 0 < freq F x := by omega
  have hypos : 0 < freq F y := by omega
  obtain ⟨R,hr⟩ := card_pos.mp hxpos
  obtain ⟨T,ht'⟩ := card_pos.mp hypos
  have hh : R ∪ T ∈ slice (slice F x true) y true := by
    obtain ⟨hR,hxR⟩ := mem_filter.mp hr
    obtain ⟨hT,hyT⟩ := mem_filter.mp ht'
    simp [slice,hc _ hR _ hT,hxR,hyT]
  have ha : 0 < a := card_pos.mpr ⟨_,hh⟩
  have sizes (U : Finset X) : (cell F {x,y} (U ∩ {x,y})).card =
      if decide (x ∈ U) = decide (y ∈ U) then a else b := by
    rw [two_cell]
    change c _ _ = _
    cases decide (x ∈ U) <;> cases decide (y ∈ U) <;> simp [aa,bb,a,b]
  let P := slice (slice F x true) y false
  let Q := slice (slice F x false) y true
  have large : largeRows F {x,y} b = P ∪ Q := by
    ext U
    by_cases hxu : x∈U <;> by_cases hyu : y∈U <;>
      simp [largeRows,sizes,P,Q,slice,hxu,hyu,ab.ne]
  have dis : Disjoint P Q := by
    rw [disjoint_left]
    intro U hp hq
    simp [P,Q,slice] at hp hq
    tauto
  have lbs : (largeRows F {x,y} b).card = b+b := by
    rw [large,card_union_of_disjoint dis]
    exact congrArg (b+·) bb
  have ax : (absent F x).card = a+b := by rw [absent_slice]; omega
  have ay : (absent F y).card = a+b := by
    rw [absent_slice]
    have hsum := slice_sum F y
    rw [slice_true_card] at hsum
    omega
  apply h
  apply trace_gate F {x,y} hc (empty_of_tight h ne hc ht) ht a b ha ab
  · intro U _; rw [sizes]; split <;> simp
  · have z := sizes ({x,y} : Finset X)
    have eq : (cell F {x,y} {x,y}).card = a := by simpa using z
    exact eq.trans_ne ab.ne
  · simp only [sum_insert (by simpa using hxy : x ∉ ({y} : Finset X)),sum_singleton,ax,ay,lbs]
    have sf : F.card=2*(a+b) := by omega
    rw [sf]
    nlinarith [Nat.mul_lt_mul_of_pos_left ab (show 0 < 2*(a+b) by omega)]

end TightEquality
