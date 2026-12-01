module

public import Clock0905.ChargeBook
public import Clock0905.LowFloor
public import Clock0905.IntegrateFloor

@[expose] public section

namespace Clock0905Private.CoreBook
end Clock0905Private.CoreBook
open Clock0905Private.CoreBook

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data NodeBook
noncomputable section
set_option maxRecDepth 6500
variable (K : RoundingBank)
def baseBook : NodeBook := all (fun b : Fin 123 => add
  (upper b (8*weightNum b*90002082342) K.entropy)
  (upper b (8*weightNum b*9997917658) (K.mesh 9 b)))

variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)
def curveTotal := ∑ b, weight b*paired F G b (fun p => Curve.curve 7 b p.1 p.2)
def spectrumTotal := ∑ b, weight b*paired F G b (fun p => (spectralAt b).val.output p.1 p.2)
def lowerTotal := ∑ b, weight b*expectation F G b lower0905
def meshTotal := ∑ b, weight b*expectation F G b (costTable 9 b)
def signTotal (B : SignBank) := cost (midPay F (finiteGain B)) G.high G.middle

theorem _root_.Clock0905Private.CoreBook.curve_paid (closed : Closed F) :
    (90002082342:ℝ)*(curveTotal F G - lowerTotal F G + lowU F G - lowInput F G) ≤ 0 := by
  have h := certificate_meshUcurve F G closed
  unfold normalizer at h
  rw [rawTotal_stage,rawTotal_stage] at h
  change (90002082342:ℝ)*((curveTotal F G + lowU F G)-(lowerTotal F G +lowInput F G)) ≤ 0 at h
  linarith only [h]

theorem _root_.Clock0905Private.CoreBook.high_pay (b : Fin 122) (f : Finset (Coords n) → Coords n → ℝ) :
    highColumn G.high b f = weight b.castSucc * contexts F G b.castSucc (fun c => f c.1 c.2) := by
  change highColumn G.high b f = weight b.castSucc * stageValue F G b.castSucc f
  simp only [highColumn,weight,Fin.lastCases_castSucc,stageValue,columnWeight]; ring

theorem _root_.Clock0905Private.CoreBook.spectrum_sum :
    (∑ b : Fin 122, highColumn G.high b (spectralPay F spectralAt b.castSucc)) +
      cost (spectralPay F spectralAt (Fin.last 122)) G.high G.middle = spectrumTotal F G := by
  unfold spectrumTotal; conv_rhs => rw [Fin.sum_univ_castSucc]
  simp only [high_pay,weight,Fin.lastCases_last,one_mul]; rfl

theorem _root_.Clock0905Private.CoreBook.mesh_sum : (∑ b : Fin 122, weightedCost F G.high b 9) + midMesh F G 9 = meshTotal F G := by
  unfold meshTotal; conv_rhs => rw [Fin.sum_univ_castSucc]
  simp only [pay_high,pay_mid,weight,Fin.lastCases_last,Fin.lastCases_castSucc,one_mul,weightedCost,midMesh]

theorem _root_.Clock0905Private.CoreBook.spec_paid (closed : Closed F) (fail : ∀ i, ¬Frequent (770181/2000000) F i) :
    (9997917658:ℝ)*(spectrumTotal F G-meshTotal F G +
      (coefSpectral:ℝ)*(2*(1229819/2000000)*lowInput F G-lowU F G)-lowInput F G) ≤ 0 := by
  have h := certificate_spectralBlend F G closed fail
  rw [sum_sub_distrib] at h
  rw [← spectrum_sum,← mesh_sum]; unfold midMesh lowInput
  linarith only [h]

