import Rank.Parents

namespace NagelRank
open Finset
variable {α : Type*} [DecidableEq α]

def pieces (T : Finset α) := T.powerset.erase ∅
def through (T : Finset α) (i : α) := (pieces T).filter (i ∈ ·)

@[simp] theorem mem_pieces {T S : Finset α} : S ∈ pieces T ↔ S.Nonempty ∧ S ⊆ T := by
  simp [pieces,ne_empty_iff_nonempty]

@[simp] theorem mem_through {T S : Finset α} {i : α} :
    S ∈ through T i ↔ i ∈ S ∧ S ⊆ T := by
  simp only [through,mem_filter,mem_pieces]; exact ⟨fun h => ⟨h.2,h.1.2⟩,fun h => ⟨⟨⟨_,h.1⟩,h.2⟩,h.1⟩⟩

theorem pieces_card (T : Finset α) : (pieces T).card = 2^T.card-1 := by
  simp [pieces,card_erase_of_mem]

theorem through_card (T : Finset α) {i : α} (it : i ∈ T) :
    (through T i).card = 2^(T.card-1) := by
  have eq : through T i = (T.erase i).powerset.image (insert i) := by
    ext S; rw [mem_through,mem_image]
    constructor
    · intro ⟨hi,sub⟩
      refine ⟨S.erase i,mem_powerset.mpr ?_,insert_erase hi⟩
      intro j hj; exact mem_erase.mpr ⟨(mem_erase.mp hj).1,sub (mem_erase.mp hj).2⟩
    · rintro ⟨s,hs,rfl⟩
      exact ⟨mem_insert_self ..,insert_subset it ((mem_powerset.mp hs).trans (erase_subset ..))⟩
  have inj : Set.InjOn (insert i) (↑(T.erase i).powerset : Set (Finset α)) := by
    intro A ha B hb h
    have ae : i ∉ A := fun hx => notMem_erase i T (mem_powerset.mp ha hx)
    have be : i ∉ B := fun hx => notMem_erase i T (mem_powerset.mp hb hx)
    simpa [ae,be] using congrArg (fun s : Finset α => s.erase i) h
  rw [eq,card_image_of_injOn inj,card_powerset,card_erase_of_mem it]

theorem sum_cells (F : Family α) (T : Finset α) :
    (cell F T ∅).card + ∑ S ∈ pieces T, (cell F T S).card = F.card := by
  unfold pieces
  rw [add_comm,Finset.sum_erase_add _ (fun S => (cell F T S).card) (show ∅ ∈ T.powerset by simp)]
  unfold cell
  rw [sum_card_fiberwise_eq_card_filter,filter_eq_self.mpr]
  exact fun A _ => mem_powerset.mpr inter_subset_right

theorem sum_through (F : Family α) (T : Finset α) {i : α} (it : i ∈ T) :
    ∑ S ∈ through T i, (cell F T S).card = degree F i := by
  unfold cell degree
  rw [sum_card_fiberwise_eq_card_filter]
  congr 1
  apply filter_congr
  intro A _; simp [it]

private def base {α : Type*} [DecidableEq α] (T : Finset α) (q : ℕ) (S : Finset α) :=
  1 + if S=T then q else 0

def extra (F : Family α) (L T S : Finset α) :=
  (cell F T S).card - base T (L \ T).card S

theorem ordinary_cell {F : Family α} {L T S : Finset α} (tr : Transversal F L T)
    (st : S ⊆ T) (ne : S.Nonempty) (proper : S ≠ T) :
    (cell F T S).card = 1 + extra F L T S := by
  have := one_le_card.mpr (tr.all_traces S st ne)
  simp only [extra,base,ite_eq_right proper,add_zero]
  omega

