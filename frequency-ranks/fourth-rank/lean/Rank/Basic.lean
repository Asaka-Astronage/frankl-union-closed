import Mathlib

namespace NagelRank
open Finset
variable {α : Type*} [DecidableEq α]

abbrev Family (α : Type*) := Finset (Finset α)
def support (F : Family α) := F.biUnion id
def degree (F : Family α) (x : α) := (F.filter (x ∈ ·)).card
def Closed (F : Family α) := ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F
def Separates (F : Family α) := ∀ x ∈ support F, ∀ y ∈ support F,
  (∀ A ∈ F, (x ∈ A ↔ y ∈ A)) → x = y
/-- Largest integer reached by the degrees of at least four support points. -/
def fourth (F : Family α) : ℕ :=
  ((range (F.card + 1)).filter (fun k => 4 ≤ ((support F).filter (k ≤ degree F ·)).card)).sup id

end NagelRank
