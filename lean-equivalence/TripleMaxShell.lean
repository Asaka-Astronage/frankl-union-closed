import TripleFirstStage

namespace FranklCyclic
open Finset
universe u
variable {Y Z : Type u} [Fintype Y] [DecidableEq Y] [Fintype Z] [DecidableEq Z]

def JoinIrredRow {X : Type*} [DecidableEq X] (F : Finset (Finset X)) (T : Finset X) : Prop :=
  T ∈ F ∧ ∀ B ∈ F, ∀ C ∈ F, B ∪ C=T → B=T ∨ C=T

private def simpleRow (z : Z) : Finset (Fin 3) × Finset Z := (univ,coatom z)
private def simpleRows (Z : Type*) [Fintype Z] [DecidableEq Z] : TraceRows (Fin 3) Z :=
  univ.image simpleRow

private theorem simpleRow_inj : Function.Injective (simpleRow (Z := Z)) :=
  fun _ _ h => coatom_injective (congrArg Prod.snd h)

private theorem count_simpleRows : (simpleRows Z).card = Fintype.card Z := by
  simp [simpleRows,card_image_of_injective _ simpleRow_inj]

private theorem simpleRows_inside (x : Fin 3) : insideFreq (simpleRows Z) x=Fintype.card Z := by
  rw [insideFreq,simpleRows,filter_image,card_image_of_injective _ simpleRow_inj]
  simp [simpleRow]

private theorem simpleRows_outside (z : Z) : outsideFreq (simpleRows Z) z+1=Fintype.card Z := by
  rw [outsideFreq,simpleRows,filter_image,card_image_of_injective _ simpleRow_inj]
  have he : (univ.filter fun v => z ∈ (simpleRow v).2)=univ.erase z := by
    ext v; simp [simpleRow,coatom,ne_comm]
  rw [he]
  exact card_erase_add_one (mem_univ z)

private theorem simpleRows_disjoint (G : TraceRows (Fin 3) Y) (π : Z → Y)
    (htw : ∀ z, ∃ w, w≠z ∧ π w=π z) : Disjoint (traceLifts G π) (simpleRows Z) := by
  rw [disjoint_left]
  intro p hp hq
  obtain ⟨q,_,rfl⟩ := mem_image.mp hp
  obtain ⟨z,_,he⟩ := mem_image.mp hq
  exact traceLift_ne_coatom π z (htw z) q.2 (congrArg Prod.snd he).symm

private theorem simpleRows_closed (G : TraceRows (Fin 3) Z) (hg : TraceClosed G)
    (hfull : (univ,univ) ∈ G) : TraceClosed (G ∪ simpleRows Z) := by
  have hnew (p : Finset (Fin 3) × Finset Z) (z : Z) :
      (p.1∪univ,p.2∪coatom z) ∈ G ∪ simpleRows Z := by
    rw [show p.1 ∪ univ = univ by simp]
    by_cases hz : z ∈ p.2
    · have h : p.2∪coatom z=univ := by ext y; by_cases he : y=z <;> simp_all [coatom]
      rw [h]; exact mem_union_left _ hfull
    · have h : p.2∪coatom z=coatom z := by ext y; by_cases he : y=z <;> simp_all [coatom]
      rw [h]; exact mem_union_right _ (mem_image.mpr ⟨z,mem_univ _,rfl⟩)
  intro p hp q hq
  rcases mem_union.mp hp with op|np <;> rcases mem_union.mp hq with oq|nq
  · exact mem_union_left _ (hg _ op _ oq)
  · obtain ⟨z,_,rfl⟩ := mem_image.mp nq
    exact hnew p z
  · obtain ⟨z,_,rfl⟩ := mem_image.mp np
    simpa [simpleRow,union_comm] using hnew q z
  · obtain ⟨z,_,rfl⟩ := mem_image.mp nq
    exact hnew p z

