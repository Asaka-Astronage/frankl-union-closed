module

public import Main

public section
namespace FranklFrequency

/-- Some element occurs in strictly more than 38.4462% of a finite union-closed
family with at least one nonempty member. -/
theorem union_closed_384462 {α : Type*} [DecidableEq α] (F : Finset (Finset α))
    (closed : ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F)
    (occupied : ∃ A ∈ F, A.Nonempty) :
    ∃ x, (384462 : ℚ) / 1000000 * (F.card : ℚ) <
      ((F.filter (fun A => x ∈ A)).card : ℚ) := by
  exact Frankl.frankl_384462 F closed occupied

end FranklFrequency

#print axioms FranklFrequency.union_closed_384462
