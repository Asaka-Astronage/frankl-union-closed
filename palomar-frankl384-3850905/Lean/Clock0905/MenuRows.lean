module

public import Clock0905.PhysicalMenu

@[expose] public section

namespace Frankl.Clock0905
def offerIn (m : List PaidTable) (o : VerifiedOffer) : Bool :=
  m.any (fun a => a.table.agrees o.base) && o.faces.all (fun f => m.any (fun a => a.table.agrees f.alt))

theorem offerIn_sound {m : List PaidTable} {o : VerifiedOffer} (ok : offerIn m o) :
    Dominates (menuValue m) o.base ∧ ∀ f ∈ o.faces, Dominates (menuValue m) f.alt := by
  obtain ⟨b,fs⟩ := Bool.and_eq_true_iff.mp ok
  exact ⟨dominates_of_mem b,fun f mem => dominates_of_mem (List.all_eq_true.mp fs f mem)⟩
end Frankl.Clock0905
