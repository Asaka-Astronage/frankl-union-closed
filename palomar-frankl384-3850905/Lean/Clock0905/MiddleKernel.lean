module

public import Clock0905.PrefixTail
public import Clock0905.SignStep

@[expose] public section

namespace Frankl.Clock0905
open Finset History Real
noncomputable section

def finiteGain (B : SignBank) (Q : Law (Fin 233)) :=
  Q.iid (kernelFloor (Sign.c B) (Sign.axes B))

theorem finite_middle (B : SignBank) (valid : ∀ i, signRow B i = true) : MiddleValue (finiteGain B) := by
  constructor
  · intro Ω α _ _ _ p A T i fresh
    let K := readCoin p A T i
    let u := signFeature (Sign.amp B)
    let q := rate p A T i
    have ub (h) : (K h).mean gridX = q h := roundLaw_unbiased .. 
    have ⟨allowed,hn⟩ := sign_allowed _ (Sign.amp_bounds B valid)
    apply advances_kernel p A fresh (by norm_num)
    intro J ctrl
    refine ⟨1,fun h l => (K h).mean (fun n => u n l),?_,?_,?_⟩
    · simpa only [ub] using Coupling.integrated_allowed K allowed
    · intro h; simpa only [ub,one_mul] using Coupling.integrated_norm (rho:=1) (by norm_num) K gridX u
        (fun k => by simpa only [one_mul] using hn k) h
    · have h := (J.rounded K).finite_floor (J.rounded_control ctrl (by norm_num) K)
        (Sign.c B) (Sign.axes B) (fun a b => binEntropy (gridX a*gridX b+Coupling.dot u a b))
        (fun a b => by simpa only [u,signDot] using Sign.pair B valid a b)
      exact h.trans (by simpa only [ub] using J.integrated_entropy K gridX u grid_range allowed)
  · intro Y inst μ f
    let c := Sign.c B
    let v := Sign.axes B
    have e (Q : Law (Fin 233)) : finiteGain B Q = 2*Q.mean c - ∑ k, Q.variance (fun n => v n k) := by
      unfold finiteGain
      rw [← Q.product_mean,Q.product.mean_kernel,Q.product_mean,Coupling.independent_distance]
    simp only [Function.comp_def,e,Law.mean_sub,Law.mean_smul,Law.mean_sum,Law.mix_mean]
    exact sub_le_sub_left (sum_le_sum fun k _ => μ.mean_mix_variance f _) _

theorem middle_max {u v : GridValue} (a : MiddleValue u) (b : MiddleValue v) :
    MiddleValue (fun Q => max (u Q) (v Q)) := by
  constructor
  · intro Ω α _ _ _ p A T i hi
    exact advances_max _ _ (a.step p A T i hi) (b.step p A T i hi)
  · intro Y _ μ f
    exact max_le ((a.convex μ f).trans (μ.mean_mono fun k => le_max_left ..))
      ((b.convex μ f).trans (μ.mean_mono fun k => le_max_right ..))

end
end Frankl.Clock0905
