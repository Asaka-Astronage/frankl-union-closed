import Rank.Basic

namespace NagelRank
open Finset
variable {α : Type*} [DecidableEq α] {F : Family α}

theorem row_subset_support {A : Finset α} (h : A ∈ F) : A ⊆ support F :=
  fun _ hx => mem_biUnion.mpr ⟨A,h,hx⟩

theorem degree_le_size (x : α) : degree F x ≤ F.card := card_filter_le .. 

theorem le_fourth_iff (hsize : 4 ≤ (support F).card) (k : ℕ) :
    k ≤ fourth F ↔ 4 ≤ ((support F).filter (k ≤ degree F ·)).card := by
  let s := (range (F.card+1)).filter (fun n => 4 ≤ ((support F).filter (n ≤ degree F ·)).card)
  have ne : s.Nonempty := ⟨0, by simp [s,hsize]⟩
  have hs : fourth F ∈ s := by simpa [fourth,s] using s.sup_mem_of_nonempty (f:=id) ne
  constructor
  · intro h
    have enough := (mem_filter.mp hs).2
    exact enough.trans (card_le_card (fun x hx => mem_filter.mpr ⟨(mem_filter.mp hx).1, h.trans (mem_filter.mp hx).2⟩))
  · intro h
    obtain ⟨i,hi⟩ := card_pos.mp (show 0 < ((support F).filter (k ≤ degree F ·)).card by omega)
    have hk := ((mem_filter.mp hi).2).trans (degree_le_size i)
    exact Finset.le_sup (f:=id) (show k ∈ s by simp [s,h,Nat.lt_succ_of_le hk])

theorem exists_heads (hsize : 7 ≤ (support F).card) :
    ∃ H ⊆ support F, H.card = 3 ∧ ∀ x ∈ support F \ H, degree F x ≤ fourth F := by
  let s := (support F).filter (fourth F + 1 ≤ degree F ·)
  have hs : s.card ≤ 3 := by
    by_contra! h
    have := (le_fourth_iff (F:=F) (by omega) (fourth F+1)).2 h
    omega
  obtain ⟨H,hsub,hsupp,hcard⟩ := exists_subsuperset_card_eq
    (show s ⊆ support F from filter_subset ..) hs (by omega)
  refine ⟨H,hsupp,hcard,?_⟩
  intro x hx
  obtain ⟨xm,hn⟩ := mem_sdiff.mp hx
  by_contra! h
  exact hn (hsub (mem_filter.mpr ⟨xm,h⟩))

/-- Heads occurring above the given low trace. -/
def fiber (F : Family α) (H x : Finset α) : Family α :=
  H.powerset.filter (fun h => h ∪ x ∈ F)

theorem fiber_le (H x : Finset α) : (fiber F H x).card ≤ 2^H.card := by
  simpa [fiber] using card_le_card (filter_subset _ H.powerset :
    fiber F H x ⊆ H.powerset)

theorem fiber_union (closed : Closed F) {H x y a b : Finset α}
    (ha : a ∈ fiber F H x) (hb : b ∈ fiber F H y) :
    a ∪ b ∈ fiber F H (x ∪ y) := by
  obtain ⟨ha,ra⟩ := mem_filter.mp ha
  obtain ⟨hb,rb⟩ := mem_filter.mp hb
  refine mem_filter.mpr ⟨mem_powerset.mpr (union_subset (mem_powerset.mp ha) (mem_powerset.mp hb)),?_⟩
  simpa only [union_assoc,union_left_comm,union_comm] using closed _ ra _ rb

theorem all_nonempty_heads {H x : Finset α} (hc : H.card = 3)
    (h : 7 ≤ (fiber F H x).card) (missing : ∅ ∉ fiber F H x) :
    fiber F H x = H.powerset.erase ∅ := by
  apply eq_of_subset_of_card_le
  · intro a ha
    exact mem_erase.mpr ⟨fun eq => missing (eq ▸ ha), (mem_filter.mp ha).1⟩
  · simpa [card_erase_of_mem, hc] using h

theorem thick_union (closed : Closed F) {H x y : Finset α} (hc : H.card=3)
    (hx : 7 ≤ (fiber F H x).card) (hy : 7 ≤ (fiber F H y).card) :
    7 ≤ (fiber F H (x ∪ y)).card := by
  by_cases xe : ∅ ∈ fiber F H x
  · exact hy.trans (card_le_card (fun a ha => by simpa using fiber_union closed xe ha))
  by_cases ye : ∅ ∈ fiber F H y
  · exact hx.trans (card_le_card (fun a ha => by simpa using fiber_union closed ha ye))
  have eq := (all_nonempty_heads hc hx xe).trans (all_nonempty_heads hc hy ye).symm
  apply hx.trans (card_le_card ?_)
  intro a ha
  have hb : a ∈ fiber F H y := eq ▸ ha
  have hab := fiber_union closed ha hb
  rw [Finset.union_self] at hab
  exact hab

end NagelRank
