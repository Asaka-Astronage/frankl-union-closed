module

public import Rounding
import all Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section

namespace Frankl.Law
open Finset Real
noncomputable section
variable {Ω K T : Type*} [Fintype Ω] [Fintype K] [Fintype T]
variable [DecidableEq K] [DecidableEq T]

@[ext] theorem ext_mass {p q : Law Ω} (h : ∀ i, p.mass i = q.mass i) : p = q := by
  cases p; cases q; congr; funext i; exact h i

def uniform (Ω : Type*) [Fintype Ω] [Nonempty Ω] : Law Ω where
  mass _ := 1 / Fintype.card Ω
  nonneg _ := by positivity
  total := by
    simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
    field_simp [Nat.cast_ne_zero.mpr Fintype.card_ne_zero]

variable (p : Law Ω)
theorem map_mass (f : Ω → K) (k : K) :
    (p.map f).mass k = ∑ i, if f i = k then p.mass i else 0 := by
  simp [map,mix,point,mean,mul_ite]

theorem mass_le_map (f : Ω → K) (i : Ω) : p.mass i ≤ (p.map f).mass (f i) := by
  classical
  rw [map_mass]
  have one := Finset.single_le_sum (s:=Finset.univ) (f:=fun j => if f j = f i then p.mass j else 0)
    (fun j _ => by split <;> simp [p.nonneg]) (Finset.mem_univ i)
  simpa using one

/-- On an event of zero mass any conditional law can be chosen. Here it is the original law. -/
def given (f : Ω → K) (k : K) : Law Ω :=
  if hz : (p.map f).mass k = 0 then p else
    { mass := fun i => (if f i = k then p.mass i else 0)/(p.map f).mass k
      nonneg := fun i => div_nonneg (by split <;> simp [p.nonneg]) ((p.map f).nonneg _)
      total := by rw [← sum_div,← map_mass,div_self hz] }

theorem mass_given (f : Ω → K) (k : K) (i : Ω) :
    (p.map f).mass k * (p.given f k).mass i = if f i=k then p.mass i else 0 := by
  by_cases hz : (p.map f).mass k = 0
  · rw [given,dif_pos hz,hz,zero_mul]
    split_ifs with eq
    · have h := p.mass_le_map f i
      rw [eq,hz] at h
      exact le_antisymm (p.nonneg i) h
    · rfl
  · rw [given,dif_neg hz]
    change _ * (_ / _) = _
    field_simp


theorem mean_given (f : Ω → K) (k : K) (g : Ω → ℝ) :
    (p.map f).mass k * (p.given f k).mean g =
    p.mean (fun i => if f i=k then g i else 0) := by
  simp only [mean,mul_sum,← mul_assoc,p.mass_given]
  apply sum_congr rfl; intro i _
  by_cases h : f i=k <;> simp [h]

/-- The finite tower identity, with an arbitrary weight depending on the conditioning atom. -/
theorem tower_weight (f : Ω → K) (w : K → ℝ) (g : Ω → ℝ) :
    (p.map f).mean (fun k => w k*(p.given f k).mean g) = p.mean (fun i => w (f i)*g i) := by
  classical
  unfold mean
  calc
    _ = ∑ k, ∑ i, w k*((if f i=k then p.mass i else 0)*g i) := by
      apply sum_congr rfl; intro k _
      simp only [mul_sum]
      apply sum_congr rfl; intro i _
      rw [← p.mass_given f k i]; ring
    _ = _ := by
      rw [sum_comm]
      apply sum_congr rfl; intro i _
      rw [sum_eq_single (f i)]
      · simp; ring
      · intro k _ ne; simp [Ne.symm ne]
      · simp

theorem tower (f : Ω → K) (g : Ω → ℝ) :
    (p.map f).mean (fun k => (p.given f k).mean g) = p.mean g := by
  simpa using p.tower_weight f (fun _ => 1) g

theorem total_law (f : Ω → K) : (p.map f).mix (p.given f) = p := by
  ext i
  simp only [mix,mean,p.mass_given]
  simp

theorem mean_of_given_positive (f : Ω → K) (k : K) {g h : Ω → ℝ}
    (pos : 0 < (p.map f).mass k) (agree : ∀ i, f i=k → g i=h i) :
    (p.given f k).mean g = (p.given f k).mean h := by
  apply mul_left_cancel₀ pos.ne'
  rw [mean_given,mean_given]
  congr 1; funext i
  split_ifs with eq
  · exact agree i eq
  · rfl

/-- If the fine observation determines the coarse one, computing the fine conditional
mean before the coarse conditional mean gives the same value, including null atoms. -/
theorem tower_refine (f : Ω → K) (coarse : K → T) (g : Ω → ℝ) (t : T) :
    (p.given (coarse ∘ f) t).mean (fun i => (p.given f (f i)).mean g) =
      (p.given (coarse ∘ f) t).mean g := by
  by_cases hz : (p.map (coarse ∘ f)).mass t = 0
  · simp only [given, hz, ↓reduceDIte]
    change p.mean ((fun k => (p.given f k).mean g) ∘ f) = _
    rw [← map_mean,tower]
  · apply mul_left_cancel₀ hz
    rw [mean_given,mean_given]
    let w := fun k => if coarse k=t then (1:ℝ) else 0
    have h := p.tower_weight f w g
    rw [map_mean] at h
    simpa only [w,Function.comp_def,ite_mul,one_mul,zero_mul] using h

/-- Conditioning on more observed coordinates can only reduce the mean conditional
binary entropy. -/
theorem entropy_refine (f : Ω → K) (coarse : K → T) (g : Ω → ℝ)
    (bounds : ∀ i, g i ∈ Set.Icc (0:ℝ) 1) :
    (p.map f).mean (fun k => binEntropy ((p.given f k).mean g)) ≤
      (p.map (coarse ∘ f)).mean (fun t => binEntropy ((p.given (coarse ∘ f) t).mean g)) := by
  rw [map_mean]
  rw [← p.tower (coarse ∘ f) (((fun k => binEntropy ((p.given f k).mean g))) ∘ f)]
  apply mean_mono; intro t
  rw [← p.tower_refine f coarse g t]
  exact (p.given (coarse ∘ f) t).mean_entropy_le (q:=fun i => (p.given f (f i)).mean g)
    fun i => (p.given f _).mean_bounds bounds

end
end Frankl.Law
#print axioms Frankl.Law.tower_refine
#print axioms Frankl.Law.entropy_refine
