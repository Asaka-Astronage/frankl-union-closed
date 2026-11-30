module

public import RowSound
public import FamilyLaw

@[expose] public section

namespace Frankl.Reduction
open Finset Certificate Certificate.Data
noncomputable section

theorem linear_divide (z : Var → ℝ) (a : ℝ) (f : Var → ℚ) :
    linear (fun v => z v/a) f=linear z f/a := by
  simp only [linear,← mul_div_assoc,Finset.sum_div]

namespace Scene
variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)} (D : Scene p A)

theorem row_normalized (src : Source p A) {u : Tag × ℤ} (mem : u∈tags) :
    Satisfies (value tables) ports (fun v => D.raw v/D.normalizer) (rowOf stageOf u) := by
  have check := List.all_eq_true.mp coding_all u mem
  change (codingOK u.1)=true at check
  simp only [codingOK,Bool.and_eq_true] at check
  obtain ⟨valid,codes⟩ := check
  obtain ⟨eqSense,eqRhs,eqEntries⟩ := of_decide_eq_true codes
  have h := D.row_sound src (parse u.1) valid
  have act : linear D.raw (column (value tables) ports (terms stageOf u.1)) =
      score D.raw (parse u.1).entries := by
    rw [← eqEntries]; exact score_correct _ _ _
  have pos := D.norm_positive src
  simp only [Satisfies,rowOf,linear_divide,act,← eqSense,← eqRhs]
  unfold RawTest at h
  by_cases sense : (parse u.1).isEq=true
  · simp only [sense,ite_true] at h ⊢
    exact (div_eq_iff pos.ne').mpr h
  · simp only [sense,ite_false] at h ⊢
    exact (div_le_iff₀ pos).mpr h

include D in
theorem normalized_model (src : Source p A) :
    ∃ z : Var → ℝ, (∀ v, 0≤z v) ∧ (∑ v,z v ≤ 24) ∧
      ∀ r∈rows,Satisfies (value tables) ports z r := by
  refine ⟨fun v => D.raw v/D.normalizer,fun v => div_nonneg (D.raw_nonneg v) (D.norm_positive src).le,?_,?_⟩
  · rw [← Finset.sum_div]; exact (div_le_iff₀ (D.norm_positive src)).mpr D.total_cap
  · intro r hr
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp hr
    exact D.row_normalized src mem

end Scene
end
end Frankl.Reduction

namespace Frankl
open Finset Certificate Reduction

/-- A counterexample produces real nonnegative normalized masses satisfying every
row of the imported rational certificate. -/
theorem counterexample_model {n : ℕ} (F : Finset (Finset (Fin n))) (closed : Closed F)
    (occupied : Occupied F) (counter : ∀ x, ¬Frequent (384462/1000000) F x) :
    ∃ z : Certificate.Var → ℝ, (∀ v, 0≤z v) ∧ (∑ v,z v≤24) ∧
      ∀ r ∈ Data.rows, Satisfies (value Data.tables) ports z r := by
  have nonempty : F.Nonempty := by obtain ⟨B,hB,_⟩ := occupied; exact ⟨B,hB⟩
  letI : Nonempty ↥F := by obtain ⟨B,hB⟩ := nonempty; exact ⟨⟨B,hB⟩⟩
  by_cases one : F.card=1
  · obtain ⟨x,h⟩ := singleton_frequent occupied one (by norm_num : (384462/1000000:ℚ)<1)
    exact False.elim (counter x h)
  · have pos : 1<F.card := by have := F.card_pos.mpr nonempty; omega
    let p := FamilyLaw.p F
    let A := FamilyLaw.member F
    have absent (i : Fin n) : 615538/10^6 ≤ p.mean (Law.indicator ∘ History.bit A i) := by
      rw [show (10:ℝ)^6=1000000 by norm_num]; exact FamilyLaw.mean_absent F (counter i)
    obtain ⟨D⟩ := make_scene p A absent
    have src : Source p A :=
      ⟨F,closed,nonempty,fun a => a.property,FamilyLaw.full_entropy F,Real.log_pos (by exact_mod_cast pos)⟩
    exact D.normalized_model src

end Frankl
#print axioms Frankl.counterexample_model
