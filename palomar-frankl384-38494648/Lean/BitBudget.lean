module

public import FamilyLaw
public import Clipped

@[expose] public section

namespace Frankl
open Finset Real
noncomputable section
namespace Law
def bern (x : ℝ) (hx : x ∈ Set.Icc (0:ℝ) 1) : Law Bool where
  mass := bitMass x
  nonneg := bit_nonneg hx
  total := bit_total x

theorem bern_mean (x : ℝ) (hx) (f : Bool → ℝ) :
    (bern x hx).mean f = (1-x)*f false+x*f true := by simp [bern,mean,bitMass,add_comm]

theorem entropy_bool (p : Law Bool) : p.entropy = binEntropy (p.mass true) := by
  have total := p.total
  rw [Fintype.sum_bool] at total
  rw [entropy,Fintype.sum_bool,binEntropy_eq_negMulLog_add_negMulLog_one_sub]
  rw [show p.mass false=1-p.mass true by linarith]

theorem entropy_map_bit {Ω : Type*} [Fintype Ω] (p : Law Ω) (f : Ω → Bool) :
    (p.map f).entropy = binEntropy (p.mean (indicator ∘ f)) := by
  rw [entropy_bool,map_mass]
  congr 1; unfold mean; apply sum_congr rfl
  intro i _; cases h : f i <;> simp [h,indicator]

theorem binary_subadd (p : Law (Bool × Bool)) :
    p.entropy ≤ (p.map Prod.fst).entropy + (p.map Prod.snd).entropy := by
  have h := p.entropy_bit_step Prod.fst Prod.snd
  change (p.map id).entropy=_ at h
  rw [map_id] at h
  rw [h,entropy_map_bit p Prod.snd]
  apply add_le_add_right
  unfold inputEntropy
  have j := (p.map Prod.fst).mean_entropy_le (q:=p.rate Prod.fst Prod.snd) (p.rate_bound Prod.fst Prod.snd)
  have rt : (p.map Prod.fst).mean (p.rate Prod.fst Prod.snd) = p.mean (indicator ∘ Prod.snd) := p.tower ..
  rwa [rt] at j

end Law

/-- All probabilities of the bit pair, including the two unequal histories. -/
def bitPair (x y d : ℝ) (ok : ∀ a b, 0≤bits x y d a b) : Law (Bool × Bool) where
  mass s := bits x y d s.1 s.2
  nonneg s := ok .. 
  total := by simp only [Fintype.sum_prod_type,bits_row,bit_total]

theorem entropy_and_le {x y d : ℝ} (ok : ∀ a b, 0≤bits x y d a b) :
    binEntropy (x*y+d) ≤ binEntropy x + binEntropy y := by
  let P := bitPair x y d ok
  let andBit := fun s : Bool × Bool => s.1 && s.2
  have h := (P.entropy_map_le andBit).trans P.binary_subadd
  simp only [Law.entropy_map_bit] at h
  have a : P.mean (Law.indicator ∘ andBit)=x*y+d := by
    simp [Law.mean,P,bitPair,Fintype.sum_prod_type,andBit,Law.indicator,bits,bitMass,signBit]
  have b : P.mean (Law.indicator ∘ Prod.fst)=x := by
    simp [Law.mean,P,bitPair,Fintype.sum_prod_type,Law.indicator,bits,bitMass,signBit]; ring
  have c : P.mean (Law.indicator ∘ Prod.snd)=y := by
    simp [Law.mean,P,bitPair,Fintype.sum_prod_type,Law.indicator,bits,bitMass,signBit]; ring
  rwa [a,b,c] at h

namespace Coupling
variable {ι D : Type*} [Fintype ι] [Fintype D] {p : Law ι}
theorem gain_le_twice (J : Coupling p) (q : ι → ℝ) (u : ι → D → ℝ) (ok : Allowed q u) :
    J.mean (fun i j => binEntropy (q i*q j+dot u i j)) ≤ 2*p.mean (binEntropy ∘ q) := by
  have h := J.mean_mono (fun i j => entropy_and_le (ok i j))
  rw [J.mean_add,J.fst_mean,J.snd_mean] at h
  simpa only [Function.comp_def,two_mul] using h

omit [Fintype ι] in
theorem independent_allowed (q : ι → ℝ) (hq : ∀ i, q i ∈ Set.Icc (0:ℝ) 1) :
    Allowed q (fun _ (_ : Fin 0) => 0) := by
  intro i j a b
  simpa only [dot,Finset.univ_eq_empty,Finset.sum_empty,mul_zero,add_zero,bits] using
    mul_nonneg (bit_nonneg (hq i) a) (bit_nonneg (hq j) b)

open FranklClipped
def clippedFeature (q : ι → ℝ) (i : ι) (_ : Fin 1) := mark (q i)
omit [Fintype ι] in
theorem clipped_dot (q : ι → ℝ) (i j : ι) :
    dot (clippedFeature q) i j = mark (q i)*mark (q j) := by simp [dot,clippedFeature]

theorem mark_bounds {x : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) :
    0 ≤ mark x ∧ mark x ≤ x ∧ mark x ≤ 1-x ∧ mark x ≤ ((1-cutoff)/cutoff)*x := by
  have hp : 0≤(1-cutoff)/cutoff := by norm_num [cutoff]
  have hu : (1-cutoff)/cutoff≤1 := by norm_num [cutoff]
  refine ⟨le_min (mul_nonneg hp hx.1) (sub_nonneg.mpr hx.2),
    (min_le_left ..).trans (mul_le_of_le_one_left hx.1 hu),min_le_right ..,min_le_left ..⟩

omit [Fintype ι] in
theorem clipped_allowed (q : ι → ℝ) (hq : ∀ i, q i ∈ Set.Icc (0:ℝ) 1) :
    Allowed q (clippedFeature q) := by
  intro i j a b
  obtain ⟨ip,ix,ic,_⟩ := mark_bounds (hq i)
  obtain ⟨jp,jx,jc,_⟩ := mark_bounds (hq j)
  cases a <;> cases b <;> simp only [bits,clipped_dot,bitMass,signBit,neg_one_mul,one_mul,mul_one,neg_neg] <;>
    nlinarith only [mul_nonneg ip jp,mul_nonneg (hq i).1 (hq j).1,
      mul_nonneg (sub_nonneg.mpr (hq i).2) (sub_nonneg.mpr (hq j).2),
      mul_le_mul ix jc jp (hq i).1,mul_le_mul ic jx jp (sub_nonneg.mpr (hq i).2)]

omit [Fintype ι] in
theorem clipped_norm {rho : ℝ} (bound : (1-cutoff)/cutoff≤rho)
    (q : ι → ℝ) (hq : ∀ i, q i ∈ Set.Icc (0:ℝ) 1) (i : ι) :
    dot (clippedFeature q) i i ≤ rho*q i*(1-q i) := by
  obtain ⟨pos,_,hi,lo⟩ := mark_bounds (hq i)
  rw [clipped_dot]
  exact mul_le_mul (lo.trans (mul_le_mul_of_nonneg_right bound (hq i).1)) hi pos
    (pos.trans (lo.trans (mul_le_mul_of_nonneg_right bound (hq i).1)))

end Coupling
end
end Frankl
#print axioms Frankl.entropy_and_le
#print axioms Frankl.Coupling.clipped_allowed