theorem sum_base_extra {F : Family α} {L T : Finset α} (tr : Transversal F L T)
    (V : Finset (Finset α)) (sub : V ⊆ pieces T) (top : T ∈ V) :
    ∑ S ∈ V, (cell F T S).card = V.card + (L \ T).card + ∑ S ∈ V, extra F L T S := by
  have per (S) (h : S ∈ V) : (cell F T S).card = base T (L \ T).card S + extra F L T S := by
    apply (Nat.add_sub_of_le ?_).symm
    by_cases eq : S=T
    · subst S; simpa [base,Nat.add_comm] using tr.full
    · obtain ⟨ne,st⟩ := mem_pieces.mp (sub h)
      simpa [base,eq] using one_le_card.mpr (tr.all_traces S st ne)
  rw [sum_congr rfl per,sum_add_distrib]
  simp [base,sum_add_distrib,top]

theorem incidence_extra {F : Family α} {L T : Finset α} {d : ℕ} (tr : Transversal F L T)
    (degrees : ∀ i ∈ L, degree F i ≤ d) {i : α} (it : i ∈ T) :
    2^(T.card-1) + (L \ T).card + ∑ S ∈ through T i, extra F L T S ≤ d := by
  have eq := sum_base_extra tr (through T i) (filter_subset ..) (mem_through.mpr ⟨it,Subset.rfl⟩)
  rw [sum_through F T it,through_card T it] at eq
  exact eq ▸ degrees i (tr.subset it)

theorem total_extra {F : Family α} {L T : Finset α} (tr : Transversal F L T) :
    F.card = (cell F T ∅).card + ((2^T.card-1) + (L \ T).card) +
      ∑ S ∈ pieces T, extra F L T S := by
  have h := sum_cells F T
  rw [sum_base_extra tr (pieces T) Subset.rfl (mem_pieces.mpr ⟨tr.nonempty,Subset.rfl⟩),pieces_card] at h
  omega

theorem double_count (T : Finset α) (e : Finset α → ℕ) :
    ∑ i ∈ T, ∑ S ∈ through T i, e S = ∑ S ∈ pieces T, S.card * e S := by
  simp_rw [through,sum_filter]
  rw [sum_comm]
  apply sum_congr rfl; intro S sm
  have sub := (mem_pieces.mp sm).2
  rw [← sum_filter]
  have eq : T.filter (· ∈ S) = S := by ext x; simp; exact fun h => sub h
  simp [eq]

theorem singleton_sum (T : Finset α) (e : Finset α → ℕ) :
    ∑ S ∈ pieces T, (if S.card=1 then e S else 0) = ∑ i ∈ T, e {i} := by
  rw [← sum_filter]
  have eq : (pieces T).filter (·.card=1) = T.image singleton := by
    ext S
    simp only [mem_filter,mem_pieces,mem_image]
    constructor
    · intro ⟨⟨_,hs⟩,hc⟩; obtain ⟨i,rfl⟩ := card_eq_one.mp hc
      exact ⟨i,hs (mem_singleton_self _),rfl⟩
    · rintro ⟨i,hi,rfl⟩; simp [hi]
  rw [eq,sum_image]; exact fun _ _ _ _ h => singleton_injective h

theorem residual_bounds {T : Finset α} (e : Finset α → ℕ) (budget : ℕ)
    (cap : ∀ i ∈ T, ∑ S ∈ through T i, e S ≤ budget) :
    (∑ S ∈ pieces T, e S) ≤ T.card * budget ∧
    2 * (∑ S ∈ pieces T, e S) ≤ T.card * budget + ∑ i ∈ T, e {i} := by
  have h := sum_le_sum cap
  rw [double_count] at h
  simp only [sum_const,nsmul_eq_mul] at h
  constructor
  · apply le_trans _ h
    apply sum_le_sum; intro S hs
    exact Nat.le_mul_of_pos_left _ (card_pos.mpr (mem_pieces.mp hs).1)
  · rw [mul_sum,← singleton_sum]
    apply le_trans _ (Nat.add_le_add_right h _)
    rw [← sum_add_distrib]
    apply sum_le_sum; intro S hs
    have hp := card_pos.mpr (mem_pieces.mp hs).1
    by_cases hc : S.card=1
    · simp [hc,two_mul]
    · simpa [hc] using Nat.mul_le_mul_right (e S) (show 2 ≤ S.card by omega)

end NagelRank
