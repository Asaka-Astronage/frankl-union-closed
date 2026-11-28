import OmissionOrbit

namespace FranklCyclic
open Finset
variable {G : Type*} [AddCommGroup G] [Fintype G] [DecidableEq G]

private def sideFamily (D : Finset (Finset G)) : Finset (Finset (G ⊕ G)) :=
  (D.image (fun S => S.disjSum ∅)) ∪ (D.image (fun S => (∅ : Finset G).disjSum S))

private def edge (j u : G) : Finset (G ⊕ G) := ({u} : Finset G).disjSum {u+j}

private def edges (R : Finset G) : Finset (Finset (G ⊕ G)) :=
  R.biUnion fun j => univ.image (edge j)

private theorem sides_degree (D : Finset (Finset G)) (u : G) :
    freq (sideFamily D) (Sum.inl u) = freq D u ∧ freq (sideFamily D) (Sum.inr u) = freq D u := by
  classical
  have hl : Function.Injective (fun S : Finset G => S.disjSum (∅ : Finset G)) :=
    fun _ _ h => (disjSum_inj.mp h).1
  have hr : Function.Injective (fun S : Finset G => (∅ : Finset G).disjSum S) :=
    fun _ _ h => (disjSum_inj.mp h).2
  constructor <;> unfold freq sideFamily <;> rw [filter_union, filter_image, filter_image] <;>
    simp only [inl_mem_disjSum, inr_mem_disjSum, notMem_empty, filter_false, image_empty,
      union_empty, empty_union] <;> apply card_image_of_injective <;> assumption

private theorem edges_degree (R : Finset G) (u : G) :
    freq (edges R) (Sum.inl u) = R.card ∧ freq (edges R) (Sum.inr u) = R.card := by
  classical
  have hL : ((edges R).filter fun S => (Sum.inl u : G ⊕ G) ∈ S) = R.image (fun j => edge j u) := by
    ext A
    constructor
    · rintro h
      obtain ⟨hA, hu⟩ := mem_filter.mp h
      obtain ⟨j, hj, hA⟩ := mem_biUnion.mp hA
      obtain ⟨v, _, rfl⟩ := mem_image.mp hA
      have he : u = v := by simpa [edge] using hu
      exact mem_image.mpr ⟨j, hj, he ▸ rfl⟩
    · rintro h
      obtain ⟨j, hj, rfl⟩ := mem_image.mp h
      exact mem_filter.mpr ⟨mem_biUnion.mpr ⟨j,hj,mem_image.mpr ⟨u,mem_univ _,rfl⟩⟩,
        by simp [edge]⟩
  have hR : ((edges R).filter fun S => (Sum.inr u : G ⊕ G) ∈ S) =
      R.image (fun j => edge j (u-j)) := by
    ext A
    constructor
    · rintro h
      obtain ⟨hA, hu⟩ := mem_filter.mp h
      obtain ⟨j, hj, hA⟩ := mem_biUnion.mp hA
      obtain ⟨v, _, rfl⟩ := mem_image.mp hA
      have he : u = v+j := by simpa [edge] using hu
      exact mem_image.mpr ⟨j, hj, by simp [he]⟩
    · rintro h
      obtain ⟨j, hj, rfl⟩ := mem_image.mp h
      exact mem_filter.mpr ⟨mem_biUnion.mpr ⟨j,hj,mem_image.mpr ⟨u-j,mem_univ _,rfl⟩⟩,
        by simp [edge]⟩
  constructor
  · rw [freq, hL]
    apply card_image_of_injective
    intro i j h
    simpa [edge] using h
  · rw [freq, hR]
    apply card_image_of_injective
    intro i j h
    simpa [edge] using h

private theorem disjoint_side_edges (D : Finset (Finset G)) (R : Finset G) :
    Disjoint (sideFamily D) (edges R) := by
  rw [disjoint_left]
  intro S hS hE
  obtain ⟨j, _, hE⟩ := mem_biUnion.mp hE
  obtain ⟨v, _, rfl⟩ := mem_image.mp hE
  rcases mem_union.mp hS with h | h <;> obtain ⟨T, _, he⟩ := mem_image.mp h
  · have hb : (∅ : Finset G) = {v+j} := (disjSum_inj.mp he).2
    exact (singleton_nonempty _).ne_empty hb.symm
  · have hb : (∅ : Finset G) = {v} := (disjSum_inj.mp he).1
    exact (singleton_nonempty _).ne_empty hb.symm

private theorem sides_down (D : Finset (Finset G)) (hD : Down D) : Down (sideFamily D) := by
  intro A hA B hB
  rcases mem_union.mp hA with h | h
  · obtain ⟨S,hS,rfl⟩ := mem_image.mp h
    obtain ⟨hL,hR⟩ := subset_disjSum.mp hB
    have he : B.toRight = ∅ := subset_empty.mp hR
    exact mem_union_left _ (mem_image.mpr ⟨B.toLeft,hD _ hS _ hL,
      by rw [← he, toLeft_disjSum_toRight]⟩)
  · obtain ⟨S,hS,rfl⟩ := mem_image.mp h
    obtain ⟨hL,hR⟩ := subset_disjSum.mp hB
    have he : B.toLeft = ∅ := subset_empty.mp hL
    exact mem_union_right _ (mem_image.mpr ⟨B.toRight,hD _ hS _ hR,
      by rw [← he, toLeft_disjSum_toRight]⟩)

