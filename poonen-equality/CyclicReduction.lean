import Mathlib

namespace FranklCyclic
open Finset
variable {α : Type*} [Fintype α] [DecidableEq α]

def Closed (F : Finset (Finset α)) : Prop :=
  ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F

def freq (F : Finset (Finset α)) (x : α) : ℕ :=
  (F.filter fun A => x ∈ A).card

def coatom (i : α) : Finset α := univ.erase i

def coatoms (α : Type*) [Fintype α] [DecidableEq α] : Finset (Finset α) :=
  univ.image coatom

def forceTwins (W : Finset (α × Bool)) (A : Finset α) : Finset (α × Bool) :=
  (A ×ˢ (univ : Finset Bool)) ∪ W

omit [Fintype α] in
/-- A mask leaving one side of each twin pair visible preserves every row. -/
theorem single_mask_card (F : Finset (Finset α)) (W : Finset (α × Bool))
    (hW : ∀ x, ∃ b, (x, b) ∉ W) : (F.image (forceTwins W)).card = F.card := by
  apply card_image_of_injective
  intro A B hAB
  ext x
  obtain ⟨b, hb⟩ := hW x
  have hm : (x, b) ∈ forceTwins W A ↔ (x, b) ∈ forceTwins W B := by rw [hAB]
  simpa [forceTwins, hb] using hm

/-- A double-forced pair identifies a top row with the corresponding coatom row. -/
theorem mixed_mask_card_lt (F : Finset (Finset α)) (W : Finset (α × Bool)) (i : α)
    (ht : univ ∈ F) (hc : coatom i ∈ F) (hl : (i, false) ∈ W) (hr : (i, true) ∈ W) :
    (F.image (forceTwins W)).card < F.card := by
  have hEq : forceTwins W univ = forceTwins W (coatom i) := by
    ext ⟨x, b⟩
    by_cases hx : x = i
    · subst x
      cases b <;> simp [forceTwins, coatom, hl, hr]
    · simp [forceTwins, coatom, hx]
  apply lt_of_le_of_ne card_image_le
  intro he
  have hBad : univ = coatom i := (card_image_iff.mp he) ht hc hEq
  have hi := mem_univ i
  rw [hBad] at hi
  simp [coatom] at hi

omit [Fintype α] in
/-- Taking all joins of forcing masks keeps the union of the product layers closed. -/
theorem forced_layers_closed {ι : Type*} (F M : Finset (Finset α))
    (hF : Closed F) (hM : Closed M) (v w : ι → Finset α)
    (hv : ∃ U ∈ M, ∀ j, ∃ A ∈ F, v j = A ∪ U)
    (hw : ∃ V ∈ M, ∀ j, ∃ B ∈ F, w j = B ∪ V) :
    ∃ W ∈ M, ∀ j, ∃ C ∈ F, v j ∪ w j = C ∪ W := by
  obtain ⟨U, hU, hu⟩ := hv
  obtain ⟨V, hV, hv⟩ := hw
  refine ⟨U ∪ V, hM _ hU _ hV, fun j => ?_⟩
  obtain ⟨A, ha, hae⟩ := hu j
  obtain ⟨B, hb, hbe⟩ := hv j
  refine ⟨A ∪ B, hF _ ha _ hb, ?_⟩
  rw [hae, hbe]
  ac_rfl

theorem coatom_injective : Function.Injective (coatom : α → Finset α) := by
  intro i j h
  by_contra hij
  have hi : i ∈ coatom j := by simp [coatom, hij]
  rw [← h] at hi
  simp [coatom] at hi

theorem card_coatoms : (coatoms α).card = Fintype.card α := by
  simp [coatoms, card_image_of_injective _ coatom_injective]

theorem freq_coatoms (x : α) : freq (coatoms α) x = Fintype.card α - 1 := by
  classical
  have he : ((coatoms α).filter fun A => x ∈ A) = (univ.erase x).image coatom := by
    ext A
    simp only [mem_filter, coatoms, mem_image, mem_univ, true_and, mem_erase]
    constructor
    · rintro ⟨⟨w, rfl⟩, hw⟩
      exact ⟨w, ⟨Ne.symm ((mem_erase.mp hw).1), trivial⟩, rfl⟩
    · rintro ⟨w, ⟨hw, _⟩, rfl⟩
      exact ⟨⟨w, rfl⟩, mem_erase.mpr ⟨Ne.symm hw, mem_univ _⟩⟩
  rw [freq, he, card_image_of_injective _ coatom_injective, card_erase_of_mem (mem_univ x)]
  simp

