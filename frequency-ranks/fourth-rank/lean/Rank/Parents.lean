import Rank.Cells

namespace NagelRank
open Finset
variable {α : Type*} [DecidableEq α] {F : Family α}

private def col (F : Family α) (i : α) := F.filter (i ∈ ·)
private def parent (F : Family α) (i : α) := support (F.filter (i ∉ ·))

theorem support_mem_of {G : Family α} (closed : Closed F) (h : G ⊆ F) (hn : G.Nonempty) :
    support G ∈ F := by
  induction G using Finset.induction_on with
  | empty => simp at hn
  | insert A G ha ih =>
    have a := h (mem_insert_self A G)
    by_cases hg : G.Nonempty
    · simpa [support] using closed A a _ (ih (fun _ b => h (mem_insert_of_mem b)) hg)
    · simpa [not_nonempty_iff_eq_empty.mp hg,support] using a

private theorem mem_parent {x j : α} :
    x ∈ parent F j ↔ ∃ A ∈ F, j ∉ A ∧ x ∈ A := by
  simp [parent,support]; grind

private theorem parent_inj (sep : Separates F) : Set.InjOn (parent F) (support F) := by
  have absorb {A} (ha : A ∈ F) (i) : i ∉ A ↔ A ⊆ parent F i := by
    constructor
    · exact fun hn x hx => mem_parent.mpr ⟨A,ha,hn,hx⟩
    · intro sub hx
      obtain ⟨B,_,hb,hi⟩ := mem_parent.mp (sub hx)
      exact hb hi
  intro i hi j hj eq
  apply sep i hi j hj
  intro A ha
  have := (absorb ha i).trans (eq ▸ (absorb ha j).symm)
  tauto

structure Transversal (F : Family α) (L T : Finset α) : Prop where
  subset : T ⊆ L
  nonempty : T.Nonempty
  empty_le : (cell F T ∅).card ≤ 2^((support F) \ L).card
  all_traces : ∀ S ⊆ T, S.Nonempty → (cell F T S).Nonempty
  full : (L \ T).card + 1 ≤ (cell F T T).card