private theorem simpleRows_irred (G : TraceRows (Fin 3) Y) (π : Z → Y)
    (htw : ∀ z, ∃ w, w≠z ∧ π w=π z) (z : Z) :
    JoinIrredRow ((traceLifts G π ∪ simpleRows Z).image traceEncode) (coatom (Sum.inr z)) := by
  let H := traceLifts G π ∪ simpleRows Z
  have hr : simpleRow z ∈ H := mem_union_right _ (mem_image.mpr ⟨z,mem_univ _,rfl⟩)
  have henc : traceEncode (simpleRow z)=coatom (Sum.inr z) := traceEncode_coatom_out z
  refine ⟨mem_image.mpr ⟨_,hr,henc⟩,?_⟩
  obtain ⟨w,hw,hπ⟩ := htw z
  have ht (p : Finset (Fin 3) × Finset Z) (hp : p∈H) (hz : z∉p.2) (hn : p≠simpleRow z) : w∉p.2 := by
    rcases mem_union.mp hp with op|np
    · obtain ⟨a,_,rfl⟩ := mem_image.mp op
      simpa [liftRow,hπ] using hz
    · obtain ⟨y,_,rfl⟩ := mem_image.mp np
      have hy : y=z := by
        by_contra h
        exact hz (show z∈coatom y by simp [coatom,Ne.symm h])
      exact (hn (hy ▸ rfl)).elim
  intro B hB C hC he
  obtain ⟨p,hp,rfl⟩ := mem_image.mp hB
  obtain ⟨q,hq,rfl⟩ := mem_image.mp hC
  by_cases ep : p=simpleRow z
  · exact Or.inl (ep ▸ henc)
  by_cases eq : q=simpleRow z
  · exact Or.inr (eq ▸ henc)
  exfalso
  have hz : Sum.inr z ∉ traceEncode p ∪ traceEncode q := by rw [he]; simp [coatom]
  have hw' : Sum.inr w ∈ traceEncode p ∪ traceEncode q := by rw [he]; simp [coatom,hw]
  have hhz : z∉p.2 ∧ z∉q.2 := by simpa [traceEncode] using hz
  have hwq : w∈p.2 ∨ w∈q.2 := by simpa [traceEncode] using hw'
  exact hwq.elim (ht p hp hhz.1 ep) (ht q hq hhz.2 eq)