theorem _root_.Clock0905Private.CoreBook.common_sum : (∑ b, commonAmount F G b) =
    90002082342*curveTotal F G + 9997917658*spectrumTotal F G +
    4309016964*signTotal F G sign3 + 5951765475*signTotal F G sign14 := by
  let u (b : Fin 123) := paired F G b (fun p => Curve.curve 7 b p.1 p.2)
  let v (b : Fin 123) := paired F G b (fun p => (spectralAt b).val.output p.1 p.2)
  let m : Fin 123 := Fin.last 122
  let t := 4309016964*signTotal F G sign3 + 5951765475*signTotal F G sign14
  have terms (b : Fin 123) : commonAmount F G b =
      90002082342*(weight b*u b)+9997917658*(weight b*v b)+(if b=m then t else 0) := by
    unfold commonAmount commonPhysical; by_cases eq : b=m
    · subst b
      simp only [m,eq_self,ite_true,Mass.add,Mass.scale,weight,Fin.lastCases_last,one_mul,finiteMix]
      change 90002082342*u m+9997917658*v m+(4309016964*signTotal F G sign3+5951765475*signTotal F G sign14)=_
      ring
    · simp only [m] at eq; simp only [eq,ite_false,add_zero,Mass.add,Mass.scale]
      change _ = 90002082342*(weight b*u b)+9997917658*(weight b*v b)+(if b=m then t else 0)
      rw [if_neg eq]; dsimp only [u,v]; ring
  simp only [terms,sum_add_distrib,← mul_sum,sum_ite_eq',mem_univ,ite_true]
  dsimp only [u,v,t,curveTotal,spectrumTotal]; ring

theorem _root_.Clock0905Private.CoreBook.weight_all (b : Fin 123) : (weightNum b:ℝ) = 768*weight b := by
  induction b using Fin.lastCases with
  | last => simp only [weight,weightNum,Fin.lastCases_last]; norm_num
  | cast b => simpa only [weight,Fin.lastCases_castSucc] using natWeight b

theorem _root_.Clock0905Private.CoreBook.taps_paid : amount F G (baseBook K) ≤ -90002082342*lowerTotal F G-9997917658*meshTotal F G := by
  have one (b : Fin 123) : amount F G (add (upper b (8*weightNum b*90002082342) K.entropy)
      (upper b (8*weightNum b*9997917658) (K.mesh 9 b))) ≤
      -90002082342*(weight b*expectation F G b lower0905) + -9997917658*(weight b*expectation F G b (costTable 9 b)) := by
    have a := amount_upper F G b (8*weightNum b*90002082342) K.entropy
    have c := amount_upper F G b (8*weightNum b*9997917658) (K.mesh 9 b)
    push_cast at a c; rw [weight_all] at a c; rw [amount_add]; linarith only [a,c]
  have h := sum_le_sum (s:=univ) (fun b _ => one b)
  simp only [sum_add_distrib,← mul_sum] at h
  unfold baseBook; rw [amount_all]; linarith only [show _ ≤ -90002082342*lowerTotal F G + -9997917658*meshTotal F G from h]

theorem base_paid (closed : Closed F) (fail : ∀ i, ¬Frequent (770181/2000000) F i) :
    (∑ b, commonAmount F G b) + amount F G (baseBook K) +
      scalar (lowInput F G) (lowU F G) (lowTotal F G) -
      (budgetPrice:ℝ)*(midGain F G+lowTotal F G-lowInput F G)+(adaptivePrice:ℝ)*lowInput F G ≤ 0 := by
  have h₁ := certificate_finiteG F G 0
  have h₂ := certificate_finiteG F G 1
  change 4309016964*(signTotal F G sign3-midGain F G) ≤ 0 at h₁
  change 5951765475*(signTotal F G sign14-midGain F G) ≤ 0 at h₂
  have h₃ := certificate_blend F G
  change 8530124712*((coefOne:ℝ)*(2*(1229819/2000000)*lowInput F G-lowU F G)-lowTotal F G) ≤ 0 at h₃
  rw [common_sum]; unfold scalar; rw [budget_price]; push_cast
  linarith only [h₁,h₂,h₃,curve_paid F G closed,spec_paid F G closed fail,taps_paid K F G]
end
end Frankl.Clock0905
