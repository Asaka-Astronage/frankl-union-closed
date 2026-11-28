import LayerCounts
import MaskSupply

namespace FranklCyclic
open Finset
variable {U α : Type*} [Fintype U] [DecidableEq U] [Fintype α] [DecidableEq α]

def modeAlphabet (F : Finset (Finset α)) (W : Finset (α × Bool)) :
    Finset (Finset (α × Bool)) := F.image (forceTwins W)

def mixMask (W : U → Finset (α × Bool)) (s : Finset U) : Finset (α × Bool) := s.biUnion W

private theorem mode_injective {W : Finset (α × Bool)} (hW : ∀ x, ∃ b, (x,b) ∉ W) :
    Function.Injective (forceTwins W) := by
  intro A B he
  ext x
  obtain ⟨b, hb⟩ := hW x
  have h : (x,b) ∈ forceTwins W A ↔ (x,b) ∈ forceTwins W B := by rw [he]
  simpa [forceTwins, hb] using h

theorem mode_freq (F : Finset (Finset α)) (W : Finset (α × Bool))
    (hW : ∀ x, ∃ b, (x,b) ∉ W) (y : α × Bool) :
    freq (modeAlphabet F W) y = if y ∈ W then F.card else freq F y.1 := by
  classical
  rw [freq, modeAlphabet, filter_image, card_image_of_injective _ (mode_injective hW)]
  rcases y with ⟨x,b⟩
  split_ifs with h
  · simp [forceTwins, h]
  · simp [forceTwins, h, freq]

theorem mixed_alphabet_card_lt (F : Finset (Finset α)) (hT : univ ∈ F) (hC : coatoms α ⊆ F)
    (W : U → Finset (α × Bool))
    (hcoll : ∀ u v, u ≠ v → ∃ x, (x,false) ∈ W u ∧ (x,true) ∈ W v)
    (s : Finset U) (hs : 1 < s.card) : (modeAlphabet F (mixMask W s)).card < F.card := by
  obtain ⟨u, hu, v, hv, huv⟩ := one_lt_card.mp hs
  obtain ⟨x, hu', hv'⟩ := hcoll u v huv
  exact mixed_mask_card_lt F _ x hT (hC (mem_image.mpr ⟨x, mem_univ _, rfl⟩))
    (mem_biUnion.mpr ⟨u, hu, hu'⟩) (mem_biUnion.mpr ⟨v, hv, hv'⟩)

theorem single_alphabet_inter_lt (F : Finset (Finset α)) (h0 : ∅ ∈ F)
    (A B : Finset (α × Bool)) (hA : ∀ x, ∃ b, (x,b) ∉ A)
    (hcoll : ∃ x, (x,false) ∈ A ∧ (x,true) ∈ B) :
    (modeAlphabet F A ∩ modeAlphabet F B).card < F.card := by
  obtain ⟨x, hleft, hright⟩ := hcoll
  have hr : (x,true) ∉ A := by
    obtain ⟨b,hb⟩ := hA x
    cases b
    · exact (hb hleft).elim
    · exact hb
  have ha : A ∈ modeAlphabet F A := mem_image.mpr ⟨∅, h0, by simp [forceTwins]⟩
  have hnot : A ∉ modeAlphabet F B := by
    intro h
    obtain ⟨S, _, he⟩ := mem_image.mp h
    exact hr (he ▸ (mem_union_right _ hright : (x,true) ∈ forceTwins B S))
  rw [← single_mask_card F A hA]
  apply lt_of_le_of_ne (card_le_card inter_subset_left)
  intro he
  have eq := eq_of_subset_of_card_le (inter_subset_left : modeAlphabet F A ∩ modeAlphabet F B ⊆ _)
    he.ge
  exact hnot (mem_inter.mp (eq.symm ▸ ha)).2

theorem dominant_freq_sum (F : Finset (Finset α)) (W : U → Finset (α × Bool))
    (hsingle : ∀ u x, ∃ b, (x,b) ∉ W u) (y : α × Bool) :
    let l := (univ.filter fun u => y ∈ W u).card
    (∑ u, freq (modeAlphabet F (W u)) y) =
      l*F.card + (Fintype.card U - l)*freq F y.1 := by
  classical
  dsimp only
  simp_rw [mode_freq F _ (hsingle _) y]
  rw [sum_ite]
  simp only [sum_const, nsmul_eq_mul]
  have h := card_filter_add_card_filter_not (s := (univ : Finset U)) (fun u => y ∈ W u)
  rw [card_univ] at h
  have he : (univ.filter fun u => y ∉ W u).card =
      Fintype.card U - (univ.filter fun u => y ∈ W u).card := by omega
  rw [he]
  simp

theorem dominant_word_freq (F : Finset (Finset α)) (W : U → Finset (α × Bool))
    (hsingle : ∀ u x, ∃ b, (x,b) ∉ W u) (a b : ℕ)
    (hmodel : ∀ y : α × Bool, b*(∑ u, freq (modeAlphabet F (W u)) y) =
      a * Fintype.card U * F.card) (z : ℕ) (j : Fin (z+1)) (y : α × Bool) :
    b * (∑ u, ((repeatRows (modeAlphabet F (W u)) (z+1)).filter fun w => y ∈ w j).card) =
      a * Fintype.card U * F.card^(z+1) := by
  have he (u : U) : ((repeatRows (modeAlphabet F (W u)) (z+1)).filter fun w => y ∈ w j).card =
      freq (modeAlphabet F (W u)) y * F.card^z := by
    rw [repeatRows_event _ z j (fun A => y ∈ A)]
    rw [show (modeAlphabet F (W u)).card = F.card from single_mask_card _ _ (hsingle u)]
    rfl
  simp_rw [he]
  rw [← sum_mul, ← Nat.mul_assoc, hmodel, pow_succ]
  ring

#print axioms mixed_alphabet_card_lt
#print axioms single_alphabet_inter_lt
#print axioms dominant_word_freq
end FranklCyclic