theorem maximal_outer_shell (G : TraceRows (Fin 3) Y) (π : Z → Y)
    (hsur : Function.Surjective π) (htw : ∀ z, ∃ w, w≠z ∧ π w=π z)
    (f N : ℕ) (hG : TraceClosed G) (hr : (univ,∅)∈G) (hfull : ∀ x, (x,univ)∈G)
    (hin : ∀ x,insideFreq G x=f) (hout : ∀ y,outsideFreq G y=f+1)
    (hbig : ∀ p∈G, p=(univ,∅) ∨ N≤p.2.card)
    (hN : 0<N) (hNZ : N+1≤Fintype.card Z) (hcnt : 2*f+Fintype.card Z=G.card) :
    ∃ F : Finset (Finset (Fin 3 ⊕ Z)), ∃ S∈F, S.card=3 ∧ Closed F ∧ univ∈F ∧ ∅∉F ∧
      coatoms (Fin 3 ⊕ Z) ⊆ F ∧ (∀ x, 2*freq F x=F.card) ∧
      (∀ B∈F,B=S ∨ N≤B.card) ∧ (∀ z, JoinIrredRow F (coatom z) ↔ z∉S) ∧
      F.card=G.card+Fintype.card Z := by
  let O := traceLifts G π
  let H := O ∪ simpleRows Z
  let F := H.image traceEncode
  let S := traceEncode ((univ : Finset (Fin 3)), (∅ : Finset Z))
  have hdis := simpleRows_disjoint G π htw
  have hcard : F.card=G.card+Fintype.card Z := by
    rw [show F=H.image traceEncode from rfl,card_image_of_injective _ traceEncode_injective,
      show H=O ∪ simpleRows Z from rfl,card_union_of_disjoint hdis,
      traceLifts_card G π hsur,count_simpleRows]
  have rh : ((univ : Finset (Fin 3)),(∅ : Finset Z))∈H :=
    mem_union_left _ (traceLifts_root G π univ hr)
  have fh (x : Finset (Fin 3)) : (x,univ)∈O := traceLifts_full G π x (hfull x)
  have hh : TraceClosed H := simpleRows_closed O (traceLifts_closed G π hG) (fh univ)
  have hlarge (p : Finset (Fin 3) × Finset Z) (hp : p∈H) : p=(univ,∅) ∨ N≤p.2.card := by
    rcases mem_union.mp hp with op|np
    · obtain ⟨q,hq,rfl⟩ := mem_image.mp op
      rcases hbig q hq with he|he
      · left; rw [he]; simp [liftRow]
      · exact Or.inr (he.trans (liftRow_card_ge π hsur q.2))
    · obtain ⟨z,_,rfl⟩ := mem_image.mp np
      right
      change N≤(coatom z).card
      rw [coatom,card_erase_of_mem (mem_univ _),card_univ]
      omega
  have hrank (B : Finset (Fin 3 ⊕ Z)) (hB : B∈F) : B=S ∨ N≤B.card := by
    obtain ⟨p,hp,rfl⟩ := mem_image.mp hB
    rcases hlarge p hp with he|he
    · left; rw [he]
    · right; rw [traceEncode_card]; omega
  have hSc : S.card=3 := by simp [S,traceEncode_card]
  refine ⟨F,S,mem_image.mpr ⟨_,rh,rfl⟩,hSc,traceEncode_closed H hh,
    mem_image.mpr ⟨_,mem_union_left _ (fh univ),traceEncode_full⟩,?_,?_,?_,hrank,?_,hcard⟩
  · intro he
    rcases hrank _ he with h|h
    · rw [←h] at hSc; simp at hSc
    · simpa [Nat.not_le_of_gt hN] using h
  · intro B hb
    obtain ⟨v,_,rfl⟩ := mem_image.mp hb
    cases v with
    | inl x => exact mem_image.mpr ⟨_,mem_union_left _ (fh (coatom x)),traceEncode_coatom_in x⟩
    | inr z => exact mem_image.mpr ⟨_,mem_union_right _ (mem_image.mpr ⟨z,mem_univ _,rfl⟩),traceEncode_coatom_out z⟩
  · intro v
    rw [hcard]
    cases v with
    | inl x =>
      rw [show F=H.image traceEncode from rfl,traceEncode_freq_in]
      change 2*((O ∪ simpleRows Z).filter (fun p => x∈p.1)).card=_
      rw [filter_union,card_union_of_disjoint (hdis.mono (filter_subset _ _) (filter_subset _ _))]
      change 2*(insideFreq O x+insideFreq (simpleRows Z) x)=_
      rw [traceLifts_in G π hsur x,hin,simpleRows_inside]
      omega
    | inr z =>
      rw [show F=H.image traceEncode from rfl,traceEncode_freq_out]
      change 2*((O ∪ simpleRows Z).filter (fun p => z∈p.2)).card=_
      rw [filter_union,card_union_of_disjoint (hdis.mono (filter_subset _ _) (filter_subset _ _))]
      change 2*(outsideFreq O z+outsideFreq (simpleRows Z) z)=_
      rw [traceLifts_out G π hsur z,hout]
      have := simpleRows_outside z
      omega
  · intro v
    cases v with
    | inr z =>
      exact ⟨fun _ => by simp [S,traceEncode], fun _ => simpleRows_irred G π htw z⟩
    | inl x =>
      have hmem : Sum.inl x ∈ S := by simp [S,traceEncode]
      refine ⟨?_, fun h => (h hmem).elim⟩
      intro h
      exfalso
      have split (s : Fin 3) : ∃ a b : Finset (Fin 3), a ∪ b=coatom s ∧ a≠coatom s ∧ b≠coatom s := by
        decide +revert
      obtain ⟨a,b,hab,ha,hb⟩ := split x
      have hh' (t : Finset (Fin 3)) : traceEncode (t,(univ : Finset Z)) ∈ F :=
        mem_image.mpr ⟨_,mem_union_left _ (fh t),rfl⟩
      have hjoin : traceEncode (a,(univ : Finset Z)) ∪ traceEncode (b,(univ : Finset Z)) =
          coatom (Sum.inl x) := by
        rw [← traceEncode_coatom_in,← hab]
        ext v
        cases v <;> simp [traceEncode]
      rcases h.2 _ (hh' a) _ (hh' b) hjoin with h0|h0
      · rw [← traceEncode_coatom_in] at h0
        exact ha (Prod.mk.inj (traceEncode_injective h0)).1
      · rw [← traceEncode_coatom_in] at h0
        exact hb (Prod.mk.inj (traceEncode_injective h0)).1

#print axioms maximal_outer_shell
end FranklCyclic
