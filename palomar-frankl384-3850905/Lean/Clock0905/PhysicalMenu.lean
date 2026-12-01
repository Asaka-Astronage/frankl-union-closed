module

public import Clock0905.TableStep

@[expose] public section

namespace Frankl.Clock0905
open Finset History Real
set_option maxRecDepth 8000
noncomputable section
namespace Nested
-- Local reuse of the finite conditioning results from FiberNodes, whose other
-- imports instantiate the earlier 141-node certificate.
variable {Ω K T : Type*} [Fintype Ω] [Fintype K] [Fintype T] [DecidableEq K] [DecidableEq T]
open Law
theorem restricted_map_mass (p : Law Ω) (f : Ω → K) (coarse : K → T) (k : T) (h : K) :
    (p.map (coarse ∘ f)).mass k * ((p.given (coarse ∘ f) k).map f).mass h =
      if coarse h=k then (p.map f).mass h else 0 := by
  rw [map_mass (p.given _ _),mul_sum,map_mass p f]
  by_cases hk : coarse h=k
  · rw [if_pos hk]
    apply sum_congr rfl; intro w _
    by_cases e : f w=h
    · simp only [if_pos e,p.mass_given,Function.comp_apply,e,hk,if_true]
    · simp [e]
  · rw [if_neg hk]
    apply sum_eq_zero; intro w _
    by_cases e : f w=h
    · rw [if_pos e,p.mass_given]; simp [e,hk]
    · simp [e]

/-- Within a positive fine history, further conditioning on its already determined
coarse label leaves the conditional distribution unchanged. -/
theorem given_inside_fiber (p : Law Ω) (f : Ω → K) (coarse : K → T) (k : T) (h : K)
    (pos : 0<((p.given (coarse ∘ f) k).map f).mass h) :
    (p.given (coarse ∘ f) k).given f h = p.given f h := by
  let P := p.given (coarse ∘ f) k
  let w := (p.map (coarse ∘ f)).mass k
  by_cases hz : w=0
  · have e : p.given (coarse ∘ f) k=p := dif_pos hz
    rw [e]
  have total := restricted_map_mass p f coarse k h
  change w*(P.map f).mass h = _ at total
  have wp : 0<w := lt_of_le_of_ne ((p.map _).nonneg k) (Ne.symm hz)
  have belongs : coarse h=k := by
    by_contra ne; rw [if_neg ne] at total; exact (mul_pos wp pos).ne' total
  rw [if_pos belongs] at total
  apply ext_mass; intro i
  apply mul_left_cancel₀ (mul_pos wp pos).ne'
  change (w*(P.map f).mass h)*(P.given f h).mass i = (w*(P.map f).mass h)*(p.given f h).mass i
  rw [mul_assoc,P.mass_given,total,p.mass_given]
  by_cases e : f i=h
  · simp only [if_pos e]
    change (p.map (coarse ∘ f)).mass k*(p.given (coarse ∘ f) k).mass i=_
    rw [p.mass_given]; simp [Function.comp_def,e,belongs]
  · simp [e]

theorem mean_congr_pos (p : Law Ω) {f g : Ω → ℝ} (eq : ∀ i, 0<p.mass i→f i=g i) :
    p.mean f=p.mean g := by
  apply sum_congr rfl; intro i _
  rcases (p.nonneg i).eq_or_lt with h | h
  · simp [← h]
  · rw [eq i h]

end Nested

theorem sharedLaw_actual {Ω α : Type*} [Fintype Ω] [Fintype α] [DecidableEq α]
    (p : Law Ω) (A : Ω → Finset α) {S T : Finset α} (sub : S ⊆ T) (i : α) (k : Finset α) :
    readLaw (fiberLaw p A S k) A T i = sharedLaw p A S T i k := by
  apply Law.eq_of_mean; intro f
  rw [readLaw_samples,sharedLaw,Law.mix_mean]
  apply Nested.mean_congr_pos; intro w hw
  let P := fiberLaw p A S k
  have eq := Nested.given_inside_fiber p (obs A T) (trace S) k (obs A T w)
  rw [trace_refine A sub] at eq
  have agreement := eq (hw.trans_le (P.mass_le_map (obs A T) w))
  have e : rate P A T i (obs A T w) = rate p A T i (obs A T w) := by
    unfold rate Law.rate; exact congrArg (fun q : Law Ω => q.mean _) agreement
  have same {x y : ℝ} (hx hy) (xy : x=y) : roundLaw x hx = roundLaw y hy := by subst y; rfl
  exact congrArg (fun q : Law (Fin 233) => q.mean f) (same _ _ e)

