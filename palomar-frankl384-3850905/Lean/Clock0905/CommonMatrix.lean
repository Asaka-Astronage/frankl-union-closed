module

public import Clock0905.ActualSpectral
public import Clock0905.CurveCell
public import Clock0905.ActualInside
public import Clock0905.TailData.Product

@[expose] public section

namespace Frankl.Clock0905
open Finset Real Grid Data
noncomputable section
set_option maxRecDepth 10000

def signQ (B : SignBank) (i j : Fin 233) : ℚ :=
  ((2*(10^8:ℤ)*(B[i].constant+B[j].constant)-distZ B[i].features B[j].features:ℤ):ℚ)/(2*10^16)
def spectralQ (B : SpectralBank) (i j : Fin 233) : ℚ :=
  signQ B.base i j + (47:ℚ)*(distZ B.w[i] B.w[j]:ℚ)/(200*10^16)
theorem signQ_real (B : SignBank) (len : ∀ i : Fin 233, B[i].features.length ≤ 32) (i j : Fin 233) :
    (signQ B i j:ℝ) = kernelFloor (Sign.c B) (Sign.axes B) i j := by
  have h := Sign.sign_dist _ _ (len i) (len j)
  unfold halfDist unit at h; push_cast at h
  unfold signQ kernelFloor distanceHalf Sign.c Sign.axes; push_cast; linarith only [h]

theorem spectralQ_real (B : CheckedSpectral) (i j : Fin 233) :
    (spectralQ B.val i j:ℝ) = B.val.output i j := by
  have bounds (n : Fin 233) := of_decide_eq_true (Bool.and_eq_true_iff.mp (B.property n)).1
  have h := Sign.sign_dist _ _ (bounds i).2.2.2.2 (bounds j).2.2.2.2
  unfold halfDist unit at h; push_cast at h
  unfold spectralQ SpectralBank.output SpectralBank.correction distanceHalf
  push_cast
  rw [signQ_real _ (fun n => (bounds n).2.2.2.1)]
  linarith only [h]

def penaltyQ (i j : Fin 233) : ℚ :=
  let r := gridQ (Curve.successor i)
  let u := gridQ (Curve.predecessor j)
  max 0 (1/2-u*(1-r)/(1-r*u))
def curveQ (b : Fin 123) (i j : Fin 233) : ℚ :=
  productQ i j - penaltyQ i j*((height0905 7 b i:ℚ)/10^11)^2 - penaltyQ j i*((height0905 7 b j:ℚ)/10^11)^2 -
    ((hi0905 i-lower0905 i)+(hi0905 j-lower0905 j))/2
theorem curveQ_real (b : Fin 123) (i j : Fin 233) : (curveQ b i j:ℝ) ≤ Curve.curve 7 b i j := by
  simp only [curveQ,Curve.curve,Curve.charge,Curve.height,Curve.nodePenalty,Mesh.penalty,Mesh.ratio,penaltyQ,
    Curve.high,Curve.lower,Curve.x,Rat.cast_sub,Rat.cast_add,Rat.cast_mul,Rat.cast_div,Rat.cast_pow,
    Rat.cast_natCast,Rat.cast_ofNat,Rat.cast_max,Rat.cast_zero,Rat.cast_one,gridQ_cast]
  linarith only [productFloor i j]

def finiteMixQ (i j : Fin 233) := 4309016964*signQ sign3 i j + 5951765475*signQ sign14 i j
def commonQ (b : Fin 123) (i j : Fin 233) : ℚ :=
  90002082342*curveQ b i j + 9997917658*spectralQ (spectralAt b).val i j +
    if b=Fin.last 122 then finiteMixQ i j else 0

def finiteMix (i j : Fin 233) : ℝ :=
  4309016964*kernelFloor (Sign.c sign3) (Sign.axes sign3) i j +
  5951765475*kernelFloor (Sign.c sign14) (Sign.axes sign14) i j
def commonPhysical (b : Fin 123) (i j : Fin 233) :=
  90002082342*Curve.curve 7 b i j + 9997917658*(spectralAt b).val.output i j +
    if b=Fin.last 122 then finiteMix i j else 0
theorem commonQ_real (b : Fin 123) (i j : Fin 233) : (commonQ b i j:ℝ) ≤ commonPhysical b i j := by
  have L (B : SignBank) (ok : ∀ i, signRow B i = true) (n : Fin 233) : B[n].features.length ≤ 32 :=
    (of_decide_eq_true (Bool.and_eq_true_iff.mp (ok n)).1).2.2
  have mid : (finiteMixQ i j:ℝ) = finiteMix i j := by
    simp only [finiteMixQ,finiteMix,Rat.cast_add,Rat.cast_mul,Rat.cast_ofNat,
      signQ_real _ (L _ sign3Valid),signQ_real _ (L _ sign14Valid)]
  unfold commonQ commonPhysical; split_ifs <;>
    simp only [Rat.cast_add,Rat.cast_mul,Rat.cast_ofNat,Rat.cast_zero,mid,spectralQ_real] <;>
    linarith only [curveQ_real b i j]

end
end Frankl.Clock0905
