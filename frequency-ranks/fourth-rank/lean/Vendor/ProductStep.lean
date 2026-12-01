import History

namespace Frankl
open Finset Real
variable {ι : Type*} [Fintype ι]
/-- A product coupling with identical marginals. -/
def Law.product (p : Law ι) : Coupling p where
  mass i j := p.mass i*p.mass j
  nonneg i j := mul_nonneg (p.nonneg _) (p.nonneg _)
  symm i j := mul_comm ..
  row i := by rw [← mul_sum,p.total,mul_one]

theorem Law.product_mean (p : Law ι) (f : ι → ι → ℝ) : p.product.mean f = p.iid f := by
  simp only [Coupling.mean, Law.product,Law.iid,Law.mean, mul_sum,mul_assoc]

theorem Law.product_cross (p : Law ι) (f g : ι → ℝ) : p.product.cross f g = p.mean f*p.mean g := by
  rw [Coupling.cross,p.product_mean,p.iid_mul]

namespace Coupling
omit [Fintype ι] in
theorem independent_allowed (q : ι → ℝ) (hq : ∀ i, q i ∈ Set.Icc (0:ℝ) 1) :
    Allowed q (fun _ (_ : Fin 0) => 0) := by
  intro i j a b
  simpa only [dot,Finset.univ_eq_empty,Finset.sum_empty,mul_zero,add_zero,bits] using
    mul_nonneg (bit_nonneg (hq i) a) (bit_nonneg (hq j) b)

end Coupling
noncomputable section
namespace Coupling
variable {Ω K : Type*} [Fintype Ω] [Fintype K]
@[ext] theorem ext_mass {p : Law Ω} {J J' : Coupling p} (h : ∀ a b, J.mass a b=J'.mass a b) : J=J' := by
  cases J; cases J'; congr; funext a b; exact h a b

theorem product_map (p : Law Ω) [DecidableEq K] (f : Ω → K) :
    p.product.map f=(p.map f).product := by
  ext a b
  exact p.product_cross (fun i => (Law.point (f i)).mass a) (fun i => (Law.point (f i)).mass b)

theorem product_zero (p : Law Ω) (q : Ω → ℝ) (hq : ∀ a, q a ∈ Set.Icc (0:ℝ) 1) :
    p.product.extend q hq (fun _ (_ : Fin 0) => 0) (independent_allowed q hq) = (p.extend q hq).product := by
  ext a b
  simp [extend,Law.extend,Law.product,bits,dot]; ring

theorem cast_product {p q : Law Ω} (h : p=q) : p.product.castLaw h=q.product := by subst q; rfl
end Coupling
namespace History
variable {α Ω : Type*} [Fintype α] [DecidableEq α] [Fintype Ω]
variable (p : Law Ω) (A : Ω → Finset α)

def independentGain (P : Finset α) (i : α) :=
  (state p A P).iid (fun a b => binEntropy (rate p A P i a * rate p A P i b))

theorem product_step (P : Finset α) (i : α) (fresh : i∉P) :
    unionEntropy p A (state p A P).product + independentGain p A P i ≤
      unionEntropy p A (state p A (insert i P)).product := by
  have h := next_gain p A (state p A P).product i fresh (fun _ (_ : Fin 0) => 0)
    (Coupling.independent_allowed _ (rate_bounds p A P i))
  unfold next at h
  rw [Coupling.product_zero,Coupling.product_map,Coupling.cast_product,Law.product_mean] at h
  simpa only [Coupling.dot,Finset.univ_eq_empty,Finset.sum_empty,add_zero,independentGain] using h

end History
end
end Frankl
