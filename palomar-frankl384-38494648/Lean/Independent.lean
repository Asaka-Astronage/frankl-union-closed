module

public import Walk
public import LowStrategy
public import FiberNodes

@[expose] public section

namespace Frankl
open Finset Real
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

theorem product_step (P : Finset α) (i : α) (fresh : i∉P) :
    unionEntropy p A (state p A P).product + independentGain p A P i ≤
      unionEntropy p A (state p A (insert i P)).product := by
  have h := next_gain p A (state p A P).product i fresh (fun _ (_ : Fin 0) => 0)
    (Coupling.independent_allowed _ (rate_bounds p A P i))
  unfold next at h
  rw [Coupling.product_zero,Coupling.product_map,Coupling.cast_product,Law.product_mean] at h
  simpa only [Coupling.dot,Finset.univ_eq_empty,Finset.sum_empty,add_zero,independentGain] using h

theorem product_walk (P : Finset α) (xs : List α) (path : Order.Reads (fun _ _ => True) P xs) :
    unionEntropy p A (state p A P).product + Order.cost (independentGain p A) P xs ≤
      unionEntropy p A (state p A (Order.finish P xs)).product := by
  induction xs generalizing P with
  | nil => rw [Order.finish_nil,Order.cost,add_zero]
  | cons i rest ih =>
    rw [Order.finish_cons,Order.cost]
    linarith only [product_step p A P i path.1,ih _ path.2.2]

theorem independent_budget (F : Finset (Finset α)) (hF : F.Nonempty) (closed : Closed F)
    (inF : ∀ w, A w∈F) (uniformH : (state p A univ).entropy=log F.card)
    (xs : List α) (full : Order.finish ∅ xs=univ) (path : Order.Reads (fun _ _ => True) ∅ xs) :
    Order.cost (independentGain p A) ∅ xs ≤ Order.cost (input p A) ∅ xs := by
  have out := product_walk p A ∅ xs path
  have inp := walk_input p A xs ∅ path
  rw [full] at out
  rw [full,uniformH,initial_entropy,zero_add] at inp
  have hn := ((state p A ∅).product.law.map (fun s => s.1∪s.2)).entropy_nonneg
  change 0≤unionEntropy p A (state p A ∅).product at hn
  linarith only [hn,inp,out,terminal_bound p A hF closed inF (state p A univ).product]

end History
end
end Frankl
#print axioms Frankl.History.independent_budget