theorem union_coatom (A : Finset α) (i : α) :
    A ∪ coatom i = if i ∈ A then univ else coatom i := by
  split_ifs with hi <;> ext x <;> by_cases hx : x = i <;> simp_all [coatom]

theorem closed_adjoin_coatoms (F : Finset (Finset α)) (hF : Closed F) (ht : univ ∈ F) :
    Closed (F ∪ coatoms α) := by
  have hc (A : Finset α) {B : Finset α} (hB : B ∈ coatoms α) :
      A ∪ B ∈ F ∪ coatoms α := by
    rcases mem_image.mp hB with ⟨i, _, rfl⟩
    rw [union_coatom]
    split_ifs
    · exact mem_union_left _ ht
    · exact mem_union_right _ (mem_image.mpr ⟨i, mem_univ _, rfl⟩)
  intro A hA B hB
  rcases mem_union.mp hB with hBo | hBc
  · rcases mem_union.mp hA with hAo | hAc
    · exact mem_union_left _ (hF _ hAo _ hBo)
    · rw [union_comm A B]
      exact hc B hAc
  · exact hc A hBc

omit [Fintype α] in
theorem freq_disjoint_union (F G : Finset (Finset α)) (hd : Disjoint F G) (x : α) :
    freq (F ∪ G) x = freq F x + freq G x := by
  unfold freq
  rw [filter_union, card_union_of_disjoint]
  exact hd.mono (filter_subset _ _) (filter_subset _ _)

/-- Padding a family missing all coatoms makes all coordinates exactly half. -/
theorem exactly_half_after_padding (F : Finset (Finset α)) (f : ℕ)
    (hd : Disjoint F (coatoms α)) (hfreq : ∀ x, freq F x = f)
    (hdef : F.card + 2 = Fintype.card α + 2 * f)
    (hn : 1 ≤ Fintype.card α) (x : α) :
    2 * freq (F ∪ coatoms α) x = (F ∪ coatoms α).card := by
  rw [freq_disjoint_union _ _ hd, hfreq, freq_coatoms, card_union_of_disjoint hd, card_coatoms]
  omega

omit [Fintype α] in
/-- Adding the empty member to an empty-free exactly-half family gives a strict deficit. -/
theorem strict_after_insert_empty (F : Finset (Finset α)) (h0 : ∅ ∉ F)
    (hfreq : ∀ x, 2 * freq F x = F.card) (x : α) :
    2 * freq (insert ∅ F) x < (insert ∅ F).card := by
  have hf : freq (insert ∅ F) x = freq F x := by
    unfold freq
    rw [filter_insert]
    simp
  rw [hf, hfreq, card_insert_of_notMem h0]
  omega

omit [Fintype α] in
theorem closed_insert_empty (F : Finset (Finset α)) (hF : Closed F) :
    Closed (insert ∅ F) := by
  intro A hA B hB
  rcases mem_insert.mp hA with rfl | a
  · simpa using hB
  rcases mem_insert.mp hB with rfl | b
  · simpa using hA
  exact mem_insert_of_mem (hF _ a _ b)

/-- Explicit inverse of the coatom correction matrix on rational deficits. -/
theorem coatom_weight_inverse (δ : α → ℚ) (hn : 2 ≤ Fintype.card α) (x : α) :
    let n : ℚ := Fintype.card α
    let c := fun i => (((∑ j, δ j) / (n - 1)) - δ i) / 2
    2 * (∑ i ∈ univ.erase x, c i) = δ x := by
  dsimp only
  let n : ℚ := Fintype.card α
  let v : ℚ := (∑ j, δ j) / (n - 1)
  change 2 * (∑ i ∈ univ.erase x, (v - δ i) / 2) = δ x
  have hn' : (1 : ℚ) < n := by
    dsimp [n]
    exact_mod_cast (show 1 < Fintype.card α by omega)
  have hv : (n - 1) * v = ∑ j, δ j := by
    dsimp [v]
    field_simp
  have hsum := sum_erase_add univ δ (mem_univ x)
  have hcard : (((univ.erase x).card : ℕ) : ℚ) = n - 1 := by
    rw [card_erase_of_mem (mem_univ x), card_univ, Nat.cast_sub (by omega : 1 ≤ Fintype.card α)]
    simp [n]
  rw [← sum_div, sum_sub_distrib, sum_const, nsmul_eq_mul, hcard]
  linarith

#print axioms closed_adjoin_coatoms
#print axioms single_mask_card
#print axioms mixed_mask_card_lt
#print axioms forced_layers_closed
#print axioms exactly_half_after_padding
#print axioms strict_after_insert_empty
#print axioms closed_insert_empty
#print axioms coatom_weight_inverse
end FranklCyclic
