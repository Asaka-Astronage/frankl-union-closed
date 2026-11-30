module

public import FamilyLaw

@[expose] public section

namespace Frankl
open Finset Real
noncomputable section
namespace Law
variable {Ω K T : Type*} [Fintype Ω] [Fintype K] [Fintype T]

theorem map_mix [DecidableEq T] (μ : Law K) (P : K → Law Ω) (f : Ω → T) :
    (μ.mix P).map f = μ.mix (fun k => (P k).map f) := by
  apply eq_of_mean; intro b
  rw [map_mean,mix_mean,mix_mean]; simp only [map_mean]

theorem mix_given_map [DecidableEq K] [DecidableEq T] (p : Law Ω) (f : Ω → K) (g : Ω → T) :
    (p.map f).mix (fun k => (p.given f k).map g) = p.map g := by
  rw [← map_mix,total_law]

theorem entropy_separated (μ : Law K) (P : K → Law Ω) (label : Ω → K)
    (sep : ∀ k, 0<μ.mass k → ∀ a, 0<(P k).mass a → label a=k) :
    (μ.mix P).entropy = μ.entropy + μ.mean (fun k => (P k).entropy) := by
  classical
  have zero (a : Ω) (k : K) (ne : k≠label a) : μ.mass k*(P k).mass a=0 := by
    rcases (μ.nonneg k).eq_or_lt with h | h
    · rw [← h,zero_mul]
    rcases ((P k).nonneg a).eq_or_lt with u | u
    · rw [← u,mul_zero]
    exact False.elim (ne (sep k h a u).symm)
  calc
    _ = ∑ k, ∑ a, negMulLog (μ.mass k*(P k).mass a) := by
      rw [sum_comm]; apply sum_congr rfl
      intro a _
      change negMulLog (∑ k, μ.mass k*(P k).mass a) = _
      rw [sum_eq_single (label a) (fun k _ h => zero a k h) (by simp)]
      rw [sum_eq_single (label a) (fun k _ h => by rw [zero a k h,negMulLog_zero]) (by simp)]
    _ = _ := by simp only [negMulLog_mul,sum_add_distrib,← sum_mul,Law.total,one_mul,← mul_sum,entropy,mean]

theorem mean_mix_variance (μ : Law K) (P : K → Law Ω) (f : Ω → ℝ) :
    μ.mean (fun k => (P k).variance f) ≤ (μ.mix P).variance f := by
  simp only [variance,mix_mean,mean_sub]
  exact sub_le_sub_left (μ.mean_sq_le (fun k => (P k).mean f)) _

end Law
namespace Coupling
variable {Ω K : Type*} [Fintype Ω] [Fintype K]
def mix (μ : Law K) (P : K → Law Ω) (J : ∀ k, Coupling (P k)) : Coupling (μ.mix P) where
  mass a b := μ.mean (fun k => (J k).mass a b)
  nonneg a b := μ.mean_nonneg (fun k => (J k).nonneg a b)
  symm a b := by congr 1; funext k; exact (J k).symm .. 
  row a := by rw [← μ.mean_sum]; simp only [Coupling.row,Law.mix]

theorem mix_mean (μ : Law K) (P : K → Law Ω) (J : ∀ k, Coupling (P k)) (f : Ω → Ω → ℝ) :
    (mix μ P J).mean f = μ.mean (fun k => (J k).mean f) := by
  unfold mean mix
  rw [μ.mean_sum]; apply sum_congr rfl; intro a _
  rw [μ.mean_sum]; apply sum_congr rfl; intro b _
  simpa only [mul_comm (f a b)] using (μ.mean_smul (f a b) (fun k => (J k).mass a b)).symm

theorem mix_law (μ : Law K) (P : K → Law Ω) (J : ∀ k, Coupling (P k)) :
    (mix μ P J).law=μ.mix (fun k => (J k).law) := by ext a; rfl

