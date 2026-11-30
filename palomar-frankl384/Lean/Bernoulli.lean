module

public import EntropyBudget

@[expose] public section

namespace Frankl.Budget
open Real MeasureTheory ProbabilityTheory
open scoped ProbabilityTheory

variable {Ω Y : Type*} [MeasurableSpace Ω] [MeasurableSpace Y] [MeasurableSingletonClass Y]

/-- Shannon entropy of a Boolean observable, including the zero conditional measure. -/
theorem entropy_bool (X : Ω → Bool) (hX : Measurable X) (μ : Measure Ω)
    [IsZeroOrProbabilityMeasure μ] : entropy X μ = binEntropy (μ.real (X ⁻¹' {true})) := by
  rcases eq_zero_or_isProbabilityMeasure μ with rfl | hp
  · simp
  have comp : X ⁻¹' {false} = (X ⁻¹' {true})ᶜ := by
    ext ω
    cases e : X ω <;> simp [Set.mem_compl_iff, e]
  have hc : μ.real (X ⁻¹' {false}) = 1 - μ.real (X ⁻¹' {true}) := by
    rw [comp,probReal_compl_eq_one_sub (hX (.singleton true))]
  rw [entropy_eq_sum, tsum_fintype, Fintype.sum_bool, binEntropy_eq_negMulLog_add_negMulLog_one_sub]
  simp only [map_measureReal_apply hX (MeasurableSet.singleton _), hc]
  <;> ring

/-- Expand the conditional entropy used by each budget step into the expected binary entropy
of the true conditional success probability. Zero-mass histories contribute zero. -/
theorem conditional_bool (X : Ω → Bool) (H : Ω → Y) (hX : Measurable X)
    (hH : Measurable H) (μ : Measure Ω) [IsFiniteMeasure μ] [FiniteRange H] :
    condEntropy X H μ = ∑ y ∈ FiniteRange.toFinset H,
      (μ.map H).real {y} * binEntropy ((μ[|H ← y]).real (X ⁻¹' {true})) := by
  rw [condEntropy_eq_sum X H μ hH]
  apply Finset.sum_congr rfl
  intro y _
  rw [entropy_bool X hX]

end Frankl.Budget
#print axioms Frankl.Budget.conditional_bool
