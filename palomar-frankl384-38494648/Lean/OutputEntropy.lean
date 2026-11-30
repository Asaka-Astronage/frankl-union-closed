module

public import FiniteEntropy
import all Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section

namespace Frankl
open Finset Real
noncomputable section
namespace Law
variable {Ω K : Type*} [Fintype Ω] [Fintype K]

theorem mass_le_one (p : Law Ω) (i : Ω) : p.mass i ≤ 1 := by
  rw [← p.total]
  exact single_le_sum (fun j _ => p.nonneg j) (mem_univ i)

theorem entropy_nonneg (p : Law Ω) : 0 ≤ p.entropy :=
  sum_nonneg fun i _ => negMulLog_nonneg (p.nonneg i) (p.mass_le_one i)

theorem entropy_disintegration [DecidableEq K] (p : Law Ω) (f : Ω → K) :
    p.entropy = (p.map f).entropy + (p.map f).mean (fun k => (p.given f k).entropy) := by
  classical
  calc
    _ = ∑ k, ∑ i, negMulLog ((p.map f).mass k*(p.given f k).mass i) := by
      rw [sum_comm]; apply sum_congr rfl; intro i _
      simp only [mass_given]
      rw [sum_eq_single (f i)]
      · simp
      · intro k _ ne; simp [Ne.symm ne]
      · simp
    _ = _ := by
      simp only [negMulLog_mul,sum_add_distrib,← sum_mul,total,one_mul,← mul_sum,entropy,mean]

theorem entropy_map_le [DecidableEq K] (p : Law Ω) (f : Ω → K) :
    (p.map f).entropy ≤ p.entropy := by
  rw [p.entropy_disintegration f]
  exact le_add_of_nonneg_right (mean_nonneg _ fun k => entropy_nonneg _)

theorem map_eq_of_support [DecidableEq K] (p : Law Ω) {f g : Ω → K}
    (same : ∀ i, 0 < p.mass i → f i=g i) : p.map f = p.map g := by
  apply eq_of_mean; intro w
  rw [map_mean,map_mean]
  apply sum_congr rfl; intro i _
  rcases (p.nonneg i).eq_or_lt with hz | pos
  · simp [← hz]
  · simp [same i pos]

omit [Fintype Ω] in
theorem predict_affine (q : Ω → ℝ) (g : Ω × Bool → ℝ) (i : Ω) :
    predict q g i = g (i,false) + (g (i,true)-g (i,false))*q i := by
  simp [predict,bitMass]; ring

theorem projected_extend [DecidableEq K] (p : Law Ω) (q : Ω → ℝ) (hq) (f : Ω → K) :
    (p.extend q hq).map (fun s => (f s.1,s.2)) =
      (p.map f).extend (fun k => (p.given f k).mean q) (fun _ => mean_bounds _ hq) := by
  apply eq_of_mean; intro g
  rw [map_mean,extend_mean,extend_mean]
  change p.mean (fun i => predict q (g ∘ fun s => (f s.1,s.2)) i) =
    (p.map f).mean (fun k => predict (fun k => (p.given f k).mean q) g k)
  simp only [predict_affine,Function.comp_apply,mean_add]
  rw [map_mean, tower_weight]
  rfl

/-- Observing only the projected old state can increase the entropy of the emitted bit. -/
theorem projected_gain [DecidableEq K] (p : Law Ω) (q : Ω → ℝ) (hq) (f : Ω → K) :
    (p.map f).entropy + p.mean (binEntropy ∘ q) ≤
      ((p.extend q hq).map (fun s => (f s.1,s.2))).entropy := by
  rw [projected_extend,entropy_extend,← p.tower f (binEntropy ∘ q)]
  apply add_le_add_right
  exact mean_mono _ fun k => (p.given f k).mean_entropy_le hq

end Law
namespace Coupling
variable {Ω K D : Type*} [Fintype Ω] [Fintype K] [DecidableEq K] [Fintype D]
variable {p : Law Ω} (J : Coupling p)

theorem law_mean_uncurry (F : Ω × Ω → ℝ) : J.law.mean F = J.mean (fun i j => F (i,j)) :=
  J.law_mean (fun i j => F (i,j))

/-- Pushing the joint transition forward by AND leaves one Bernoulli output with
parameter xy+⟨u,v⟩. This equality holds before discarding old history information. -/
theorem projected_bits (q : Ω → ℝ) (hq : ∀ i, q i ∈ Set.Icc (0:ℝ) 1)
    (u : Ω → D → ℝ) (ok : Allowed q u) (f : Ω × Ω → K) :
    (J.extend q hq u ok).law.map (fun s => (f (s.1.1,s.2.1),s.1.2 && s.2.2)) =
    (J.law.extend (fun s => q s.1*q s.2+dot u s.1 s.2) (fun s => rate_interval hq ok ..)).map
      (fun s => (f s.1,s.2)) := by
  apply Law.eq_of_mean; intro g
  rw [Law.map_mean,Law.map_mean,Law.extend_mean]
  change (J.extend q hq u ok).law.mean
    (fun s => g (f (s.1.1,s.2.1),s.1.2 && s.2.2)) = _
  rw [law_mean_uncurry,law_mean_uncurry,integrate_pair]
  congr 1; funext i j
  simp [Law.predict,bits,bitMass,signBit]; ring

theorem output_gain (q : Ω → ℝ) (hq : ∀ i, q i ∈ Set.Icc (0:ℝ) 1)
    (u : Ω → D → ℝ) (ok : Allowed q u) (f : Ω × Ω → K) :
    (J.law.map f).entropy + J.mean (fun i j => binEntropy (q i*q j+dot u i j)) ≤
    ((J.extend q hq u ok).law.map (fun s => (f (s.1.1,s.2.1),s.1.2 && s.2.2))).entropy := by
  rw [projected_bits]
  have h := J.law.projected_gain (fun s => q s.1*q s.2+dot u s.1 s.2)
    (fun s => rate_interval hq ok ..) f
  rw [← J.law_mean (fun i j => binEntropy (q i*q j+dot u i j))]
  exact h

end Coupling
end
end Frankl
#print axioms Frankl.Coupling.output_gain