/-- A block mixture preserves the nonnegative covariance. The upper bound one is
valid for every symmetric self-coupling, including a shared initial prefix. -/
theorem mix_control_one (μ : Law K) (P : K → Law Ω) (J : ∀ k, Coupling (P k))
    (ctrl : ∀ k, (J k).Control 1) : (mix μ P J).Control 1 := by
  constructor
  · intro f
    simp only [cov,cross,mix_mean,Law.mix_mean]
    have cmp := μ.mean_mono (f:=fun k => ((P k).mean f)^2) (g:=fun k => (J k).cross f f) (fun k => by
      have h := (ctrl k).lower f
      unfold cov at h; linarith only [h])
    simpa only [pow_two,cross,sub_nonneg] using (μ.mean_sq_le (fun k => (P k).mean f)).trans cmp
  · intro f
    simpa only [cov,Law.variance,one_mul,pow_two,sub_le_sub_iff_right] using
      (mix μ P J).cross_le_square f

end Coupling
namespace History
variable {Ω α : Type*} [Fintype Ω] [Fintype α] [DecidableEq α]
variable (p : Law Ω) (A : Ω → Finset α) (S P : Finset α)
def fiberLaw (k : Finset α) := p.given (obs A S) k
theorem state_mixture :
    (state p A S).mix (fun k => state (fiberLaw p A S k) A P)= state p A P :=
  p.mix_given_map (obs A S) (obs A P)

def merge (J : ∀ k, Coupling (state (fiberLaw p A S k) A P)) : Coupling (state p A P) :=
  (Coupling.mix (state p A S) _ J).castLaw (state_mixture p A S P)

theorem merge_control (J : ∀ k, Coupling (state (fiberLaw p A S k) A P))
    (ctrl : ∀ k, (J k).Control 1) : (merge p A S P J).Control 1 := by
  rw [merge,Coupling.cast_control]; exact Coupling.mix_control_one _ _ _ ctrl

theorem fiber_trace_pos (k : Finset α) (hk : 0 < (state p A S).mass k) (a : Ω)
    (ha : 0 < (fiberLaw p A S k).mass a) : obs A S a=k := by
  have h := mul_pos hk ha
  change 0 < (p.map _).mass k*(p.given _ k).mass a at h
  rw [Law.mass_given] at h
  by_contra ne; simp [ne] at h

theorem trace_refine {S P : Finset α} (sub : S⊆P) : trace S ∘ obs A P=obs A S := by
  funext a; simp only [Function.comp_def,trace,obs]; rw [inter_assoc,inter_eq_right.mpr sub]

theorem merge_entropy (sub : S⊆P) (J : ∀ k, Coupling (state (fiberLaw p A S k) A P)) :
    unionEntropy p A (merge p A S P J) = (state p A S).entropy +
      (state p A S).mean (fun k => unionEntropy (fiberLaw p A S k) A (J k)) := by
  unfold unionEntropy merge
  rw [Coupling.cast_law,Coupling.mix_law,Law.map_mix]
  apply Law.entropy_separated _ _ (trace S)
  intro k hk a ha
  obtain ⟨s,pos,rfl⟩ := (J k).law.exists_map_pos (fun s => s.1 ∪ s.2) a ha
  have tr (b : Finset α) (hb : 0 < (state (fiberLaw p A S k) A P).mass b) : trace S b=k := by
    obtain ⟨w,hw,rfl⟩ := (fiberLaw p A S k).exists_map_pos (obs A P) b hb
    have h := congrFun (trace_refine A sub) w
    exact h.trans (fiber_trace_pos p A S k hk w hw)
  have u := tr _ (pos.trans_le ((J k).mass_le_fst ..))
  have v := tr _ (pos.trans_le ((J k).mass_le_snd ..))
  change s.1 ∩ S=k at u; change s.2 ∩ S=k at v
  simp only [trace,union_inter_distrib_right,u,v,union_self]

end History
end
end Frankl
#print axioms Frankl.History.merge_entropy
#print axioms Frankl.History.merge_control
