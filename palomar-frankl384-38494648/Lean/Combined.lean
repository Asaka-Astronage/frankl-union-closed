module

public import StageBound
public import CompactStats
public import CompactData.Payments

@[expose] public section

namespace Frankl.Compact
open Reduction History GridRounding Finset Data
noncomputable section
set_option maxRecDepth 20000
set_option maxHeartbeats 800000
variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)} (D : Scene p A)

theorem floor_mass :
    (∑ b : Stage, ((stageData b).floor:ℝ)*D.classMass b) =
      -15091042*D.highMassValue+7106267*D.M.length := by
  rw [Fin.sum_univ_castSucc,show Fin.last 96=(96:Stage) by rfl]
  simp only [D.high_mass,D.mid_mass,← sum_mul,← Int.cast_sum,floorTotal,floorMiddle]
  norm_num [Scene.highMassValue]

theorem moments_cancel : (∑ b : Stage, pair D b (momentForm (stageData b).weights))=0 := by
  simp only [moment_eval]
  rw [Fin.sum_univ_castSucc,show Fin.last 96=(96:Stage) by rfl]
  simp only [D.high_mass,first_same D,second_same D,sum_add_distrib,← sum_mul,← Int.cast_sum,
    eqTotal0,eqTotal1,eqTotal2,eqMiddle.1,eqMiddle.2.1,eqMiddle.2.2,Int.cast_zero,zero_mul,zero_add]

theorem sums_affine (src : Source p A) :
    (∑ b : Stage, D.marginal b (stageData b).affine.real) ≤
      (∑ b : Stage, ((stageData b).price:ℝ)*D.prof 10 b) +
      10786498279*(D.lowE-D.gain 96-D.lowV)+234*D.highMassValue := by
  have h := book_sound D src book
  rw [bookLoss,bookPrice] at h
  simp only [allActive,pay] at h
  have cast (b : High) : (book.col b).real=(stageData b.castSucc).affine.real := by
    funext i; unfold Vec.real; rw [allPay]
  simp only [cast,middleCredit,Nat.cast_ofNat] at h
  have zero : (stageData 96).affine.real=fun _ => (0:ℝ) := by
    funext i; simp only [Vec.real,midAffine,Int.cast_zero,zero_div]
  have mid : D.marginal 96 (stageData 96).affine.real=0 := by
    simp only [zero,Scene.marginal,Law.mean_const,Mass.zero]
  rw [Fin.sum_univ_castSucc (f:=fun b => D.marginal b (stageData b).affine.real),
      Fin.sum_univ_castSucc (f:=fun b => ((stageData b).price:ℝ)*D.prof 10 b)]
  change _+D.marginal 96 (stageData 96).affine.real ≤
    (_+((stageData 96).price:ℝ)*D.prof 10 96)+_+_
  rw [mid,midPrice]
  norm_num only [Nat.cast_ofNat,add_zero]
  linarith only [h]

theorem summed_rows (verified : ∀ b : Stage, Verified axes (stageData b)) :
    -15091042*D.highMassValue+7106267*D.M.length ≤
      (curveWeight:ℝ)*(∑ b,D.curveStage 7 b)+(specWeight:ℝ)*(∑ b,D.specStage b)+
      (finiteA+finiteB+finiteC:ℝ)*D.gain 96+
      (((specWeight:ℝ)+(entropyWeight:ℝ))*(∑ b,D.nodeL b)-specWeight*(∑ b,D.prof 9 b)-
       (∑ b,((stageData b).price:ℝ)*D.prof 10 b)+(∑ b,D.marginal b (stageData b).affine.real)) := by
  have h := sum_le_sum (s:=univ) (fun b _ => stage_bound D axes (stageData b) (verified b))
  simp only [stageId,sum_add_distrib,sum_sub_distrib,← Finset.mul_sum,Finset.sum_ite_eq',
    Finset.mem_univ,if_true,moments_cancel,floor_mass,add_zero] at h
  exact h

include D in
/-- Sum the physical rows with the prescribed dual multipliers. Both sides use
the certificate's raw units (10¹¹ per normalized unit). -/
theorem weighted_bound (src : Source p A) (verified : ∀ b : Stage, Verified axes (stageData b)) :
    -15091042*D.highMassValue+7106267*D.M.length ≤
      -414369*D.normalizer+333944*D.lowE+234*D.highMassValue := by
  have sums := summed_rows D verified
  have tail := sums_affine D src
  have curve := D.mesh_curve src (k:=7) (by decide)
  have spec := D.spectralBlend src
  have blend : (Low.L1:ℝ)*(2*(61505352/10^8)*D.lowE-D.lowU) ≤ D.lowV := D.low_blend Low.L1
  have normal : (∑ b : Stage, D.nodeL b)+D.lowE = D.normalizer := rfl
  simp only [sum_sub_distrib,sum_add_distrib] at spec
  have cw := mul_le_mul_of_nonneg_left curve (show (0:ℝ)≤curveWeight by norm_num [curveWeight])
  have sw := mul_le_mul_of_nonneg_left spec (show (0:ℝ)≤specWeight by norm_num [specWeight])
  have bw := mul_le_mul_of_nonneg_left blend (show (0:ℝ)≤blendWeight by norm_num [blendWeight])
  have total := add_le_add (add_le_add (add_le_add (add_le_add sums tail) cw) sw) bw
  norm_num only [curveWeight,specWeight,blendWeight,finiteA,finiteB,finiteC,entropyWeight,
    Low.L1,Low.L53,Rat.cast_div,Rat.cast_ofNat,Nat.cast_ofNat,Int.cast_neg,Int.cast_ofNat] at total
  linarith only [total,normal,D.gain_nonneg 96,D.lowV_nonneg,D.lowU_nonneg,D.lowE_nonneg]

include D in
/-- Even after rounding both parts of the dual columns down to whole units,
the signed certificate gap is at least 282 / 10¹¹ times the normalizer. -/
theorem residual_floor :
    282*D.normalizer ≤ -15091042*D.highMassValue+7106267*D.M.length+
      414369*D.normalizer-333944*D.lowE-234*D.highMassValue := by
  have high : 0≤D.highMassValue := by unfold Scene.highMassValue; positivity
  linarith only [D.norm_floor,high,Nat.cast_nonneg (α:=ℝ) D.M.length,D.lowE_nonneg]

include D in
/-- Eliminate the 33,810 weighted rows on an unnormalized scene. -/
theorem excludes (src : Source p A) (verified : ∀ b : Stage, Verified axes (stageData b)) : False := by
  linarith only [weighted_bound D src verified,residual_floor D,D.norm_positive src]
end
end Frankl.Compact
#print axioms Frankl.Compact.weighted_bound
#print axioms Frankl.Compact.residual_floor
#print axioms Frankl.Compact.excludes
