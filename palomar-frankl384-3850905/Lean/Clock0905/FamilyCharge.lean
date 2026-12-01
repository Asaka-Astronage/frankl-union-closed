module

public import Clock0905.AdaptiveCharge
public import FamilyLaw

@[expose] public section

namespace Frankl.Clock0905
open Finset Real
noncomputable section

variable {α : Type*} [Fintype α] [LinearOrder α]

def readTrace (F : Finset (Finset α)) (R : Finset α) (A : ↥F) : ↥(projection F R) :=
  ⟨A.val ∩ R, mem_image.mpr ⟨A.val,A.property,rfl⟩⟩

/-- The right-hand side is the actual mean remaining fiber entropy of the uniform family.
The fixed coordinate order on R determines the decoding prefixes. -/
theorem family_charge (F : Finset (Finset α)) (closed : Closed F) [Nonempty ↥F]
    (R : Finset α) (B : α → ℝ) (hB : ∀ i, B i ∈ Set.Ico (0:ℝ) 1) :
    let u := Law.uniform ↥F
    let f := readTrace F R
    let p := u.map f
    ∑ i ∈ R, ((p.map (past i)).mean (fun h => phi (B i) (posterior p i h))
      - p.mean (forcedBit i)*log (1+B i)) ≤ p.mean (fun h => (u.given f h).entropy) := by
  dsimp only
  let u := Law.uniform ↥F
  let f := readTrace F R
  let p := u.map f
  have sub : ∀ A ∈ projection F R, A ⊆ R := by
    intro A ha; obtain ⟨C,_,rfl⟩ := mem_image.mp ha
    exact inter_subset_right
  have h := capped_projection _ (projection_closed closed R) R sub p B hB
  have pos : 0 < ((projection F R).card : ℝ) := by
    obtain ⟨A,ha⟩ := Finset.nonempty_coe_sort.mp (inferInstance : Nonempty ↥F)
    exact_mod_cast card_pos.mpr (show (projection F R).Nonempty from ⟨_,mem_image_of_mem _ ha⟩)
  have bound := log_le_log pos (Nat.cast_le.mpr (card_image_le (s := F) (f := fun A => A ∩ R)))
  have dis := u.entropy_disintegration f
  change u.entropy = p.entropy + _ at dis
  have uni : u.entropy = log F.card := by simpa [u] using Law.entropy_uniform ↥F
  change _ ≤ p.mean _
  linarith only [h,dis,uni,bound]

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.family_charge
