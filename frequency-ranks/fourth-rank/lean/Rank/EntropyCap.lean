import ProductStep
import Rank.Weights

namespace NagelRank
open Frankl Finset Real Weight
noncomputable section
variable {X : Type*} [Fintype X] [DecidableEq X]

private theorem tangent {q v : ℝ} (hq : 0 ≤ q) (hv : 0 < v) :
    negMulLog q ≤ v-q-q*log v := by
  by_cases h : q=0
  · simp [h,hv.le]
  have t := mul_le_mul_of_nonneg_right (log_le_sub_one_of_pos (div_pos hv (lt_of_le_of_ne hq (Ne.symm h)))) hq
  rw [log_div hv.ne' h,sub_mul,sub_mul,div_mul_cancel₀ _ h,one_mul] at t
  unfold negMulLog; linarith

theorem entropy_cap (p : Law X) (op : X → X → X) (k : X → ℕ) (M : ℕ) (hM : 0 < M)
    (rangeK : ∀ x, k x ∈ Finset.Icc 1 8) (mass : ∀ x, p.mass x = (k x:ℝ)/M)
    (prod : ∀ x y, k x*k y ≤ 8*k (op x y))
    (growth : (ell:ℝ)*p.entropy ≤ (p.product.law.map (fun z => op z.1 z.2)).entropy) :
    M < 100 := by
  let J := p.product
  let Q := J.law.map (fun z => op z.1 z.2)
  let W := fun x => (w (k x):ℝ)
  let G := fun x => (g (k x):ℝ)
  let H := fun x => (h (k x):ℝ)
  let D := fun x => score (k x)
  let K := fun x => (k x:ℝ)
  have mr : (0:ℝ) < M := by exact_mod_cast hM
  have kr (x) : 0 < K x := by
    have := (Finset.mem_Icc.mp (rangeK x)).1
    dsimp only [K]; exact_mod_cast (by omega : 0 < k x)
  have wr (x) : 0 < W x := w_pos (rangeK x)
  have input : p.entropy = log M - p.mean (fun x => log (K x)) := by
    change ∑ x, negMulLog (p.mass x) = _
    calc
      _ = ∑ x, (p.mass x * log M - p.mass x * log (K x)) := by
        apply sum_congr rfl; intro x _
        rw [negMulLog, mass x,log_div (kr x).ne' mr.ne']; dsimp only [K]; ring
      _ = _ := by rw [sum_sub_distrib,← sum_mul,p.total,one_mul,Law.mean]
  have output : Q.entropy ≤ p.mean (fun x => W x / K x) - 1 +
      log M - Q.mean (fun x => log (W x)) := by
    calc
      _ ≤ ∑ x, (W x/M-Q.mass x-Q.mass x*log (W x/M)) :=
        sum_le_sum fun x _ => tangent (Q.nonneg x) (div_pos (wr x) mr)
      _ = ∑ x, (p.mass x*(W x/K x)-Q.mass x+Q.mass x*log M-Q.mass x*log (W x)) := by
        apply sum_congr rfl; intro x _
        rw [log_div (wr x).ne' mr.ne',mass x]
        change _ = K x / _ * _ - _ + _ - _
        field_simp [(kr x).ne',mr.ne']; ring
      _ = _ := by simp only [sum_add_distrib,sum_sub_distrib,← sum_mul,Q.total,one_mul,Law.mean]
  have pair := J.mean_mono (f:=fun x y => (1/2:ℝ)*(D x+D y)-1-log (W (op x y))+
      G x*G y+H x*H y) (g:=fun _ _ => (limit:ℝ)) (fun x y => by
        simpa only [div_eq_inv_mul,mul_one] using Weight.pair (rangeK x) (rangeK y) (rangeK (op x y)) (prod x y))
  have jconst (u : ℝ) : J.mean (fun _ _ => u) = u := by
    simpa only [p.mean_const] using J.fst_mean (fun _ => u)
  rw [J.mean_add,J.mean_add,J.mean_sub,J.mean_sub,J.mean_smul,J.mean_add,J.fst_mean,J.snd_mean,
    jconst,jconst] at pair
  change _ - J.mean (fun x y => log (W (op x y))) + J.cross G G + J.cross H H ≤ _ at pair
  rw [show J.cross G G = _ from p.product_cross G G,show J.cross H H = _ from p.product_cross H H] at pair
  have qw : Q.mean (fun x => log (W x)) = J.mean (fun x y => log (W (op x y))) := by
    rw [Law.map_mean]; exact J.law_mean (fun x y => log (W (op x y)))
  have scoreE : p.mean D = (ell:ℝ)*p.mean (fun x => log (K x)) + p.mean (fun x => W x/K x) := by
    change p.mean (fun x => (ell:ℝ)*log (K x) + W x / K x) = _
    rw [p.mean_add,p.mean_smul]
  rw [scoreE,← qw] at pair
  change _ ≤ Q.entropy at growth
  rw [input] at growth
  have result : ((ell:ℝ)-1)*log M ≤ (limit:ℝ) := by
    linear_combination growth + output + pair + sq_nonneg (p.mean G) + sq_nonneg (p.mean H)
  by_contra! tooMany
  have big := Real.log_le_log (by norm_num : (0:ℝ)<100) (by exact_mod_cast tooMany : (100:ℝ)≤M)
  have pos : 0 ≤ (ell:ℝ)-1 := by norm_num [ell]
  linarith only [result,log_hundred,mul_le_mul_of_nonneg_left big pos]

end
end NagelRank
