import WeightedLayers
import ProductVariance
import Mathlib

namespace WeightedPower
open Finset
variable {L X : Type*} [Fintype L] [DecidableEq L] [Fintype X] [DecidableEq X]

/-- A product superlevel of the original **integer member weights** has all
empirical point means below one half. The input assumes a gap and finitely many
samples large enough for its elementary second-moment bound. -/
theorem good_level (w : L → ℕ) (W : ℕ) (sumw : ∑ a, w a=W) (hw : 0<W)
    (b : X → L → ℚ) (hb : ∀ x a, b x a=0 ∨ b x a=1)
    (μ : X → ℚ) (pmean : ∀ x, ∑ a, (w a : ℚ)/(W : ℚ)*b x a=μ x)
    (δ : ℚ) (gap : ∀ x, μ x+δ≤1/2) (hδ : 0<δ) (k : ℕ) (hsize : (Fintype.card X : ℚ)<k*δ^2)
    (hk : 0<k) :
    ∃ level : ℕ, 0<level ∧
      let U := (univ : Finset (Fin k → L)).filter (fun u => level≤∏ i, w (u i))
      U.Nonempty ∧ ∀ x, (∑ u∈U, statistic (b x) u)<U.card*(k : ℚ)/2 := by
  let p := fun a => (w a : ℚ)/(W : ℚ)
  have hW : 0<(W : ℚ) := by exact_mod_cast hw
  have hp0 (a) : 0≤p a := by dsimp [p]; positivity
  have hp : ∑ a, p a=1 := by
    simp only [p,←sum_div]
    rw [←Nat.cast_sum,sumw,div_self (ne_of_gt hW)]
  let g := fun x a => b x a-μ x
  have hμ0 (x) : 0≤μ x := by
    rw [←pmean]
    exact sum_nonneg (fun a _ => mul_nonneg (hp0 a) ((hb x a).elim (fun h => by rw [h]) (fun h => by rw [h]; norm_num)))
  have hμ1 (x) : μ x≤1 := by linarith [gap x]
  have hcenter (x) : ∑ a, p a*g x a=0 := by
    simp only [g,mul_sub,sum_sub_distrib,←sum_mul,hp,one_mul]
    exact sub_eq_zero.mpr (pmean x)
  have hvar (x) : ∑ a, p a*(g x a)^2≤1 := by
    rw [←hp]
    apply sum_le_sum
    intro a _
    have hs : (g x a)^2≤1 := by
      rcases hb x a with h|h <;> dsimp [g] <;> rw [h] <;> nlinarith [hμ0 x,hμ1 x,mul_nonneg (hμ0 x) (sub_nonneg.mpr (hμ1 x))]
    simpa using mul_le_mul_of_nonneg_left hs (hp0 a)
  let V := fun u : Fin k → L => ∏ i, w (u i)
  let E := fun u : Fin k → L => ∑ x, (statistic (g x) u)^2
  have hE : (∑ u, mass p u*E u)≤(k : ℚ)*Fintype.card X := by
    simp only [E,mul_sum]
    rw [sum_comm]
    simp_rw [variance_sum p _ hp (hcenter _) k]
    rw [←mul_sum]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    simpa using sum_le_sum (s:=univ) (fun x _ => hvar x)
  have hkp : 0<(k : ℚ) := by exact_mod_cast hk
  have neg : (∑ u, mass p u*(E u-((k : ℚ)*δ)^2))<0 := by
    simp only [mul_sub,sum_sub_distrib,←sum_mul,mass_sum p hp k,one_mul]
    nlinarith [mul_lt_mul_of_pos_left hsize hkp]
  have hprod (u : Fin k → L) : (V u : ℚ)=(W : ℚ)^k*mass p u := by
    dsimp [V,mass,p]
    rw [Nat.cast_prod,prod_div_distrib]
    simp only [prod_const,card_univ,Fintype.card_fin]
    field_simp
  have reduced : (∑ u, (V u : ℚ)*(E u-((k : ℚ)*δ)^2))<0 := by
    simp_rw [hprod,mul_assoc]
    rw [←mul_sum]
    exact mul_neg_of_pos_of_neg (pow_pos hW _) neg
  obtain ⟨t,ht,hh⟩ := level_negative V _ reduced
  let U := (univ : Finset (Fin k → L)).filter (fun u => t≤V u)
  change (∑ u∈U, (E u-((k : ℚ)*δ)^2))<0 at hh
  have hn : U.Nonempty := by
    by_contra! h; simp [h] at hh
  refine ⟨t,ht,hn,fun x => ?_⟩
  change (∑ u∈U, statistic (b x) u)<U.card*(k : ℚ)/2
  have htot : (∑ u∈U, (statistic (g x) u)^2)<(U.card : ℚ)*((k : ℚ)*δ)^2 := by
    have hle : (∑ u∈U, (statistic (g x) u)^2)≤∑ u∈U, E u := by
      exact sum_le_sum fun u _ => single_le_sum (f:=fun x => (statistic (g x) u)^2)
        (fun _ _ => sq_nonneg _) (mem_univ x)
    simp only [sum_sub_distrib,sum_const,nsmul_eq_mul] at hh
    linarith
  have hv (u : Fin k → L) : statistic (g x) u=statistic (b x) u-(k : ℚ)*μ x := by
    simp [statistic,g,sum_sub_distrib]
  have hsq : 0≤∑ u∈U, (statistic (g x) u-(k : ℚ)*δ)^2 := sum_nonneg fun _ _ => sq_nonneg _
  have hs (u : Fin k → L) : (statistic (g x) u-(k : ℚ)*δ)^2 =
      (statistic (g x) u)^2-(2*(k : ℚ)*δ)*statistic (g x) u+((k : ℚ)*δ)^2 := by ring
  simp_rw [hs,sum_add_distrib,sum_sub_distrib,←mul_sum] at hsq
  simp only [sum_const,nsmul_eq_mul] at hsq
  have aux : ∑ u∈U, statistic (g x) u < U.card*((k : ℚ)*δ) := by
    by_contra! hh'
    nlinarith [mul_le_mul_of_nonneg_left hh' (show 0≤2*(k : ℚ)*δ by positivity)]
  simp_rw [hv,sum_sub_distrib,sum_const,nsmul_eq_mul] at aux
  have hm := mul_le_mul_of_nonneg_left (gap x) (show 0≤(U.card : ℚ)*(k : ℚ) by positivity)
  linarith only [aux,hm]

#print axioms good_level
end WeightedPower
