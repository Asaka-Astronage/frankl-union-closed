module

public import Clock0905.FullColumns
public import Clock0905.SpectralStep

@[expose] public section

namespace Frankl.Clock0905
open Finset History Frankl.Order Real
noncomputable section
set_option maxRecDepth 8000
set_option maxHeartbeats 1200000
variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)

def lowU := cost (independentGain (FamilyLaw.p F) (FamilyLaw.member F)) (finish G.high G.middle) G.low

theorem low_linear (c : ℚ) :
    (c:ℝ)*(2*(1229819/2000000)*cost (suffixInput F) (finish G.high G.middle) G.low - lowU F G) ≤
      cost (fun T i => newLowGain (FamilyLaw.p F) (FamilyLaw.member F) T i c) (finish G.high G.middle) G.low := by
  let P := finish G.high G.middle
  let u := independentGain (FamilyLaw.p F) (FamilyLaw.member F)
  let a := 2*(1229819/2000000:ℝ)
  have eq (L : List (Coords n)) (T : Finset (Coords n)) :
      (c:ℝ)*(a*cost (suffixInput F) T L-cost u T L) =
        cost (fun S i => (c:ℝ)*(a*suffixInput F S i-u S i)) T L := by
    induction L generalizing T with
    | nil => simp [cost]
    | cons i L ih => simp only [cost,← ih]; ring
  change (c:ℝ)*(a*cost (suffixInput F) P G.low-cost u P G.low) ≤ _
  rw [eq]
  exact cost_mono (reads_mono G.lowPath (fun _ _ _ _ _ _ => le_max_right ..))

theorem certificate_blend :
    (8530124712:ℝ)*(coefOne*(2*(1229819/2000000)*cost (suffixInput F) (finish G.high G.middle) G.low - lowU F G) -
      cost (suffixGain F) (finish G.high G.middle) G.low) ≤ 0 :=
  mul_nonpos_of_nonneg_of_nonpos (by norm_num) (sub_nonpos.mpr (low_linear F G coefOne))

abbrev CheckedSpectral := {B : SpectralBank // ∀ i, spectralRow B i = true}
def spectralPay (banks : Fin 123 → CheckedSpectral) : StagePay n :=
  fun b T i => (readLaw (FamilyLaw.p F) (FamilyLaw.member F) T i).iid (banks b).val.output

theorem spectral_columns (closed : Closed F) (failure : ∀ i, ¬Frequent (770181/2000000) F i)
    (banks : Fin 123 → CheckedSpectral) :
    (∑ b : Fin 122, (highColumn G.high b (spectralPay F banks b.castSucc) - weightedCost F G.high b 9)) +
      cost (spectralPay F banks (Fin.last 122)) G.high G.middle +
      (coefSpectral:ℝ)*(2*(1229819/2000000)*cost (suffixInput F) (finish G.high G.middle) G.low - lowU F G) ≤
      cost (fun T i => nodePay F T i (costTable 9 (Fin.last 122))) G.high G.middle +
      cost (suffixInput F) (finish G.high G.middle) G.low := by
  let l := fun T i => newLowGain (FamilyLaw.p F) (FamilyLaw.member F) T i coefSpectral
  have lo : Reads (fun T i => Advances (FamilyLaw.p F) (FamilyLaw.member F) (53/100) T i (l T i)) (finish G.high G.middle) G.low := by
    apply reads_mono G.lowPath
    intro T i _ _ fresh hw
    apply newLow_advances _ _ _ _ clockParamsSpectral clockSpectral_eq (by norm_num [FranklClipped.cutoff]) fresh _ hw
    rw [FamilyLaw.stage_mean]; exact absent_of_failure F i (failure i)
  have steps (b : Fin 123) (T : Finset (Coords n)) (i : Coords n) (fresh : i ∉ T) :
      Advances (FamilyLaw.p F) (FamilyLaw.member F) (53/100) T i (spectralPay F banks b T i) :=
    (banks b).val.step (banks b).property (FamilyLaw.p F) (FamilyLaw.member F) T i fresh
  have walk := full_columns F G (rho:=53/100) (by norm_num) (spectralPay F banks) l steps lo closed 9
  have cap := low_linear F G coefSpectral
  exact le_trans (add_le_add_right cap _) walk

end
end Frankl.Clock0905
