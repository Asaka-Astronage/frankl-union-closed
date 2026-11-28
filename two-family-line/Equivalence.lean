import Symmetrize
import TwoFamilyForward

namespace TwoFamilyLine

/-- Frankl's conjecture is equivalent to the two-family inequality `4λ + R ≥ 3`
for all finite union-closed pairs with at least two members in each family. -/
theorem frankl_iff_two_family_line : FranklConjecture.{u} ↔ LineConjecture.{u} := by
  refine ⟨?_, frankl_of_line⟩
  intro hFrankl
  apply line_of_equal_size
  intro X _ _ A B hA hB hSizeA _ hEqual
  exact TwoFamilyForward.equalSizeLine_of_frankl hFrankl X A B hA hB hSizeA hEqual

#print axioms frankl_iff_two_family_line

end TwoFamilyLine
