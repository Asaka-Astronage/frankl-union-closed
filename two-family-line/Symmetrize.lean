import TwoFamilyLine

open Finset

namespace TwoFamilyLine

universe u
variable {X : Type u} [DecidableEq X]

def box (A B : Family X) : Family (X ⊕ X) :=
  (A.product B).map ⟨fun p => p.1.disjSum p.2, by
    intro p q hpq
    rcases p with ⟨a,b⟩
    rcases q with ⟨c,d⟩
    exact Prod.ext (disjSum_inj.mp hpq).1 (disjSum_inj.mp hpq).2⟩

omit [DecidableEq X] in
theorem mem_box {A B : Family X} {U : Finset (X ⊕ X)} :
    U ∈ box A B ↔ ∃ S ∈ A, ∃ T ∈ B, S.disjSum T = U := by
  constructor
  · intro h
    rcases mem_map.mp h with ⟨⟨S,T⟩, hST, he⟩
    exact ⟨S,(mem_product.mp hST).1,T,(mem_product.mp hST).2,he⟩
  · rintro ⟨S,hS,T,hT,rfl⟩
    exact mem_map.mpr ⟨(S,T),mem_product.mpr ⟨hS,hT⟩,rfl⟩

omit [DecidableEq X] in
theorem box_card (A B : Family X) : (box A B).card = A.card * B.card := by
  simp [box]

theorem box_union_coord (S T U V : Finset X) :
    S.disjSum T ∪ U.disjSum V = (S ∪ U).disjSum (T ∪ V) := by
  ext z
  cases z <;> simp

theorem box_closed {A B : Family X} (hA : Closed A) (hB : Closed B) :
    Closed (box A B) := by
  intro R Q hR hQ
  rcases mem_box.mp hR with ⟨S,hS,T,hT,rfl⟩
  rcases mem_box.mp hQ with ⟨U,hU,V,hV,rfl⟩
  exact mem_box.mpr ⟨S ∪ U,hA hS hU,T ∪ V,hB hT hV,(box_union_coord ..).symm⟩

theorem box_crossUnion (A B C D : Family X) :
    crossUnion (box A B) (box C D) = box (crossUnion A C) (crossUnion B D) := by
  ext R
  constructor
  · intro h
    rcases mem_crossUnion.mp h with ⟨P,hP,Q,hQ,rfl⟩
    rcases mem_box.mp hP with ⟨S,hS,T,hT,rfl⟩
    rcases mem_box.mp hQ with ⟨U,hU,V,hV,rfl⟩
    exact mem_box.mpr ⟨S ∪ U,mem_crossUnion.mpr ⟨S,hS,U,hU,rfl⟩,
      T ∪ V,mem_crossUnion.mpr ⟨T,hT,V,hV,rfl⟩,(box_union_coord ..).symm⟩
  · intro h
    rcases mem_box.mp h with ⟨P,hP,Q,hQ,rfl⟩
    rcases mem_crossUnion.mp hP with ⟨S,hS,U,hU,rfl⟩
    rcases mem_crossUnion.mp hQ with ⟨T,hT,V,hV,rfl⟩
    exact mem_crossUnion.mpr ⟨S.disjSum T,mem_box.mpr ⟨S,hS,T,hT,rfl⟩,
      U.disjSum V,mem_box.mpr ⟨U,hU,V,hV,rfl⟩,box_union_coord ..⟩

theorem crossUnion_comm (A B : Family X) : crossUnion A B = crossUnion B A := by
  ext R
  simp only [mem_crossUnion]
  exact ⟨fun ⟨S,hS,T,hT,h⟩ => ⟨T,hT,S,hS,(union_comm _ _).trans h⟩,
    fun ⟨T,hT,S,hS,h⟩ => ⟨S,hS,T,hT,(union_comm _ _).trans h⟩⟩

theorem filter_box_left (A B : Family X) (x : X) :
    ((box A B).filter fun R => Sum.inl x ∈ R) = box (A.filter fun S => x ∈ S) B := by
  ext R
  constructor
  · intro hr
    rcases mem_filter.mp hr with ⟨hR,hx⟩
    rcases mem_box.mp hR with ⟨S,hS,T,hT,rfl⟩
    exact mem_box.mpr ⟨S,mem_filter.mpr ⟨hS,inl_mem_disjSum.mp hx⟩,T,hT,rfl⟩
  · intro h
    rcases mem_box.mp h with ⟨S,hS,T,hT,rfl⟩
    exact mem_filter.mpr ⟨mem_box.mpr ⟨S,(mem_filter.mp hS).1,T,hT,rfl⟩,
      inl_mem_disjSum.mpr (mem_filter.mp hS).2⟩

