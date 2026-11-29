import FourTraceGate
import TraceFibres

namespace TightEquality
open Finset FranklCyclic FourTraceMoments

variable {I X : Type} [Fintype I] [DecidableEq I] [Fintype X] [DecidableEq X]

private theorem perm_average (i : I) (f : I → ℝ) :
    meanPerm (fun e : Equiv.Perm I => f (e i)) = (∑ j, f j) / Fintype.card I := by
  classical
  have same (j : I) : (∑ e : Equiv.Perm I, f (e j)) = ∑ e : Equiv.Perm I, f (e i) := by
    convert Equiv.sum_comp (Equiv.mulRight (Equiv.swap i j))
      (fun e : Equiv.Perm I => f (e i)) using 1
    apply sum_congr rfl
    intro e _
    change f (e j) = f (e ((Equiv.swap i j) i))
    rw [Equiv.swap_apply_left]
  have pos : (0:ℝ)<Fintype.card I := by
    let : Nonempty I := ⟨i⟩
    positivity
  rw [meanPerm]
  apply (div_eq_div_iff (by positivity) pos.ne').mpr
  calc
    _ = ∑ j : I, ∑ e : Equiv.Perm I, f (e j) := by simp [same,mul_comm]
    _ = ∑ e : Equiv.Perm I, ∑ j : I, f (e j) := sum_comm
    _ = _ := by simp [Equiv.sum_comp,mul_comm]

abbrev ManyTicket (F : Finset (Finset X)) (k b : ℕ) := Fin b ⊕ (Fin k × ↥F)

private def label {F : Finset (Finset X)} {k b : ℕ} :
    ManyTicket F k b → Ticket F k
  | .inl _ => none
  | .inr l => some l

private def taskSet {F : Finset (Finset X)} {k b : ℕ}
    (V : Finset X) (S : Finset (ManyTicket F k b)) := schedule V (S.image label)

private def absentSet (F : Finset (Finset X)) (k b : ℕ) (x : X) :
    Finset (ManyTicket F k b) := univ.filter fun i => x ∉ printed (label i)

omit [Fintype X] in
private theorem absent_iff {F : Finset (Finset X)} {k b : ℕ} (x : X)
    (S : Finset (ManyTicket F k b)) :
    S ⊆ absentSet F k b x ↔ x ∉ joined (S.image label) := by
  classical
  constructor
  · intro h hx
    obtain ⟨j,hj,hp⟩ := mem_biUnion.mp hx
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hj
    exact (mem_filter.mp (h hi)).2 hp
  · intro h i hi
    exact mem_filter.mpr ⟨mem_univ _, fun hp => h (mem_biUnion.mpr
      ⟨label i,mem_image_of_mem _ hi,hp⟩)⟩

omit [Fintype X] in
private theorem absent_count (F : Finset (Finset X)) (k b : ℕ) (x : X) :
    (absentSet F k b x).card = b+k*(F.filter fun R => x ∉ R).card := by
  classical
  have one : (∑ r : ↥F, if x ∉ r.val then (1:ℕ) else 0) =
      (F.filter fun R => x ∉ R).card := by
    rw [← F.sum_subtype (by simp) (fun R => if x ∉ R then (1:ℕ) else 0),sum_boole]
    simp
  rw [absentSet,card_filter,Fintype.sum_sum_type,Fintype.sum_prod_type]
  change (∑ _ : Fin b, if x ∉ (∅ : Finset X) then (1:ℕ) else 0) +
    (∑ _ : Fin k, ∑ r : ↥F, if x ∉ r.val then 1 else 0) = _
  rw [one]
  simp

omit [Fintype X] in
private theorem both_count (F : Finset (Finset X)) (k b : ℕ) (x y : X) :
    (absentSet F k b x ∩ absentSet F k b y).card =
      b+k*(F.filter fun R => x ∉ R ∧ y ∉ R).card := by
  classical
  have one : (∑ r : ↥F, if x ∉ r.val ∧ y ∉ r.val then (1:ℕ) else 0) =
      (F.filter fun R => x ∉ R ∧ y ∉ R).card := by
    rw [← F.sum_subtype (by simp) (fun R => if x ∉ R ∧ y ∉ R then (1:ℕ) else 0),sum_boole]
    simp
  have eq : absentSet F k b x ∩ absentSet F k b y = univ.filter
      (fun i : ManyTicket F k b => x ∉ printed (label i) ∧ y ∉ printed (label i)) := by
    ext i; simp [absentSet]
  rw [eq,card_filter,Fintype.sum_sum_type,Fintype.sum_prod_type]
  change (∑ _ : Fin b, if x ∉ (∅ : Finset X) ∧ y ∉ (∅ : Finset X) then (1:ℕ) else 0) +
    (∑ _ : Fin k, ∑ r : ↥F, if x ∉ r.val ∧ y ∉ r.val then 1 else 0) = _
  rw [one]
  simp

private theorem single_rate (F : Finset (Finset X)) (k b : ℕ) (V : Finset X) (x : X) :
    (∑ i : ManyTicket F k b, (freq (taskSet V {i}) x : ℝ)/(taskSet V {i}).card) =
      (k:ℝ)*freq F x := by
  classical
  rw [Fintype.sum_sum_type,Fintype.sum_prod_type]
  have z : freq ({∅}:Finset (Finset X)) x = 0 := by simp [freq]
  simp only [taskSet,image_singleton,label,schedule_blank,schedule_atom,z,Nat.cast_zero,
    zero_div, sum_const_zero,zero_add,cell_mean,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]

omit [Fintype X] in
private theorem single_log (F : Finset (Finset X)) (k b : ℕ) (V : Finset X) :
    (∑ i : ManyTicket F k b, Real.log (taskSet V {i}).card) =
      (k:ℝ)*∑ r : ↥F, Real.log (cell F V (r.val ∩ V)).card := by
  classical
  rw [Fintype.sum_sum_type,Fintype.sum_prod_type]
  simp [taskSet,label]

omit [Fintype X] in
private theorem log_card_cover (F : Finset (Finset X)) (k b : ℕ) (x y : X)
    (h0 : ∅ ∈ F) (S : Finset (ManyTicket F k b))
    (J : Finset X) (hj : J = joined (S.image label)) :
    Real.log (taskSet {x,y} S).card ≤ Real.log (cell F {x,y} (J ∩ {x,y})).card := by
  classical
  subst J
  by_cases he : S.image label ⊆ {none}
  · have empty : joined (S.image label) = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro a ha
      obtain ⟨i,hi,hp⟩ := mem_biUnion.mp ha
      obtain rfl := mem_singleton.mp (he hi)
      exact notMem_empty a hp
    have c : 0 < (cell F {x,y} ((∅:Finset X)∩{x,y})).card :=
      card_pos.mpr ⟨_,cell_self F _ h0⟩
    rw [taskSet,schedule,ite_eq_left he,card_singleton,Nat.cast_one,Real.log_one,empty]
    exact Real.log_nonneg (by exact_mod_cast (by omega : 1 ≤ _))
  · simp [taskSet,schedule,he]

/-- All hypotheses are numbers from the four cells of an actual finite input.
The number of blank tickets and the repetition of each source row are arbitrary. -/
theorem four_cell_witness (r t k b : ℕ) (F : Finset (Finset X)) (x y : X)
    (hk : 0<k) (hb : 0<b) (h0 : ∅ ∈ F) (hc : Closed F)
    (l₀ l₁ l₂ l₃ : ℝ)
    (h₀ : l₀ = Real.log (cell F {x,y} ∅).card)
    (h₁ : l₁ = Real.log (cell F {x,y} {y}).card)
    (h₂ : l₂ = Real.log (cell F {x,y} {x}).card)
    (h₃ : l₃ = Real.log (cell F {x,y} {x,y}).card)
    (h₁₃ : l₃ ≤ l₁) (h₂₃ : l₃ ≤ l₂)
    (gap : l₃ + iidTwo (b+k*F.card)
      (b+k*(F.filter fun R => x ∉ R).card)
      (b+k*(F.filter fun R => y ∉ R).card)
      (b+k*(F.filter fun R => x ∉ R ∧ y ∉ R).card)
      (l₁-l₃) (l₂-l₃) (l₁+l₂-l₀-l₃) <
      (k:ℝ)*(∑ R : ↥F, Real.log (cell F {x,y} (R.val ∩ {x,y})).card) / (b+k*F.card : ℕ))
    (rate : ∀ a, t*k*freq F a < r*(b+k*F.card)) : Below r t := by
  classical
  let I := ManyTicket F k b
  let i : I := .inl ⟨0,hb⟩
  let j : I := .inr (⟨0,hk⟩,⟨∅,h0⟩)
  let E := absentSet F k b x
  let D := absentSet F k b y
  have sz : Fintype.card (ManyTicket F k b) = b+k*F.card := by simp [ManyTicket]
  have ci : i ∈ E∩D := mem_inter.mpr ⟨mem_filter.mpr ⟨mem_univ _,notMem_empty _⟩,
    mem_filter.mpr ⟨mem_univ _,notMem_empty _⟩⟩
  apply four_trace_gap r t (taskSet (F:=F) (k:=k) (b:=b) {x,y}) i j
    (by simp [i,j]) E D (E∩D) ⟨i,ci⟩ inter_subset_left inter_subset_right
    l₃ (l₁-l₃) (l₂-l₃) (l₁+l₂-l₀-l₃)
    ((k:ℝ)*(∑ R : ↥F, Real.log (cell F {x,y} (R.val ∩ {x,y})).card)/(b+k*F.card : ℕ))
    (sub_nonneg.mpr h₁₃) (sub_nonneg.mpr h₂₃)
  · intro S _
    exact schedule_pos hc h0 _ _
  · intro S T _ _ A ha B hB
    simpa only [taskSet,image_union] using schedule_join h0 hc {x,y}
      (S.image label) (T.image label) ha hB
  · rw [perm_average i (fun a : I => Real.log (taskSet {x,y} {a}).card),single_log,sz]
  · intro S _
    let J := joined (S.image label)
    apply (log_card_cover F k b x y h0 S J rfl).trans
    have ex : S ⊆ E ↔ x ∉ J := absent_iff x S
    have ey : S ⊆ D ↔ y ∉ J := absent_iff y S
    simp only [subset_inter_iff,ex,ey]
    by_cases ax : x ∈ J <;> by_cases ay : y ∈ J
    · have eq : J∩{x,y} = {x,y} := by ext a; simp; grind
      rw [eq,← h₃]; simp [ax,ay]
    · have eq : J∩{x,y} = {x} := by ext a; simp; grind
      rw [eq,← h₂]; simp [ax,ay]
    · have eq : J∩{x,y} = {y} := by ext a; simp; grind
      rw [eq,← h₁]; simp [ax,ay]
    · have eq : J∩{x,y} = ∅ := by ext a; simp; grind
      rw [eq,← h₀]; simp [ax,ay]; linarith
  · simpa only [sz,E,D,absent_count,both_count] using gap
  · intro a
    rw [single_rate,sz]
    push_cast
    exact_mod_cast (by simpa [Nat.mul_assoc] using rate a)

#print axioms four_cell_witness
end TightEquality
