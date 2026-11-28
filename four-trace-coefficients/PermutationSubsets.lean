import PermutationMoments

namespace PermutationMoments
open Finset

variable {I : Type*} [Fintype I] [DecidableEq I]

private theorem transport_set (S T : Finset I) (sz : S.card=T.card) :
    ∃ g : Equiv.Perm I, S.map g.toEmbedding = T := by
  classical
  let e : (↑S : Set I) ≃ (↑T : Set I) := equivOfCardEq sz
  let c : ↥((↑S : Set I)ᶜ) ≃ ↥((↑T : Set I)ᶜ) :=
    Fintype.equivOfCardEq (by
      change Fintype.card {x : I // x ∉ S} = Fintype.card {x : I // x ∉ T}
      simp only [Fintype.card_subtype_compl,Fintype.card_coe,sz])
  let g := (Equiv.Set.compl e).symm c
  refine ⟨g.1, eq_of_subset_of_card_le ?_ (by simpa using sz.symm.le)⟩
  intro y h
  obtain ⟨x,hx,rfl⟩ := mem_map.mp h
  change g.1 x ∈ T
  rw [g.2 ⟨x,hx⟩]
  exact (e ⟨x,hx⟩).property

/-- Count relabellings that put all of a fixed h-subset inside E. -/
theorem all_in (E S : Finset I) :
    (Fintype.card I).choose S.card *
        (univ.filter fun e : Equiv.Perm I => S.map e.toEmbedding ⊆ E).card =
      Fintype.card (Equiv.Perm I) * E.card.choose S.card := by
  classical
  let D := (univ : Finset I).powersetCard S.card
  let cnt := fun T : Finset I =>
    (univ.filter fun e : Equiv.Perm I => T.map e.toEmbedding ⊆ E).card
  have same (T : Finset I) (ht : T ∈ D) : cnt T = cnt S := by
    obtain ⟨g,gg⟩ := transport_set S T (mem_powersetCard.mp ht).2.symm
    simp only [cnt,card_filter]
    convert Equiv.sum_comp (Equiv.mulRight g)
      (fun e : Equiv.Perm I => if S.map e.toEmbedding ⊆ E then (1:ℕ) else 0) using 1
    apply sum_congr rfl
    intro e _
    rw [← gg,map_map]
    rfl
  have each (e : Equiv.Perm I) :
      (D.filter fun T => T.map e.toEmbedding ⊆ E).card = E.card.choose S.card := by
    rw [← card_powersetCard]
    apply card_bij (fun T _ => T.map e.toEmbedding)
    · intro T ht
      obtain ⟨hD,hE⟩ := mem_filter.mp ht
      exact mem_powersetCard.mpr ⟨hE,by simpa using (mem_powersetCard.mp hD).2⟩
    · intro T _ U _ eq
      exact map_injective _ eq
    · intro V hv
      have inv : (V.map e.symm.toEmbedding).map e.toEmbedding = V := by
        ext x
        simp
      refine ⟨V.map e.symm.toEmbedding, mem_filter.mpr ⟨?_,?_⟩,inv⟩
      · exact mem_powersetCard.mpr ⟨subset_univ _,by simpa using (mem_powersetCard.mp hv).2⟩
      · simpa [inv] using (mem_powersetCard.mp hv).1
  calc
    _ = ∑ T ∈ D, cnt T := by
      rw [sum_congr rfl same]
      simp [D,cnt]
    _ = ∑ e : Equiv.Perm I, (D.filter fun T => T.map e.toEmbedding ⊆ E).card := by
      simp only [cnt,card_filter]; rw [sum_comm]
    _ = _ := by simp [each]

#print axioms all_in
end PermutationMoments
