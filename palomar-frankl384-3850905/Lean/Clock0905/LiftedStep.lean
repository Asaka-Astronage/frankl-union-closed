module

public import Clock0905.EntropyDiagonal
public import Clock0905.AffineLift
public import FamilyLaw

@[expose] public section

namespace Frankl.Clock0905
open Finset Real History
noncomputable section
variable {N : Type*} [Fintype N]

omit [Fintype N] in
/-- Sufficient integer tests used by the diagonal and mixed caps of affineLift.
The scale is shared by every entry of a candidate. -/
theorem lift_caps (x : N → ℝ) (range : ∀ i, x i ∈ Set.Icc (0:ℝ) 1)
    (K : ℤ) (hK : 0 < K) (base new : N → ℤ) (row : N → N → ℤ)
    (mono : ∀ i, base i ≤ new i)
    (threshold : ∀ i, base i < new i → 1/2 ≤ x i)
    (lower : ∀ i, base i < new i → ∀ j, (row i j : ℝ) ≤ 2*K*binEntropy (x i*x j))
    (diag : ∀ i, base i < new i → 2*new i ≤ row i i)
    (cross : ∀ i, base i < new i → ∀ j, new i ≤ row i j-base j-1) :
    ∀ i j, (decide (base i < new i) || decide (base j < new j)) = true →
      ((new i:ℝ)/K + (new j:ℝ)/K)/2 ≤ binEntropy (x i*x j) := by
  have pos : (0:ℝ) < K := by exact_mod_cast hK
  have own (i) (h : base i < new i) : (new i:ℝ)/K ≤ binEntropy (x i*x i) := by
    apply (div_le_iff₀ pos).mpr
    have a : 2*(new i:ℝ) ≤ row i i := by exact_mod_cast diag i h
    linarith only [a,lower i h i]
  have mixed (i j) (h : base i < new i) (e : base j = new j) :
      ((new i:ℝ)/K+(new j:ℝ)/K)/2 ≤ binEntropy (x i*x j) := by
    rw [← add_div, div_le_iff₀ (by norm_num : (0:ℝ) < 2), div_le_iff₀ pos]
    have a : (new i:ℝ) ≤ row i j - (base j:ℝ) - 1 := by exact_mod_cast cross i h j
    rw [e] at a
    linarith only [a,lower i h j]
  intro i j active
  by_cases hi : base i < new i
  · by_cases hj : base j < new j
    · linarith only [own i hi,own j hj,entropy_diagonal ⟨threshold i hi,(range i).2⟩
        ⟨threshold j hj,(range j).2⟩]
    · exact mixed i j hi (le_antisymm (mono j) (le_of_not_gt hj))
  · have hj : base j < new j := by simpa [hi] using active
    simpa only [add_comm, mul_comm] using mixed j i hj (le_antisymm (mono i) (le_of_not_gt hi))

/-- An admissible node certificate gives a physical entropy gain after independently rounding
both conditional histories, on any finite grid. -/
theorem rounded_advances {α Ω : Type*} [Fintype α] [DecidableEq α] [Fintype Ω]
    (p : Law Ω) (A : Ω → Finset α) {P : Finset α} {i : α} (fresh : i ∉ P)
    (K : Finset α → Law N) (x a : N → ℝ) (dim : ℕ) (u : N → Fin dim → ℝ)
    (range : ∀ j, x j ∈ Set.Icc (0:ℝ) 1)
    (unbiased : ∀ s, (K s).mean x = rate p A P i s) (ok : Coupling.Allowed x u)
    (norm : ∀ j, Coupling.dot u j j ≤ x j*(1-x j))
    (gain : ∀ (q : Law N) (J : Coupling q), J.Control 1 →
      q.mean a ≤ J.mean (fun n m => binEntropy (x n*x m+Coupling.dot u n m))) :
    Advances p A 1 P i (((state p A P).mix K).mean a) := by
  apply advances_kernel p A fresh (by norm_num)
  intro J ctrl
  refine ⟨dim, fun s k => (K s).mean (fun n => u n k), ?_, ?_, ?_⟩
  · simpa only [unbiased] using Coupling.integrated_allowed K ok
  · intro s
    simpa only [unbiased, one_mul] using Coupling.integrated_norm (rho := 1) (by norm_num) K x u
      (fun j => by simpa only [one_mul] using norm j) s
  · have g := gain _ (J.rounded K) (J.rounded_control ctrl (by norm_num) K)
    exact g.trans (by simpa only [unbiased] using J.integrated_entropy K x u range ok)

/-- A lifted integer column yields an actual admissible next coupling for every
incoming PSD-controlled history. All data obligations are either old-kernel bounds
or one-dimensional bounds and the cap tests on node pairs. -/
theorem lifted_history_step {α Ω D : Type*} [Fintype α] [DecidableEq α] [Fintype Ω] [Fintype D]
    (p : Law Ω) (A : Ω → Finset α) {P : Finset α} {i : α} (fresh : i ∉ P)
    (K : Finset α → Law N) (x : N → ℝ) {dim : ℕ} (u : N → Fin dim → ℝ)
    (range : ∀ j, x j ∈ Set.Icc (0:ℝ) 1)
    (unbiased : ∀ s, (K s).mean x = rate p A P i s)
    (ok : Coupling.Allowed x u) (norm : ∀ j, Coupling.dot u j j ≤ x j*(1-x j))
    (c : N → ℝ) (v : N → D → ℝ) (d : D → ℝ)
    (old : ∀ j k, kernelFloor c v j k ≤ binEntropy (x j*x k + Coupling.dot u j k))
    (s : ℤ) (hs : 0 < s) (base new : N → ℤ) (row : N → N → ℤ)
    (floor : ∀ j, (base j:ℝ)/s ≤ tangent c v d j)
    (mono : ∀ j, base j ≤ new j)
    (threshold : ∀ j, base j < new j → 1/2 ≤ x j)
    (lower : ∀ j, base j < new j → ∀ k, (row j k:ℝ) ≤ 2*s*binEntropy (x j*x k))
    (diag : ∀ j, base j < new j → 2*new j ≤ row j j)
    (cross : ∀ j, base j < new j → ∀ k, new j ≤ row j k-base k-1) :
    Advances p A 1 P i (((state p A P).mix K).mean (fun j => (new j:ℝ)/s)) := by
  let ch := fun j => decide (base j < new j)
  apply rounded_advances p A fresh K x _ dim (masked ch u) range unbiased
    (masked_allowed ch x u range ok) (masked_norm ch x u range norm)
  intro q J ctrl
  apply affineLift J ctrl ch x _ u c v d old _ (lift_caps x range s hs base new row mono threshold lower diag cross)
  intro j keep
  have le : new j ≤ base j := by simpa [ch] using keep
  rw [le_antisymm le (mono j)]
  exact floor j

omit [Fintype N] in
/-- Scalar phase kernels are the one-feature case of the same construction. -/
theorem phase_as_finite (f : N → ℝ) (t : ℝ) (i j : N) :
    kernelFloor (fun k => (f k)^2/2) (fun k (_ : Fin 1) => f k) i j = f i*f j ∧
      tangent (fun k => (f k)^2/2) (fun k (_ : Fin 1) => f k) (fun _ => t) i = 2*t*f i-t^2 := by
  simp [kernelFloor, distanceHalf, tangent]; constructor <;> ring

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.lift_caps
#print axioms Frankl.Clock0905.rounded_advances

#print axioms Frankl.Clock0905.lifted_history_step
