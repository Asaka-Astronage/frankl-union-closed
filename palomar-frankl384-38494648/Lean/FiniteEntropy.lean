module

public import Conditioning
public import Interpolation

@[expose] public section

namespace Frankl.Law
open Finset Real
noncomputable section
variable {Ω K T : Type*} [Fintype Ω] [Fintype K] [Fintype T]

def entropy (p : Law Ω) : ℝ := ∑ i, negMulLog (p.mass i)

theorem entropy_extend (p : Law Ω) (q : Ω → ℝ) (bounds) :
    (p.extend q bounds).entropy = p.entropy + p.mean (binEntropy ∘ q) := by
  simp only [entropy,extend,Fintype.sum_prod_type,negMulLog_mul,sum_add_distrib,
    ← sum_mul,bit_total,one_mul,← mul_sum]
  congr 1
  unfold mean
  apply sum_congr rfl
  intro i _
  simp [bitMass,Real.binEntropy_eq_negMulLog_add_negMulLog_one_sub]

theorem entropy_uniform (Ω : Type*) [Fintype Ω] [Nonempty Ω] :
    (uniform Ω).entropy = log (Fintype.card Ω) := by
  have h : (Fintype.card Ω : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp [entropy,uniform,negMulLog,h]

/-- Comparison with the tangent to the entropy at the uniform distribution. -/
private theorem tangent_entropy {x c : ℝ} (hx : 0 ≤ x) (hc : 0 < c) :
    negMulLog x ≤ 1/c-x+x*log c := by
  have h := mul_le_mul_of_nonneg_left (negMulLog_le_one_sub_self (mul_nonneg hx hc.le))
    (one_div_nonneg.mpr hc.le)
  rw [negMulLog_mul] at h
  unfold negMulLog at h
  field_simp [hc.ne'] at h
  unfold negMulLog
  apply (mul_le_mul_iff_of_pos_right hc).mp
  field_simp [hc.ne']
  nlinarith only [h]

theorem entropy_le_log_card (p : Law Ω) (S : Finset Ω) (nonempty : S.Nonempty)
    (supported : ∀ i, i ∉ S → p.mass i = 0) : p.entropy ≤ log S.card := by
  classical
  have card : (0:ℝ) < S.card := by exact_mod_cast Finset.card_pos.mpr nonempty
  have norm : ∑ i ∈ S, p.mass i = 1 := by
    rw [← p.total]
    exact sum_subset (subset_univ S) fun i _ h => supported i h
  have hs : p.entropy = ∑ i ∈ S, negMulLog (p.mass i) := by
    symm; apply sum_subset (subset_univ S)
    intro i _ h; rw [supported i h,negMulLog_zero]
  rw [hs]
  calc
    _ ≤ ∑ i ∈ S, (1/(S.card:ℝ)-p.mass i + p.mass i*log S.card) :=
      sum_le_sum fun i _ => tangent_entropy (p.nonneg i) card
    _ = _ := by simp [sum_add_distrib,sum_sub_distrib,← sum_mul,norm,card.ne']

theorem mass_eq_indicator (p : Law Ω) [DecidableEq Ω] (i : Ω) :
    p.mass i = p.mean (fun j => if j=i then 1 else 0) := by simp [mean,mul_ite]

theorem eq_of_mean {p q : Law Ω} (h : ∀ f, p.mean f = q.mean f) : p=q := by
  classical
  ext i; rw [p.mass_eq_indicator i,q.mass_eq_indicator i,h]

theorem map_comp [DecidableEq K] [DecidableEq T] (p : Law Ω) (f : Ω → K) (g : K → T) :
    (p.map f).map g = p.map (g ∘ f) := by
  apply eq_of_mean; intro u
  simp only [map_mean,Function.comp_assoc]

def indicator (b : Bool) : ℝ := if b then 1 else 0

theorem indicator_bound (b : Bool) : indicator b ∈ Set.Icc (0:ℝ) 1 := by
  cases b <;> norm_num [indicator]

def rate [DecidableEq K] (p : Law Ω) (f : Ω → K) (bit : Ω → Bool) (k : K) :=
  (p.given f k).mean (indicator ∘ bit)

theorem rate_bound [DecidableEq K] (p : Law Ω) (f : Ω → K) (bit : Ω → Bool) (k : K) :
    rate p f bit k ∈ Set.Icc (0:ℝ) 1 :=
  (p.given f k).mean_bounds fun _ => indicator_bound _

theorem mean_bit_indicator (p : Law Ω) (bit : Ω → Bool) (b : Bool) :
    bitMass (p.mean (indicator ∘ bit)) b = p.mean (fun i => if bit i=b then 1 else 0) := by
  cases b
  · rw [bitMass,← p.mean_const 1,← p.mean_sub]
    congr 1; funext i; cases eq : bit i <;> simp [eq,indicator]
  · rfl

/-- The original one-sided law at the next step agrees with adjoining a Bernoulli bit
at its true conditional probability. -/
theorem map_step [DecidableEq K] (p : Law Ω) (f : Ω → K) (bit : Ω → Bool) :
    (p.map f).extend (rate p f bit) (rate_bound p f bit) = p.map (fun i => (f i,bit i)) := by
  ext ⟨k,b⟩
  change (p.map f).mass k * bitMass (rate p f bit k) b = _
  rw [rate,mean_bit_indicator,mean_given,map_mass]
  unfold mean; apply sum_congr rfl; intro i _
  by_cases hk : f i=k <;> by_cases hb : bit i=b <;> simp [hk,hb]

def inputEntropy [DecidableEq K] (p : Law Ω) (f : Ω → K) (bit : Ω → Bool) :=
  (p.map f).mean (binEntropy ∘ rate p f bit)

theorem entropy_bit_step [DecidableEq K] (p : Law Ω) (f : Ω → K) (bit : Ω → Bool) :
    (p.map (fun i => (f i,bit i))).entropy = (p.map f).entropy + inputEntropy p f bit := by
  rw [← map_step,entropy_extend,inputEntropy]

theorem input_refine [DecidableEq K] [DecidableEq T] (p : Law Ω) (f : Ω → K)
    (coarse : K → T) (bit : Ω → Bool) :
    inputEntropy p f bit ≤ inputEntropy p (coarse ∘ f) bit :=
  p.entropy_refine f coarse (indicator ∘ bit) fun _ => indicator_bound _

end
end Frankl.Law
#print axioms Frankl.Law.map_step
#print axioms Frankl.Law.entropy_le_log_card
