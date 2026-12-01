import ThirdRank.Weights
import ThirdRank.Mixture

namespace NagelRank.Three
open Frankl Real Finset ThirdTable
noncomputable section
variable {X : Type*} [Fintype X] [DecidableEq X] {c : Certificate}

theorem mixed_growth (p : Law X) (op : X → X → X) (h : Checked c)
    (g : ∀ hr, (c.ell:ℝ)*(pad p c.r hr).entropy ≤
      (unionLaw (pad p c.r hr) (liftUnion op)).entropy) :
    ∃ hu : (c.u:ℝ) ∈ Set.Icc (0:ℝ) 1,
      (c.A:ℝ)*p.entropy ≤ gap c+(blend p (unionLaw p op) c.u hu).entropy := by
  obtain ⟨r0,r1,_,_,u0,u1⟩ := real_params h
  have hr : (c.r:ℝ) ∈ Set.Icc (0:ℝ) 1 := ⟨r0.le,r1.le⟩
  have positive : 0 < 1-(c.r:ℝ)*c.r := by nlinarith [mul_pos r0 (sub_pos.mpr r1)]
  have hs : (c.r:ℝ)*c.r ∈ Set.Icc (0:ℝ) 1 := ⟨mul_nonneg r0.le r0.le,by linarith⟩
  have hu : (c.u:ℝ) ∈ Set.Icc (0:ℝ) 1 := ⟨u0,u1⟩
  refine ⟨hu,?_⟩
  have idU : (1+(c.r:ℝ))*(c.u:ℝ)=2*c.r := by
    simp only [Certificate.u,Rat.cast_div,Rat.cast_mul,Rat.cast_ofNat,Rat.cast_add,Rat.cast_one]
    field_simp
  have idA : (1+(c.r:ℝ))*(c.A:ℝ)=c.ell := by
    simp only [Certificate.A,Rat.cast_div,Rat.cast_add,Rat.cast_one]
    field_simp
  have z := g hr
  rw [pad_union _ _ hr hs hu idU,pad_entropy,pad_entropy] at z
  apply (mul_le_mul_iff_of_pos_left positive).mp
  have gg := div_mul_cancel₀ (binEntropy ((c.r:ℝ)*c.r)-(c.ell:ℝ)*binEntropy c.r) positive.ne'
  change gap c * _ = _ at gg
  linear_combination z + (1-(c.r:ℝ))*p.entropy*idA - gg

/-- In the pointwise pair estimate both draws have law p on nonempty traces.
Their union has law Q, whereas the entropy tangent uses the conditional mixture U. -/
theorem entropy_exclusion (p : Law X) (op : X → X → X) (k : X → ℕ) {m : ℕ}
    (h : Checked c) (hm : Covers c m) (mp : 0 < m)
    (rangeK : ∀ x, k x ∈ Icc 1 4) (mass : ∀ x, p.mass x = (k x:ℝ)/m)
    (prod : ∀ x y, k x*k y ≤ 4*k (op x y))
    (g : ∀ hr, (c.ell:ℝ)*(pad p c.r hr).entropy ≤
      (unionLaw (pad p c.r hr) (liftUnion op)).entropy) : False := by
  let J := p.product
  let Q := unionLaw p op
  obtain ⟨hu,growth⟩ := mixed_growth p op h g
  let U := blend p Q c.u hu
  let W := fun x => (c.w (k x):ℝ)
  let D := fun x => score c (k x)
  let K := fun x => (k x:ℝ)
  have mr : (0:ℝ) < m := by exact_mod_cast mp
  have kr (x) : 0 < K x := by
    have := (mem_Icc.mp (rangeK x)).1
    dsimp only [K]; exact_mod_cast (by omega : 0 < k x)
  have wr (x) : 0 < W x := weight_pos h (rangeK x)
  have input : p.entropy = log m - p.mean (fun x => log (K x)) := by
    change ∑ x, negMulLog (p.mass x) = _
    calc
      _ = ∑ x, (p.mass x * log m - p.mass x * log (K x)) := by
        apply sum_congr rfl; intro x _
        rw [negMulLog,mass x,log_div (kr x).ne' mr.ne']; dsimp only [K]; ring
      _ = _ := by rw [sum_sub_distrib,← sum_mul,p.total,one_mul,Law.mean]
  have output : U.entropy ≤ p.mean (fun x => W x/K x) - 1 +
      log m - U.mean (fun x => log (W x)) := by
    calc
      _ ≤ ∑ x, (W x/m-U.mass x-U.mass x*log (W x/m)) :=
        sum_le_sum fun x _ => neg_tangent (U.nonneg x) (div_pos (wr x) mr)
      _ = ∑ x, (p.mass x*(W x/K x)-U.mass x+U.mass x*log m-U.mass x*log (W x)) := by
        apply sum_congr rfl; intro x _
        rw [log_div (wr x).ne' mr.ne',mass x]
        change _ = K x / _ * _ - _ + _ - _
        field_simp [(kr x).ne',mr.ne']; ring
      _ = _ := by simp only [sum_add_distrib,sum_sub_distrib,← sum_mul,U.total,one_mul,Law.mean]
  let feat := fun (z : Fin 3) (x : X) => (c.g (k x) z:ℝ)
  have gram : 0 ≤ J.mean (fun x y => dotR c (k x) (k y)) := by
    change 0 ≤ J.mean (fun x y => ∑ z, feat z x*feat z y)
    rw [J.mean_sum]
    apply sum_nonneg; intro z _
    change 0 ≤ p.product.cross (feat z) (feat z)
    rw [p.product_cross]; exact mul_self_nonneg _
  let upper := ((c.A:ℝ)-1)*log m-gap c-1/1000000
  have per (x y : X) : (1/2:ℝ)*(D x+D y)-1-(1-(c.u:ℝ))*log (W (op x y))+
      dotR c (k x) (k y) ≤ upper := by
    have z := weighted_pair h hm (rangeK x) (rangeK y) (rangeK (op x y)) (prod x y)
    dsimp only [D,W,upper]; linarith only [z]
  have pair := J.mean_mono per
  have jc (v : ℝ) : J.mean (fun _ _ => v) = v := by
    simpa only [p.mean_const] using J.fst_mean (fun _ => v)
  rw [J.mean_add,J.mean_sub,J.mean_sub,J.mean_smul,J.mean_add,J.fst_mean,J.snd_mean,
    J.mean_smul,jc,jc] at pair
  have qw : Q.mean (fun x => log (W x)) = J.mean (fun x y => log (W (op x y))) := by
    rw [union_mean]; exact (p.product_mean _).symm
  have scoreE : p.mean D = (c.A:ℝ)*p.mean (fun x => log (K x)) +
      p.mean (fun x => W x/K x)-(c.u:ℝ)*p.mean (fun x => log (W x)) := by
    change p.mean (fun x => _ + _ - _) = _
    rw [p.mean_sub,p.mean_add,p.mean_smul,p.mean_smul]
  have uw : U.mean (fun x => log (W x)) =
      (c.u:ℝ)*p.mean (fun x => log (W x))+(1-(c.u:ℝ))*Q.mean (fun x => log (W x)) :=
    blend_mean .. 
  change (c.A:ℝ)*p.entropy ≤ gap c+U.entropy at growth
  rw [input] at growth
  rw [scoreE,← qw] at pair
  rw [uw] at output
  dsimp only [upper] at pair
  linarith only [growth,output,pair,gram]

end
end NagelRank.Three
