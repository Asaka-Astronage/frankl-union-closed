module

public import ScalarCentral
public import ScalarEnds

@[expose] public section

namespace Frankl.Scalar

theorem scalar_at {x : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) : ScalarAt x := by
  by_cases left : x ≤ 1/1000000
  · exact left_end hx.1 left
  by_cases right : 999999/1000000 ≤ x
  · exact right_end right hx.2
  apply central x
  · push_cast; exact le_of_not_ge left
  · push_cast; exact le_of_not_ge right

end Frankl.Scalar
#print axioms Frankl.Scalar.scalar_at