theorem zero_step {Ω α : Type} [Fintype Ω] [Fintype α] [DecidableEq α]
    (p : Law Ω) (A : Ω → Finset α) (T : Finset α) (i : α) (fresh : i ∉ T) :
    Advances p A 1 T i 0 := by
  apply advances_kernel p A fresh (by norm_num)
  intro J _
  refine ⟨0,fun _ _ => 0,Coupling.independent_allowed _ (rate_bounds p A T i),?_,?_⟩
  · intro h; simp only [Coupling.dot,Finset.univ_eq_empty,Finset.sum_empty,one_mul]
    exact mul_nonneg (rate_bounds p A T i h).1 (sub_nonneg.mpr (rate_bounds p A T i h).2)
  · apply J.mean_nonneg; intro h j
    have r := Coupling.rate_interval (rate_bounds p A T i) (Coupling.independent_allowed _ (rate_bounds p A T i)) h j
    exact binEntropy_nonneg r.1 r.2

theorem physical_zero (t : IntTable) (z : ∀ j : Fin 233, t.get j.val = 0) : PhysicalTable t := by
  intro Ω α _ _ _ p A T i fresh
  simp only [scaled,z,Int.cast_zero,zero_div,Rat.cast_zero,Law.mean_const]
  exact zero_step p A T i fresh

structure PaidTable where
  table : IntTable
  paid : PhysicalTable table

def menuValue (menu : List PaidTable) (Q : Law (Fin 233)) : ℝ :=
  menu.foldr (fun e y => max (Q.mean (fun k => (scaled e.table k:ℝ))) y) 0

theorem menu_nonneg (m : List PaidTable) (Q) : 0 ≤ menuValue m Q := by
  induction m with
  | nil => rfl
  | cons e es ih => exact ih.trans (le_max_right ..)

theorem menu_step {Ω α : Type} [Fintype Ω] [Fintype α] [DecidableEq α]
    (p : Law Ω) (A : Ω → Finset α) {S T : Finset α} (sub : S ⊆ T) (i : α) (fresh : i ∉ T)
    (k : Finset α) (menu : List PaidTable) :
    Advances (fiberLaw p A S k) A 1 T i (menuValue menu (sharedLaw p A S T i k)) := by
  rw [← sharedLaw_actual p A sub]
  induction menu with
  | nil => exact zero_step _ _ _ _ fresh
  | cons e es ih => exact advances_max _ _ (e.paid _ _ T i fresh) ih

def IntTable.agrees (a b : IntTable) : Bool := decide
  (a.left.data=b.left.data ∧ a.left.bias=b.left.bias ∧ a.right.data=b.right.data ∧ a.right.bias=b.right.bias)

theorem dominates_of_mem {m : List PaidTable} {t : IntTable}
    (ok : m.any (fun a => a.table.agrees t) = true) : Dominates (menuValue m) t := by
  induction m with
  | nil => simp at ok
  | cons e es ih =>
    simp only [List.any_cons,Bool.or_eq_true_iff] at ok
    intro Q
    rcases ok with yes|later
    · obtain ⟨l,lb,r,rb⟩ := of_decide_eq_true yes
      have eq : scaled e.table = scaled t := by
        funext j; simp only [scaled,IntTable.get,l,lb,r,rb]
      change _ ≤ max (Q.mean (fun k => (scaled e.table k:ℝ))) _
      rw [eq]; exact le_max_left .. 
    · exact (ih later Q).trans (le_max_right ..)

end
end Frankl.Clock0905
