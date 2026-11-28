import TwoSizeGate

namespace TightEquality
open Finset FranklCyclic

variable {X : Type} [Fintype X] [DecidableEq X]

def cell (F : Finset (Finset X)) (V t : Finset X) : Finset (Finset X) :=
  F.filter fun R => R ∩ V = t

omit [Fintype X] in
theorem cell_self (F : Finset (Finset X)) (V : Finset X) {R : Finset X} (hr : R ∈ F) :
    R ∈ cell F V (R ∩ V) := mem_filter.mpr ⟨hr,rfl⟩

theorem cell_mean (F : Finset (Finset X)) (V : Finset X) (x : X) :
    (∑ r : ↥F, (freq (cell F V (r.val ∩ V)) x : ℝ) / (cell F V (r.val ∩ V)).card) =
      freq F x := by
  classical
  let f := fun t : Finset X => (freq (cell F V t) x : ℝ) / (cell F V t).card
  change (∑ r : ↥F, f (r.val ∩ V)) = _
  rw [← F.sum_subtype (by simp) (fun r : Finset X => f (r ∩ V))]
  rw [← sum_fiberwise F (fun r => r ∩ V) (fun r => f (r ∩ V))]
  have part (t : Finset X) :
      (∑ r ∈ F.filter (fun r => r ∩ V = t), f (r ∩ V)) = freq (cell F V t) x := by
    rw [sum_congr rfl (fun r hr => congrArg f (mem_filter.mp hr).2),sum_const]
    change (cell F V t).card • f t = _
    by_cases z : (cell F V t).card=0
    · have ze := card_eq_zero.mp z
      simp [ze,freq]
    · simp [f,nsmul_eq_mul,field]
  simp_rw [part]
  have eq : (∑ t : Finset X, freq (cell F V t) x) = freq F x := by
    simpa only [freq,cell,card_filter] using
      (sum_fiberwise F (fun r => r ∩ V) (fun r => if x ∈ r then 1 else 0))
  exact_mod_cast eq

abbrev Ticket (F : Finset (Finset X)) (k : ℕ) := Option (Fin k × ↥F)

def printed {F : Finset (Finset X)} {k : ℕ} : Ticket F k → Finset X
  | none => ∅
  | some l => l.2.val

def joined {F : Finset (Finset X)} {k : ℕ} (S : Finset (Ticket F k)) : Finset X :=
  S.biUnion printed

def schedule {F : Finset (Finset X)} {k : ℕ} (V : Finset X)
    (S : Finset (Ticket F k)) : Finset (Finset X) :=
  if S ⊆ {none} then {∅} else cell F V (joined S ∩ V)

omit [Fintype X] in
theorem joined_mem {F : Finset (Finset X)} (hF : Closed F) (h0 : ∅ ∈ F)
    {k : ℕ} (S : Finset (Ticket F k)) : joined S ∈ F := by
  classical
  induction S using Finset.induction_on with
  | empty => simpa [joined] using h0
  | @insert i S hi ih =>
    have hrs : printed i ∈ F := by cases i with
      | none => exact h0
      | some v => exact v.2.property
    simpa [joined,biUnion_insert] using hF _ hrs _ ih

omit [Fintype X] in
private theorem joined_null {F : Finset (Finset X)} {k : ℕ}
    {S : Finset (Ticket F k)} (h : S ⊆ {none}) : joined S = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨i,hi,hx⟩ := mem_biUnion.mp hx
  obtain rfl := mem_singleton.mp (h hi)
  exact notMem_empty x hx

omit [Fintype X] in
theorem schedule_pos {F : Finset (Finset X)} (hF : Closed F) (h0 : ∅ ∈ F)
    {k : ℕ} (V : Finset X) (S : Finset (Ticket F k)) : (schedule V S).Nonempty := by
  unfold schedule
  split
  · exact singleton_nonempty _
  · exact ⟨_,cell_self _ _ (joined_mem hF h0 S)⟩

omit [Fintype X] in
theorem schedule_join {F : Finset (Finset X)} (h0 : ∅ ∈ F) (hc : Closed F)
    {k : ℕ} (V : Finset X) (S T : Finset (Ticket F k))
    {A B : Finset X} (ha : A ∈ schedule V S) (hb : B ∈ schedule V T) :
    A ∪ B ∈ schedule V (S ∪ T) := by
  classical
  have inCell (Z : Finset (Ticket F k)) (R : Finset X) (hR : R ∈ schedule V Z) :
      R ∈ F ∧ R ∩ V = joined Z ∩ V := by
    by_cases hz : Z ⊆ {none}
    · have r0 : R=∅ := by simpa [schedule,hz] using hR
      simp [r0,joined_null hz,h0]
    · simpa [schedule,hz,cell] using hR
  by_cases both : S ∪ T ⊆ {none}
  · have hs : S ⊆ {none} := subset_union_left.trans both
    have ht : T ⊆ {none} := subset_union_right.trans both
    simp [schedule,both,show A=∅ by simpa [schedule,hs] using ha,
      show B=∅ by simpa [schedule,ht] using hb]
  · obtain ⟨haF,hat⟩ := inCell _ _ ha
    obtain ⟨hbF,hbt⟩ := inCell _ _ hb
    simp only [schedule,ite_eq_right both,cell,mem_filter]
    refine ⟨hc _ haF _ hbF, ?_⟩
    rw [union_inter_distrib_right,hat,hbt,← union_inter_distrib_right]
    ext x
    simp [joined]
    grind

omit [Fintype X] in
@[simp] theorem schedule_blank {F : Finset (Finset X)} {k : ℕ} (V : Finset X) :
    schedule V ({none}: Finset (Ticket F k)) = {∅} := by simp [schedule]

omit [Fintype X] in
@[simp] theorem schedule_atom {F : Finset (Finset X)} {k : ℕ} (V : Finset X)
    (l : Fin k × ↥F) : schedule V {some l} = cell F V (l.2.val ∩ V) := by
  simp [schedule,joined,printed]

theorem schedule_rate {F : Finset (Finset X)} (V : Finset X) (k : ℕ)
    (tight : ∀ x, 2*freq F x ≤ F.card) (x : X) :
    2*(∑ i : Ticket F k, (freq (schedule V {i}) x : ℝ)/(schedule V {i}).card) <
      Fintype.card (Ticket F k) := by
  classical
  rw [Fintype.sum_option, Fintype.sum_prod_type]
  simp only [schedule_blank,schedule_atom,card_singleton,Nat.cast_one,div_one]
  have zero : freq ({∅} : Finset (Finset X)) x = 0 := by simp [freq]
  simp only [cell_mean]
  simp [zero,Fintype.card_option,Fintype.card_prod,Ticket]
  have h : (2:ℝ) * (freq F x : ℝ) ≤ F.card := by exact_mod_cast tight x
  nlinarith [mul_le_mul_of_nonneg_left h (Nat.cast_nonneg (α:=ℝ) k)]

end TightEquality
