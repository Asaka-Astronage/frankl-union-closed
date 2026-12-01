module

public import Clock0905.Finish

public section
namespace FranklFrequency

theorem union_closed_3850905 {α : Type*} [DecidableEq α] (F : Finset (Finset α))
    (closed : ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F)
    (occupied : ∃ A ∈ F, A.Nonempty) :
    ∃ x, (770181 : ℚ) / 2000000 * (F.card : ℚ) <
      ((F.filter (fun A => x ∈ A)).card : ℚ) := by
  exact Frankl.frankl_3850905 F closed occupied

theorem union_closed_38494648 {α : Type*} [DecidableEq α] (F : Finset (Finset α))
    (closed : ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F)
    (occupied : ∃ A ∈ F, A.Nonempty) :
    ∃ x, (38494648 : ℚ) / 100000000 * (F.card : ℚ) <
      ((F.filter (fun A => x ∈ A)).card : ℚ) := by
  obtain ⟨x, hx⟩ := union_closed_3850905 F closed occupied
  exact ⟨x, lt_of_le_of_lt (mul_le_mul_of_nonneg_right
    (show (38494648 : ℚ) / 100000000 ≤ (770181 : ℚ) / 2000000 by norm_num)
    (Nat.cast_nonneg F.card)) hx⟩

theorem union_closed_38447358 {α : Type*} [DecidableEq α] (F : Finset (Finset α))
    (closed : ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F)
    (occupied : ∃ A ∈ F, A.Nonempty) :
    ∃ x, (38447358 : ℚ) / 100000000 * (F.card : ℚ) <
      ((F.filter (fun A => x ∈ A)).card : ℚ) := by
  obtain ⟨x, hx⟩ := union_closed_3850905 F closed occupied
  exact ⟨x, lt_of_le_of_lt (mul_le_mul_of_nonneg_right
    (show (38447358 : ℚ) / 100000000 ≤ (770181 : ℚ) / 2000000 by norm_num)
    (Nat.cast_nonneg F.card)) hx⟩

theorem union_closed_384462 {α : Type*} [DecidableEq α] (F : Finset (Finset α))
    (closed : ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F)
    (occupied : ∃ A ∈ F, A.Nonempty) :
    ∃ x, (384462 : ℚ) / 1000000 * (F.card : ℚ) <
      ((F.filter (fun A => x ∈ A)).card : ℚ) := by
  obtain ⟨x, hx⟩ := union_closed_3850905 F closed occupied
  exact ⟨x, lt_of_le_of_lt (mul_le_mul_of_nonneg_right
    (show (384462 : ℚ) / 1000000 ≤ (770181 : ℚ) / 2000000 by norm_num)
    (Nat.cast_nonneg F.card)) hx⟩

end FranklFrequency

#print axioms FranklFrequency.union_closed_3850905
#print axioms FranklFrequency.union_closed_38494648
#print axioms FranklFrequency.union_closed_38447358
#print axioms FranklFrequency.union_closed_384462