theorem transversal_exists (closed : Closed F) (sep : Separates F) {L : Finset α}
    (low : L ⊆ support F) (ne : L.Nonempty) : ∃ T, Transversal F L T := by
  classical
  let J := L.filter fun i => ∀ j ∈ L, col F i ⊆ col F j → col F j ⊆ col F i
  let hits := fun (T : Finset α) => ∀ A ∈ F, (A ∩ L).Nonempty → (A ∩ T).Nonempty
  have hj : hits J := by
    intro A ha hn
    obtain ⟨x,hx⟩ := hn
    obtain ⟨xa,xl⟩ := mem_inter.mp hx
    let U := L.filter fun j => col F x ⊆ col F j
    obtain ⟨i,hi,hm⟩ := U.exists_max_image (fun j => (col F j).card)
      ⟨x,mem_filter.mpr ⟨xl,Subset.rfl⟩⟩
    obtain ⟨il,xi⟩ := mem_filter.mp hi
    have ij : i ∈ J := mem_filter.mpr ⟨il,fun j jl sub =>
      (eq_of_subset_of_card_le sub (hm j (mem_filter.mpr ⟨jl,xi.trans sub⟩))).ge⟩
    exact ⟨i,mem_inter.mpr ⟨(mem_filter.mp (xi (mem_filter.mpr ⟨ha,xa⟩))).2,ij⟩⟩
  let choices := J.powerset.filter hits
  obtain ⟨T,mt,minimal⟩ := choices.exists_min_image card
    ⟨J,mem_filter.mpr ⟨mem_powerset.mpr Subset.rfl,hj⟩⟩
  obtain ⟨subJ,hitT⟩ := mem_filter.mp mt
  have tj := mem_powerset.mp subJ
  have tl : T ⊆ L := fun x hx => (mem_filter.mp (tj hx)).1
  obtain ⟨v,vl⟩ := ne
  obtain ⟨A,ha,hv⟩ := mem_biUnion.mp (low vl)
  have tn : T.Nonempty := (hitT A ha ⟨v,mem_inter.mpr ⟨hv,vl⟩⟩).mono inter_subset_right
  have single (x) (xt : x ∈ T) : {x} ∈ traces F T := by
    have nh : ¬ hits (T.erase x) := by
      intro h
      have := minimal _ (mem_filter.mpr ⟨mem_powerset.mpr ((erase_subset ..).trans tj),h⟩)
      have lt := card_erase_lt_of_mem xt
      omega
    change ¬ ∀ A ∈ F, _ → _ at nh
    push Not at nh
    obtain ⟨B,hB,bl,miss⟩ := nh
    refine mem_image.mpr ⟨B,hB,?_⟩
    obtain ⟨y,hy⟩ := hitT B hB bl
    have onlyX : ∀ y ∈ B ∩ T, y = x := by
      intro y hy
      by_contra hn
      have hm : y ∈ B ∩ T.erase x :=
        mem_inter.mpr ⟨(mem_inter.mp hy).1,mem_erase.mpr ⟨hn,(mem_inter.mp hy).2⟩⟩
      simp [miss] at hm
    exact eq_singleton_iff_unique_mem.mpr ⟨onlyX y hy ▸ hy,onlyX⟩
  refine ⟨T,tl,tn,?_,?_,?_⟩
  · apply size_of_trace (T:=L) (S:=∅)
    intro B hb
    obtain ⟨bf,bt⟩ := mem_cell.mp hb
    refine ⟨row_subset_support bf,?_⟩
    by_contra h
    obtain ⟨y,hy⟩ := hitT B bf (ne_empty_iff_nonempty.mp h)
    simp [bt] at hy
  · intro S st sn
    apply mem_traces.mp
    induction S using Finset.induction_on with
    | empty => simp at sn
    | insert x s hx ih =>
      have xm := single x (st (mem_insert_self ..))
      by_cases ns : s.Nonempty
      · simpa using (traces_closed closed T) {x} xm s (ih (fun i hi => st (mem_insert_of_mem hi)) ns)
      · simpa [not_nonempty_iff_eq_empty.mp ns] using xm
  · let parents := (L \ T).image (parent F)
    have pc : parents.card = (L \ T).card :=
      card_image_of_injOn (fun i hi j hj => parent_inj sep (low (mem_sdiff.mp hi).1)
        (low (mem_sdiff.mp hj).1))
    have top : support F ∉ parents := by
      intro hm
      obtain ⟨j,hj,eq⟩ := mem_image.mp hm
      have js := low (mem_sdiff.mp hj).1
      have jp : j ∈ parent F j := eq ▸ js
      obtain ⟨_,_,hn,h⟩ := mem_parent.mp jp
      exact hn h
    rw [← pc,← card_insert_of_notMem top]
    apply card_le_card
    intro B hm
    rcases mem_insert.mp hm with rfl | hm
    · exact mem_cell.mpr ⟨support_mem_of closed Subset.rfl ⟨_,ha⟩,inter_eq_right.mpr (tl.trans low)⟩
    obtain ⟨j,hj,rfl⟩ := mem_image.mp hm
    have inc : T ⊆ parent F j := by
      intro i hi
      by_contra hn
      have sub : col F i ⊆ col F j := by
        intro C hc
        obtain ⟨cf,ic⟩ := mem_filter.mp hc
        exact mem_filter.mpr ⟨cf,by by_contra jn; exact hn (mem_parent.mpr ⟨C,cf,jn,ic⟩)⟩
      have rev := (mem_filter.mp (tj hi)).2 j (mem_sdiff.mp hj).1 sub
      have same : i=j := sep _ (low (tl hi)) _ (low (mem_sdiff.mp hj).1)
        (fun C cf => ⟨fun h => (mem_filter.mp (sub (mem_filter.mpr ⟨cf,h⟩))).2,
                       fun h => (mem_filter.mp (rev (mem_filter.mpr ⟨cf,h⟩))).2⟩)
      exact (mem_sdiff.mp hj).2 (same ▸ hi)
    obtain ⟨u,ut⟩ := tn
    obtain ⟨C,cf,jn,_⟩ := mem_parent.mp (inc ut)
    exact mem_cell.mpr ⟨support_mem_of closed (filter_subset ..) ⟨C,mem_filter.mpr ⟨cf,jn⟩⟩,
      inter_eq_right.mpr inc⟩

end NagelRank
