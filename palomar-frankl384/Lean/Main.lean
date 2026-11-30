module

public import CertificateAcceptance
public import Model

@[expose] public section

namespace Frankl
open Finset Certificate

theorem finite_base (n : ℕ) : Target (Fin n) := by
  intro F closed occupied
  by_contra! h
  obtain ⟨z,pos,mass,rows⟩ := counterexample_model F closed occupied (fun x => not_lt_of_ge (h x))
  exact Data.no_model z pos mass rows

/-- Every finite union-closed family with an inhabited member has a strictly
more than 38.4462% frequent element. -/
theorem frankl_384462 {α : Type*} [DecidableEq α] (F : Finset (Finset α))
    (closed : ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F) (occupied : ∃ A ∈ F, A.Nonempty) :
    ∃ x, (384462:ℚ)/1000000 * (F.card:ℚ) < ((F.filter (fun A => x ∈ A)).card:ℚ) :=
  target_of_fin finite_base α F closed occupied

end Frankl
#print axioms Frankl.frankl_384462
