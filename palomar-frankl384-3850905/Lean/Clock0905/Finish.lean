module

public import Clock0905.Discharge
public import Clock0905.TailData.PartsValid
public import Clock0905.TailData.PartSums
public import Clock0905.TailData.Floors

@[expose] public section

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data NodeBook
noncomputable section
set_option maxRecDepth 8000

theorem finite_3850905 (n : ℕ) : FamilyBound (770181/2000000) (Fin (n+1)) :=
  finite_from_books n fun F _ G => combine_batches (m := 31) F G (fun k => partLists[k]) (fun k b => partTables[k][b])
    coverParts allPartsValid partSums
end
end Frankl.Clock0905

namespace Frankl
theorem frankl_3850905 {α : Type*} [DecidableEq α] (F : Finset (Finset α))
    (closed : ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F) (occupied : ∃ A ∈ F, A.Nonempty) :
    ∃ x, (770181:ℚ)/2000000 * (F.card:ℚ) < ((F.filter (fun A => x ∈ A)).card:ℚ) :=
  Clock0905.bound_of_succ Clock0905.finite_3850905 α F closed occupied
end Frankl
#print axioms Frankl.frankl_3850905