private theorem sides_singletons (D : Finset (Finset G)) (hs : ∀ x : G, {x} ∈ D) (x : G ⊕ G) :
    {x} ∈ sideFamily D := by
  cases x with
  | inl u => exact mem_union_left _ (mem_image.mpr ⟨{u}, hs u, by simp⟩)
  | inr u => exact mem_union_right _ (mem_image.mpr ⟨{u}, hs u, by simp⟩)

private theorem repaired_down (D : Finset (Finset G)) (R : Finset G)
    (hD : Down D) (hs : ∀ x : G, {x} ∈ D) : Down (sideFamily D ∪ edges R) := by
  intro A hA B hB
  rcases mem_union.mp hA with h | h
  · exact mem_union_left _ (sides_down _ hD _ h _ hB)
  · by_cases he : B = A
    · exact he ▸ hA
    have hh := card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hB,he⟩)
    obtain ⟨j, _, hv⟩ := mem_biUnion.mp h
    obtain ⟨v, _, rfl⟩ := mem_image.mp hv
    have hcard : (edge j v).card = 2 := by simp [edge]
    by_cases hB0 : B = ∅
    · apply mem_union_left
      exact sides_down _ hD _ (sides_singletons _ hs (Sum.inl 0)) _ (by simp [hB0])
    · have hone : B.card = 1 := by have := card_pos.mpr (ne_empty_iff_nonempty.mp hB0); omega
      obtain ⟨x, rfl⟩ := card_eq_one.mp hone
      exact mem_union_left _ (sides_singletons _ hs _)

private theorem no_full_repaired (D : Finset (Finset G)) (R : Finset G) (h : 2 ≤ Fintype.card G) :
    univ ∉ sideFamily D ∪ edges R := by
  intro ht
  rcases mem_union.mp ht with hs | he
  · rcases mem_union.mp hs with hs | hs <;> obtain ⟨S, _, he⟩ := mem_image.mp hs
    · have hm : (Sum.inr 0 : G ⊕ G) ∈ S.disjSum ∅ := he.symm ▸ mem_univ _
      simp at hm
    · have hm : (Sum.inl 0 : G ⊕ G) ∈ (∅ : Finset G).disjSum S := he.symm ▸ mem_univ _
      simp at hm
  · obtain ⟨j, _, hv⟩ := mem_biUnion.mp he
    obtain ⟨u, _, he⟩ := mem_image.mp hv
    have hh := congrArg Finset.card he
    simp [edge, Fintype.card_sum] at hh
    omega

/-- Each positive a up to 2^(h-1) can be realized as the common degree in a
downwards-closed family on two h-point halves, with no full member. -/
theorem exact_omission_degree_on (h a : ℕ) [NeZero h] (hh : 2 ≤ h) (ha : 1 ≤ a)
    (hcap : a ≤ 2^(h-1)) :
    ∃ D : Finset (Finset (ZMod h ⊕ ZMod h)), Down D ∧
      (∀ x : ZMod h ⊕ ZMod h, {x} ∈ D) ∧ univ ∉ D ∧ ∀ x, freq D x = a := by
  classical
  let G := ZMod h
  have hG : Fintype.card G = h := ZMod.card h
  obtain ⟨D,d,hd,hs,hfreq,hda,hgap⟩ := near_degree_by_translation G a ha (by simpa [hG] using hcap)
  have hr : a-d ≤ (univ : Finset G).card := by rw [card_univ]; omega
  obtain ⟨R, _, hR⟩ := exists_subset_card_eq hr
  refine ⟨sideFamily D ∪ edges R, repaired_down _ _ hd hs, fun x => mem_union_left _ (sides_singletons _ hs x),
    no_full_repaired _ _ (by simpa [ZMod.card] using hh), ?_⟩
  intro x
  rw [freq_disjoint_union _ _ (disjoint_side_edges D R)]
  cases x with
  | inl u => rw [(sides_degree D u).1, (edges_degree R u).1, hfreq, hR]; omega
  | inr u => rw [(sides_degree D u).2, (edges_degree R u).2, hfreq, hR]; omega

theorem exact_omission_degree (h a : ℕ) (hh : 2 ≤ h) (ha : 1 ≤ a) (hcap : a ≤ 2^(h-1)) :
    ∃ (X : Type) (_ : Fintype X) (_ : DecidableEq X) (D : Finset (Finset X)),
      Fintype.card X = 2*h ∧ Down D ∧ (∀ x : X, {x} ∈ D) ∧ univ ∉ D ∧
      ∀ x : X, freq D x = a := by
  let _ : NeZero h := ⟨by omega⟩
  obtain ⟨D, hD⟩ := exact_omission_degree_on h a hh ha hcap
  exact ⟨ZMod h ⊕ ZMod h, inferInstance, inferInstance, D,
    by rw [Fintype.card_sum, ZMod.card]; omega, hD⟩

#print axioms exact_omission_degree
end FranklCyclic
