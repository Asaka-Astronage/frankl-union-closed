module

public import Clock0905.LiftTable
public import Clock0905.RoundedRows
public import GridKernel

@[expose] public section

namespace Clock0905Private.LiftGrid
end Clock0905Private.LiftGrid
open Clock0905Private.LiftGrid

namespace Frankl.Clock0905
open Real Finset
noncomputable section

def gridQ (i : Fin 233) : ℚ := (grid0905[i]:ℚ)/100000000

theorem gridQ_cast (i : Fin 233) : (gridQ i : ℝ) = gridX i := by
  simp [gridQ,gridX]

theorem _root_.Clock0905Private.LiftGrid.last_node : grid0905[Fin.last 232] = 100000000 := by decide +kernel

theorem _root_.Clock0905Private.LiftGrid.gridQ_unit (i : Fin 233) : gridQ i ∈ Set.Icc (0:ℚ) 1 := by
  unfold gridQ
  constructor
  · positivity
  · apply (div_le_one (by norm_num)).mpr
    have e : grid0905[i] ≤ grid0905[Fin.last 232] := by
      have h := grid_strict.monotone (Fin.le_last i)
      unfold gridX at h
      exact_mod_cast (div_le_div_iff_of_pos_right (by norm_num : (0:ℝ)<100000000)).mp h
    rw [last_node] at e
    exact_mod_cast e

/-- Evaluate the 233-node common cap table with the proved FastLog interval, then
round down to the certificate scale. -/
def entropyRow (i j : Fin 233) : ℤ :=
  ⌊(2*10^10:ℚ) * (Grid.hBounds (gridQ i * gridQ j)).1⌋

theorem entropyRow_sound (i j : Fin 233) :
    (entropyRow i j : ℝ) ≤ 2*(10^10:ℝ)*binEntropy (gridX i*gridX j) := by
  have R := gridQ_unit i
  have T := gridQ_unit j
  have h := (Grid.hBounds_sound (mul_nonneg R.1 T.1)
    ((mul_le_mul_of_nonneg_left T.2 R.1).trans (by simpa using R.2))).1
  rw [Rat.cast_mul,gridQ_cast,gridQ_cast] at h
  have a : (entropyRow i j:ℚ) ≤ (2*10^10:ℚ)*(Grid.hBounds (gridQ i*gridQ j)).1 := Int.floor_le _
  have b := (Rat.cast_le (K:=ℝ)).mpr a
  push_cast at b
  exact b.trans (mul_le_mul_of_nonneg_left h (by norm_num))

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.entropyRow_sound
