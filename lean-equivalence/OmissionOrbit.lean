import CyclicReduction

namespace FranklCyclic
open Finset
variable {G : Type*} [AddCommGroup G] [Fintype G] [DecidableEq G]

def Down {α : Type*} (D : Finset (Finset α)) : Prop :=
  ∀ A ∈ D, ∀ B ⊆ A, B ∈ D

private def shift (g : G) (S : Finset G) : Finset G := S.image fun x => g+x

private theorem mem_shift (g x : G) (S : Finset G) : x ∈ shift g S ↔ x-g ∈ S := by
  constructor
  · intro h
    obtain ⟨z, hz, rfl⟩ := mem_image.mp h
    simpa using hz
  · intro h
    exact mem_image.mpr ⟨x-g, h, by abel⟩

private theorem shift_add (g h : G) (S : Finset G) : shift g (shift h S) = shift (g+h) S := by
  ext x
  simp only [mem_shift]
  congr 1
  abel

private theorem shift_zero (S : Finset G) : shift 0 S = S := by
  ext
  simp [mem_shift]

private theorem shift_inj (g : G) : Function.Injective (shift g) := by
  intro S T he
  have h := congrArg (shift (-g)) he
  simpa [shift_add, shift_zero] using h

private theorem shift_card (g : G) (S : Finset G) : (shift g S).card = S.card :=
  card_image_of_injective _ (add_right_injective g)

private def Stable (D : Finset (Finset G)) : Prop := ∀ g A, A ∈ D → shift g A ∈ D

private theorem stable_degree (D : Finset (Finset G)) (hD : Stable D) (x y : G) :
    freq D x = freq D y := by
  have hle (s t : G) : freq D s ≤ freq D t := by
    apply card_le_card_of_injOn (shift (t-s))
    · intro A hA
      obtain ⟨ha, hs⟩ := mem_filter.mp hA
      exact mem_filter.mpr ⟨hD _ _ ha, (mem_shift _ _ _).mpr (by simpa using hs)⟩
    · exact (shift_inj _).injOn
  exact le_antisymm (hle _ _) (hle _ _)

private theorem full_degree (x : G) : freq (univ : Finset (Finset G)) x = 2^(Fintype.card G-1) := by
  classical
  let S : Finset G := univ.erase x
  have he : ((univ : Finset (Finset G)).filter fun A => x ∈ A) = S.powerset.image (insert x) := by
    ext A
    simp only [mem_filter, mem_univ, true_and, mem_image, mem_powerset]
    constructor
    · intro hx
      refine ⟨A.erase x, ?_, insert_erase hx⟩
      exact fun y hy => mem_erase.mpr ⟨(mem_erase.mp hy).1, mem_univ _⟩
    · rintro ⟨T, _, rfl⟩
      exact mem_insert_self _ _
  have hi : Set.InjOn (insert x) (↑S.powerset : Set (Finset G)) := by
    intro A hA B hB he
    have ha : x ∉ A := fun hx => (notMem_erase x _) (mem_powerset.mp hA hx)
    have hb : x ∉ B := fun hx => (notMem_erase x _) (mem_powerset.mp hB hx)
    simpa [ha,hb] using congrArg (fun T : Finset G => T.erase x) he
  rw [freq, he, card_image_of_injOn hi, card_powerset, show S.card = Fintype.card G - 1 by
    rw [show S = univ.erase x from rfl, card_erase_of_mem (mem_univ _), card_univ]]