theorem filter_box_right (A B : Family X) (x : X) :
    ((box A B).filter fun R => Sum.inr x ∈ R) = box A (B.filter fun S => x ∈ S) := by
  ext R
  constructor
  · intro hr
    rcases mem_filter.mp hr with ⟨hR,hx⟩
    rcases mem_box.mp hR with ⟨S,hS,T,hT,rfl⟩
    exact mem_box.mpr ⟨S,hS,T,mem_filter.mpr ⟨hT,inr_mem_disjSum.mp hx⟩,rfl⟩
  · intro h
    rcases mem_box.mp h with ⟨S,hS,T,hT,rfl⟩
    exact mem_filter.mpr ⟨mem_box.mpr ⟨S,hS,T,(mem_filter.mp hT).1,rfl⟩,
      inr_mem_disjSum.mpr (mem_filter.mp hT).2⟩

theorem frequency_box_left (A B : Family X) (hn : B.Nonempty) (x : X) :
    frequency (box A B) (Sum.inl x) = frequency A x := by
  have hb : (B.card : ℝ) ≠ 0 := by exact_mod_cast hn.card_ne_zero
  unfold frequency
  rw [filter_box_left, box_card, box_card]
  push_cast
  exact mul_div_mul_right _ _ hb

theorem frequency_box_right (A B : Family X) (hn : A.Nonempty) (x : X) :
    frequency (box A B) (Sum.inr x) = frequency B x := by
  have ha : (A.card : ℝ) ≠ 0 := by exact_mod_cast hn.card_ne_zero
  unfold frequency
  rw [filter_box_right, box_card, box_card]
  push_cast
  exact mul_div_mul_left _ _ ha

theorem growth_boxes (A B : Family X) (ha : A.Nonempty) (hb : B.Nonempty) :
    growth (box A B) (box B A) = growth A B := by
  have hn : (crossUnion A B).Nonempty := by
    obtain ⟨S,hS⟩ := ha
    obtain ⟨T,hT⟩ := hb
    exact ⟨S ∪ T,mem_crossUnion.mpr ⟨S,hS,T,hT,rfl⟩⟩
  have hsa : (A.card : ℝ) ≠ 0 := by exact_mod_cast ha.card_ne_zero
  have hsb : (B.card : ℝ) ≠ 0 := by exact_mod_cast hb.card_ne_zero
  have hsd : ((crossUnion A B).card : ℝ) ≠ 0 := by exact_mod_cast hn.card_ne_zero
  unfold growth
  rw [box_crossUnion, crossUnion_comm B A, box_card, box_card, box_card]
  push_cast
  rw [Real.log_mul hsd hsd, Real.log_mul hsa hsb, Real.log_mul hsb hsa]
  rw [show 2 * (Real.log ↑(#(crossUnion A B)) + Real.log ↑(#(crossUnion A B))) =
    (2 * Real.log ↑(#(crossUnion A B))) * 2 by ring,
    show Real.log ↑(#A) + Real.log ↑(#B) + (Real.log ↑(#B) + Real.log ↑(#A)) =
      (Real.log ↑(#A) + Real.log ↑(#B)) * 2 by ring]
  exact mul_div_mul_right _ _ (by norm_num)

def EqualSizeLineConjecture : Prop :=
  ∀ (X : Type u) [Fintype X] [DecidableEq X] (A B : Family X),
    Closed A → Closed B → 2 ≤ A.card → 2 ≤ B.card → A.card = B.card →
      ∃ x : X, 2 * (frequency A x + frequency B x) + growth A B ≥ 3

theorem line_of_equal_size (h : EqualSizeLineConjecture.{u}) : LineConjecture.{u} := by
  intro X _ _ A B hA hB ha hb
  have hna := card_pos.mp (show 0 < A.card by omega)
  have hnb := card_pos.mp (show 0 < B.card by omega)
  obtain ⟨x,hx⟩ := h (X ⊕ X) (box A B) (box B A) (box_closed hA hB)
    (box_closed hB hA) (by rw [box_card]; nlinarith) (by rw [box_card]; nlinarith)
    (by rw [box_card,box_card,mul_comm])
  rw [growth_boxes A B hna hnb] at hx
  cases x with
  | inl x =>
      rw [frequency_box_left A B hnb, frequency_box_left B A hna] at hx
      exact ⟨x,hx⟩
  | inr x =>
      rw [frequency_box_right A B hna, frequency_box_right B A hnb] at hx
      exact ⟨x, by linarith⟩

theorem line_iff_equal_size : LineConjecture.{u} ↔ EqualSizeLineConjecture.{u} :=
  ⟨fun h X _ _ A B hA hB ha hb _ => h X A B hA hB ha hb, line_of_equal_size⟩

#print axioms line_iff_equal_size

end TwoFamilyLine
