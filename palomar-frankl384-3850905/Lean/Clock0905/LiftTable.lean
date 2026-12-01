module

public import Clock0905.LiftedStep

@[expose] public section

namespace Frankl.Clock0905
open Finset Real History
noncomputable section
variable {N : Type*} [Fintype N] [Nonempty N]

/-- Integer construction in check_extended.py. The cross cap uses the old vector
at all nodes, including nodes which will themselves be replaced. -/
def lifted (x : N → ℝ) (base : N → ℤ) (row : N → N → ℤ) (i : N) : ℤ :=
  if 53/100 ≤ x i then max (base i) (min (row i i / 2)
    (univ.inf' univ_nonempty (fun j => row i j - base j - 1))) else base i

theorem lifted_ge (x : N → ℝ) (base : N → ℤ) (row : N → N → ℤ) (i : N) :
    base i ≤ lifted x base row i := by unfold lifted; split_ifs <;> simp

theorem lifted_tests (x : N → ℝ) (base : N → ℤ) (row : N → N → ℤ) (i : N)
    (change : base i < lifted x base row i) :
    1/2 ≤ x i ∧ 2*lifted x base row i ≤ row i i ∧
      ∀ j, lifted x base row i ≤ row i j - base j - 1 := by
  unfold lifted at change ⊢
  split_ifs at change ⊢ with hi
  · have h := (lt_max_iff.mp change).resolve_left (lt_irrefl _)
    rw [max_eq_right h.le]
    refine ⟨by linarith, ?_, fun j => (min_le_right ..).trans
      (inf'_le (fun j => row i j - base j - 1) (mem_univ j))⟩
    have ub := min_le_left (row i i / 2)
      (univ.inf' univ_nonempty (fun j => row i j-base j-1))
    omega
  · exact False.elim ((lt_irrefl _) change)

/-- All mixed and diagonal constraints for all centers follow from the construction.
Only the common entropy table and the old kernel/tangent need independent certificates. -/
theorem generated_lift_step {α Ω D : Type*} [Fintype α] [DecidableEq α] [Fintype Ω] [Fintype D]
    (p : Law Ω) (A : Ω → Finset α) {P : Finset α} {i : α} (fresh : i ∉ P)
    (K : Finset α → Law N) (x : N → ℝ) {dim : ℕ} (u : N → Fin dim → ℝ)
    (range : ∀ j, x j ∈ Set.Icc (0:ℝ) 1)
    (unbiased : ∀ s, (K s).mean x = rate p A P i s)
    (ok : Coupling.Allowed x u) (norm : ∀ j, Coupling.dot u j j ≤ x j*(1-x j))
    (c : N → ℝ) (v : N → D → ℝ) (d : D → ℝ)
    (old : ∀ j k, kernelFloor c v j k ≤ binEntropy (x j*x k + Coupling.dot u j k))
    (scale : ℤ) (hs : 0 < scale) (base : N → ℤ) (row : N → N → ℤ)
    (floor : ∀ j, (base j:ℝ)/scale ≤ tangent c v d j)
    (lower : ∀ j k, (row j k:ℝ) ≤ 2*scale*binEntropy (x j*x k)) :
    Advances p A 1 P i (((state p A P).mix K).mean (fun j => (lifted x base row j:ℝ)/scale)) :=
  lifted_history_step p A fresh K x u range unbiased ok norm c v d old scale hs base _ row floor
    (lifted_ge x base row) (fun j h => (lifted_tests x base row j h).1) (fun j _ => lower j)
    (fun j h => (lifted_tests x base row j h).2.1) (fun j h => (lifted_tests x base row j h).2.2)

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.generated_lift_step