/-- An invariant downwards-closed family realizes a common degree at most a and
within the order of the group of a. The family contains every singleton. -/
theorem near_degree_by_translation (G : Type*) [AddCommGroup G] [Fintype G] [DecidableEq G]
    (a : ℕ) (ha : 1 ≤ a) (hcap : a ≤ 2^(Fintype.card G-1)) :
    ∃ D : Finset (Finset G), ∃ d : ℕ, Down D ∧ (∀ x : G, {x} ∈ D) ∧
      (∀ x, freq D x = d) ∧ d ≤ a ∧ a < d + Fintype.card G := by
  classical
  let root : Finset (Finset G) := univ.filter fun S => S.card ≤ 1
  let Good := fun D : Finset (Finset G) =>
    Down D ∧ Stable D ∧ (∀ x : G, {x} ∈ D) ∧ freq D 0 ≤ a
  let I := univ.filter Good
  have hr : Good root := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro A hA B hB
      exact mem_filter.mpr ⟨mem_univ _, (card_le_card hB).trans (mem_filter.mp hA).2⟩
    · intro g A hA
      exact mem_filter.mpr ⟨mem_univ _, (shift_card _ _).le.trans (mem_filter.mp hA).2⟩
    · intro x
      simp [root]
    · have he : (root.filter fun A => (0:G) ∈ A) = {{0}} := by
        ext A
        simp only [root, mem_filter, mem_univ, true_and, mem_singleton]
        constructor
        · rintro ⟨hk,h0⟩
          ext x
          exact ⟨fun hx => mem_singleton.mpr (card_le_one.mp hk _ hx _ h0),
            fun hx => (mem_singleton.mp hx).symm ▸ h0⟩
        · rintro rfl
          simp
      rw [freq, he, card_singleton]
      exact ha
  obtain ⟨D, hDI, hmax⟩ := I.exists_max_image card ⟨root, mem_filter.mpr ⟨mem_univ _, hr⟩⟩
  obtain ⟨hd, ht, hsing, hdeg⟩ := (mem_filter.mp hDI).2
  refine ⟨D, freq D 0, hd, hsing, fun x => stable_degree D ht x 0, hdeg, ?_⟩
  by_contra! hgap
  have hnot : D ≠ univ := by
    intro he
    rw [he, full_degree] at hgap
    have : 0 < Fintype.card G := Fintype.card_pos
    omega
  have missing : (univ \ D).Nonempty := by
    rw [sdiff_nonempty]
    intro hin
    exact hnot (subset_antisymm (subset_univ _) hin)
  obtain ⟨S, hS, hmin⟩ := (univ \ D).exists_min_image card missing
  have hSm := (mem_sdiff.mp hS).2
  let O := univ.image fun g : G => shift g S
  have hO : O.card ≤ Fintype.card G := card_image_le.trans (card_univ.le)
  have hSO : S ∈ O := mem_image.mpr ⟨0, mem_univ _, shift_zero S⟩
  have hGood : Good (D ∪ O) := by
    refine ⟨?_, ?_, fun x => mem_union_left _ (hsing x), ?_⟩
    · intro A hA B hB
      rcases mem_union.mp hA with ho | ho
      · exact mem_union_left _ (hd _ ho _ hB)
      · obtain ⟨g, _, rfl⟩ := mem_image.mp ho
        by_cases hEq : B = shift g S
        · exact mem_union_right _ (hEq ▸ mem_image.mpr ⟨g, mem_univ _, rfl⟩)
        · apply mem_union_left
          by_contra hBD
          have hsmall := hmin B (mem_sdiff.mpr ⟨mem_univ _, hBD⟩)
          have hstrict : B ⊂ shift g S := Finset.ssubset_iff_subset_ne.mpr ⟨hB,hEq⟩
          have hh := card_lt_card hstrict
          rw [shift_card] at hh
          omega
    · intro g A hA
      rcases mem_union.mp hA with ho | ho
      · exact mem_union_left _ (ht _ _ ho)
      · obtain ⟨j, _, rfl⟩ := mem_image.mp ho
        exact mem_union_right _ (mem_image.mpr ⟨g+j, mem_univ _, (shift_add _ _ _).symm⟩)
    · calc
        freq (D ∪ O) 0 ≤ freq D 0 + O.card := by
          unfold freq
          rw [filter_union]
          exact (card_union_le _ _).trans
            (Nat.add_le_add_left (card_le_card (filter_subset _ _)) _)
        _ ≤ _ := by omega
  have hcard := hmax (D ∪ O) (mem_filter.mpr ⟨mem_univ _, hGood⟩)
  have hEq := eq_of_subset_of_card_le (subset_union_left : D ⊆ D ∪ O) hcard
  exact hSm (hEq.symm ▸ mem_union_right D hSO)

#print axioms near_degree_by_translation
end FranklCyclic
