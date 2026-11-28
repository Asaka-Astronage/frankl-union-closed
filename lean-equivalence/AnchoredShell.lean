import CyclicReduction

namespace FranklCyclic
open Finset
variable {X I : Type*} [Fintype X] [Fintype I] [DecidableEq X] [DecidableEq I]

/-- The new row indexed by a block is the complement of the block. -/
def partitionRows (D : I → Finset X) : Finset (Finset X) :=
  univ.image fun i => (D i)ᶜ

omit [Fintype I] [DecidableEq I] in
private theorem block_comp_injective (D : I → Finset X)
    (hinh : ∀ i, (D i).Nonempty) (hpart : ∀ x, ∃! i, x ∈ D i) :
    Function.Injective (fun i => (D i)ᶜ) := by
  intro i j eq
  obtain ⟨x, hx⟩ := hinh i
  have hd : D i = D j := compl_injective eq
  exact (hpart x).unique hx (hd ▸ hx)

theorem partitionRows_card (D : I → Finset X)
    (hinh : ∀ i, (D i).Nonempty) (hpart : ∀ x, ∃! i, x ∈ D i) :
    (partitionRows D).card = Fintype.card I := by
  simp [partitionRows, card_image_of_injective _ (block_comp_injective D hinh hpart)]

theorem partitionRows_freq (D : I → Finset X)
    (hinh : ∀ i, (D i).Nonempty) (hpart : ∀ x, ∃! i, x ∈ D i) (x : X) :
    freq (partitionRows D) x + 1 = Fintype.card I := by
  obtain ⟨j, hj, hu⟩ := hpart x
  have he : ((partitionRows D).filter fun A => x ∈ A) =
      (univ.erase j).image fun i => (D i)ᶜ := by
    ext A
    simp only [mem_filter, partitionRows, mem_image, mem_univ, true_and, mem_erase,
      and_true]
    constructor
    · rintro ⟨⟨i, rfl⟩, hx⟩
      refine ⟨i, ?_, rfl⟩
      rintro rfl
      exact (mem_compl.mp hx) hj
    · rintro ⟨i, hij, rfl⟩
      exact ⟨⟨i, rfl⟩, mem_compl.mpr (fun hi => hij (hu i hi))⟩
  rw [freq, he, card_image_of_injective _ (block_comp_injective D hinh hpart)]
  simpa using card_erase_add_one (mem_univ j)

omit [Fintype I] [DecidableEq I] in
private theorem all_strict_superrows (F : Finset (Finset X)) (D : I → Finset X)
    (ht : univ ∈ F) (hs : ∀ i, (D i).card ≤ 2)
    (hfaces : ∀ i, 1 < (D i).card → ∀ x ∈ D i, coatom x ∈ F)
    (i : I) (A : Finset X) (hA : (D i)ᶜ ⊂ A) : A ∈ F := by
  have hsmall : Aᶜ ⊂ D i := by
    have := (compl_ssubset_compl (s := A) (t := (D i)ᶜ)).mpr hA
    simpa using this
  have hc := card_lt_card hsmall
  have hc' := hs i
  by_cases ha : Aᶜ = ∅
  · have he : A = univ := by simpa using congrArg (fun B : Finset X => Bᶜ) ha
    simpa [he] using ht
  · have hp : 0 < Aᶜ.card := card_pos.mpr (ne_empty_iff_nonempty.mp ha)
    obtain ⟨x,hx⟩ := card_eq_one.mp (show Aᶜ.card = 1 by omega)
    have hmem : x ∈ D i := hsmall.le (by simp [hx])
    have he : A = coatom x := by
      have h := congrArg (fun B : Finset X => Bᶜ) hx
      simpa [coatom,compl_eq_univ_sdiff,sdiff_singleton_eq_erase] using h
    rw [he]
    exact hfaces i (by omega) x hmem

/-- A partition into singletons and pairs pads a regular family to exact half.
The endpoints of every pair already have coatom rows in the old family. -/
theorem anchored_partition_shell (F : Finset (Finset X)) (D : I → Finset X) (f : ℕ)
    (hF : Closed F) (ht : univ ∈ F) (h0 : ∅ ∉ F) (hf : ∀ x, freq F x = f)
    (hinh : ∀ i, (D i).Nonempty) (hpart : ∀ x, ∃! i, x ∈ D i)
    (hs : ∀ i, (D i).card ≤ 2) (hfaces : ∀ i, 1 < (D i).card → ∀ x ∈ D i, coatom x ∈ F)
    (hdis : Disjoint F (partitionRows D)) (hx : 2 < Fintype.card X)
    (hcount : 2*f + Fintype.card I = F.card+2) :
    let H := F ∪ partitionRows D
    Closed H ∧ univ ∈ H ∧ ∅ ∉ H ∧ coatoms X ⊆ H ∧ (∀ x, 2*freq H x = H.card) := by
  let H := F ∪ partitionRows D
  have hrows (i : I) : (D i)ᶜ ∈ H :=
    mem_union_right _ (mem_image.mpr ⟨i, mem_univ _, rfl⟩)
  have hsuper (i : I) (A : Finset X) (h : (D i)ᶜ ⊆ A) : A ∈ H := by
    rcases eq_or_ssubset_of_subset h with he | hlt
    · rw [←he]; exact hrows i
    · exact mem_union_left _ (all_strict_superrows F D ht hs hfaces i A hlt)
  refine ⟨?_, mem_union_left _ ht, ?_, ?_, ?_⟩
  · intro A hA B hB
    rcases mem_union.mp hA with fa|da <;> rcases mem_union.mp hB with fb|db
    · exact mem_union_left _ (hF _ fa _ fb)
    · obtain ⟨i, _, rfl⟩ := mem_image.mp db
      exact hsuper i _ subset_union_right
    · obtain ⟨i, _, rfl⟩ := mem_image.mp da
      exact hsuper i _ subset_union_left
    · obtain ⟨i, _, rfl⟩ := mem_image.mp da
      exact hsuper i _ subset_union_left
  · intro he
    rcases mem_union.mp he with he|he
    · exact h0 he
    · obtain ⟨i, _, hi⟩ := mem_image.mp he
      have hfull : D i = univ := by
        simpa using congrArg (fun A : Finset X => Aᶜ) hi
      have hk := hs i
      rw [hfull, card_univ] at hk
      omega
  · intro C hC
    obtain ⟨x, _, rfl⟩ := mem_image.mp hC
    obtain ⟨i,hi,_⟩ := hpart x
    apply hsuper i
    intro y hy
    apply mem_erase.mpr
    exact ⟨fun h => (mem_compl.mp hy) (h ▸ hi), mem_univ _⟩
  · intro x
    rw [freq_disjoint_union _ _ hdis, hf x, card_union_of_disjoint hdis,
      partitionRows_card D hinh hpart]
    have hh := partitionRows_freq D hinh hpart x
    omega

#print axioms anchored_partition_shell
end FranklCyclic
