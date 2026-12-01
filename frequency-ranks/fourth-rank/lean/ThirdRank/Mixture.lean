import ProductStep

namespace NagelRank.Three
open Frankl Finset Real
noncomputable section
variable {X : Type*} [Fintype X]

/-- The extra atom is disjoint even if the given family has no empty row. -/
def pad (p : Law X) (r : ℝ) (hr : r ∈ Set.Icc (0:ℝ) 1) : Law (Option X) where
  mass := fun z => match z with | none => r | some x => (1-r)*p.mass x
  nonneg := fun z => by cases z with
                          | none => exact hr.1
                          | some x => exact mul_nonneg (sub_nonneg.mpr hr.2) (p.nonneg x)
  total := by rw [Fintype.sum_option]; simp [← mul_sum,p.total]

theorem pad_mean (p : Law X) (r : ℝ) (hr) (f : Option X → ℝ) :
    (pad p r hr).mean f = r*f none+(1-r)*p.mean (fun x => f (some x)) := by
  simp [Law.mean,pad,Fintype.sum_option,mul_assoc,mul_sum]

theorem pad_entropy (p : Law X) (r : ℝ) (hr) :
    (pad p r hr).entropy = binEntropy r+(1-r)*p.entropy := by
  simp only [Law.entropy,Fintype.sum_option,pad,negMulLog_mul,
    sum_add_distrib,← mul_sum,← sum_mul,p.total,one_mul,
    binEntropy_eq_negMulLog_add_negMulLog_one_sub]
  ring

def blend (p q : Law X) (u : ℝ) (hu : u ∈ Set.Icc (0:ℝ) 1) : Law X where
  mass := fun x => u*p.mass x+(1-u)*q.mass x
  nonneg := fun x => add_nonneg (mul_nonneg hu.1 (p.nonneg x)) (mul_nonneg (sub_nonneg.mpr hu.2) (q.nonneg x))
  total := by simp [sum_add_distrib,← mul_sum,p.total,q.total]

theorem blend_mean (p q : Law X) (u : ℝ) (hu) (f : X → ℝ) :
    (blend p q u hu).mean f = u*p.mean f+(1-u)*q.mean f := by
  simp [Law.mean,blend,add_mul,mul_assoc,mul_sum,sum_add_distrib]

def liftUnion (op : X → X → X) : Option X → Option X → Option X
  | none, y => y
  | some x, none => some x
  | some x, some y => some (op x y)

variable [DecidableEq X]
def unionLaw (p : Law X) (op : X → X → X) : Law X :=
  p.product.law.map (fun z => op z.1 z.2)

theorem union_mean (p : Law X) (op : X → X → X) (f : X → ℝ) :
    (unionLaw p op).mean f = p.mean (fun x => p.mean (fun y => f (op x y))) := by
  rw [unionLaw,Law.map_mean]
  exact (p.product.law_mean (fun x y => f (op x y))).trans (p.product_mean _)

theorem pad_union (p : Law X) (op : X → X → X) {r u : ℝ}
    (hr : r ∈ Set.Icc (0:ℝ) 1) (hr2 : r*r ∈ Set.Icc (0:ℝ) 1)
    (hu : u ∈ Set.Icc (0:ℝ) 1) (idU : (1+r)*u=2*r) :
    unionLaw (pad p r hr) (liftUnion op) =
      pad (blend p (unionLaw p op) u hu) (r*r) hr2 := by
  apply Law.eq_of_mean
  intro f
  rw [union_mean,pad_mean,pad_mean,pad_mean,blend_mean,union_mean]
  simp only [liftUnion,pad_mean,p.mean_add,p.mean_smul]
  have hu' : (1-r*r)*u=2*r*(1-r) := by linear_combination (1-r)*idU
  linear_combination (p.mean (fun x => p.mean (fun y => f (some (op x y))))-p.mean (fun x => f (some x)))*hu'

end
end NagelRank.Three
