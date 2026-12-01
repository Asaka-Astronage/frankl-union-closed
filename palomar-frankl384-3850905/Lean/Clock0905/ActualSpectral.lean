module

public import Clock0905.SpectralColumns
public import Clock0905.TailData.Spectral

@[expose] public section

namespace Frankl.Clock0905
open Finset History Frankl.Order Data
noncomputable section
set_option maxRecDepth 8000
variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)

/-- The priced mesh row after cancelling its common weighted lower-entropy term
on the left and in the entropy normalizer. -/
theorem certificate_spectralBlend (closed : Closed F) (failure : ∀ i, ¬Frequent (770181/2000000) F i) :
    (9997917658:ℝ)*((∑ b : Fin 122, (highColumn G.high b (spectralPay F spectralAt b.castSucc) - weightedCost F G.high b 9)) +
      cost (spectralPay F spectralAt (Fin.last 122)) G.high G.middle +
      (coefSpectral:ℝ)*(2*(1229819/2000000)*cost (suffixInput F) (finish G.high G.middle) G.low - lowU F G) -
      (cost (fun T i => nodePay F T i (costTable 9 (Fin.last 122))) G.high G.middle +
       cost (suffixInput F) (finish G.high G.middle) G.low)) ≤ 0 :=
  mul_nonpos_of_nonneg_of_nonpos (by norm_num) (sub_nonpos.mpr (spectral_columns F G closed failure spectralAt))

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.certificate_spectralBlend
