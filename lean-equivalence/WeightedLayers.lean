import Mathlib

namespace WeightedPower
open Finset

variable {T : Type*} [Fintype T] [DecidableEq T]

/-- A negative weighted statistic is already negative on one of the
nonzero integer superlevel sets. -/
theorem level_negative (w : T → ℕ) (g : T → ℚ)
    (h : (∑ x, (w x : ℚ)*g x)<0) :
    ∃ t : ℕ, 0<t ∧ (∑ x ∈ univ.filter (fun x => t≤w x), g x)<0 := by
  let B := ∑ x, w x
  have hb (x : T) : w x≤B := single_le_sum (f:=w) (fun _ _ => Nat.zero_le _) (mem_univ x)
  have sum_one (x : T) :
      (∑ j∈range B, if j<w x then g x else 0)=(w x : ℚ)*g x := by
    rw [← sum_filter]
    have eq : (range B).filter (fun j => j<w x)=range (w x) := by
      ext j; have hx := hb x; simp; omega
    rw [eq]; simp
  have identity : (∑ j∈range B, ∑ x∈univ.filter (fun x => j+1≤w x), g x)=∑ x, (w x : ℚ)*g x := by
    simp_rw [sum_filter]
    rw [sum_comm]
    apply sum_congr rfl
    intro x _
    simpa only [Nat.succ_le_iff] using sum_one x
  by_contra! hn
  have hp : 0≤∑ j∈range B, ∑ x∈univ.filter (fun x => j+1≤w x), g x :=
    sum_nonneg fun j _ => hn (j+1) (Nat.succ_pos _)
  linarith

/-- The product weight and hence all its level sets are coordinatewise
increasing. -/
theorem word_mono {L I : Type*} [Fintype I] [Preorder L] (w : L → ℕ) (hw : Monotone w) :
    Monotone (fun u : I → L => ∏ j, w (u j)) := by
  intro u v h
  exact prod_le_prod (fun i _ => hw (h i))

theorem word_perm {L I : Type*} [Fintype I] (w : L → ℕ) (π : Equiv.Perm I) (u : I → L) :
    (∏ i, w (u (π i)))=∏ i, w (u i) := by
  exact Equiv.prod_comp π (fun i => w (u i))

#print axioms level_negative
#print axioms word_mono
#print axioms word_perm
end WeightedPower
