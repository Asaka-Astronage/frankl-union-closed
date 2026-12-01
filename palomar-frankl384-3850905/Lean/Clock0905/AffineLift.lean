module

public import Spectral

@[expose] public section

namespace Frankl.Clock0905
open Finset Real
noncomputable section

variable {N D U : Type*} [Fintype N] [Fintype D] [Fintype U]

def masked {V : Type*} (change : N → Bool) (v : N → V → ℝ) (i : N) (k : V) :=
  if change i then 0 else v i k

omit [Fintype N] in
theorem masked_dot {V : Type*} [Fintype V] (change : N → Bool) (v : N → V → ℝ) (i j : N) :
    Coupling.dot (masked change v) i j =
      if change i || change j then 0 else Coupling.dot v i j := by
  cases hi : change i <;> cases hj : change j <;> simp [masked, Coupling.dot, hi, hj]

def centered (v : N → D → ℝ) (d : D → ℝ) (i : N) (k : D) := v i k - d k

def tangent (c : N → ℝ) (v : N → D → ℝ) (d : D → ℝ) (i : N) :=
  2*c i - ∑ k, (v i k - d k)^2

omit [Fintype N] in
theorem centered_kernel (c : N → ℝ) (v : N → D → ℝ) (d : D → ℝ) (i j : N) :
    (tangent c v d i + tangent c v d j)/2 + Coupling.dot (centered v d) i j =
      kernelFloor c v i j := by
  unfold tangent kernelFloor distanceHalf Coupling.dot centered
  have h : ∑ k, (v i k-d k)^2 + ∑ k, (v j k-d k)^2 -
      2 * ∑ k, (v i k-d k)*(v j k-d k) = 2 * ∑ k, (v i k-v j k)^2/2 := by
    simp only [← sum_add_distrib, mul_sum, ← sum_sub_distrib]
    apply sum_congr rfl; intro k _; ring
  linarith only [h]

omit [Fintype N] in
/-- Changing one or both endpoints removes the correlation amplitude at that pair. -/
theorem masked_allowed (change : N → Bool) (x : N → ℝ) (u : N → U → ℝ)
    (bounds : ∀ i, x i ∈ Set.Icc (0:ℝ) 1) (old : Coupling.Allowed x u) :
    Coupling.Allowed x (masked change u) := by
  intro i j a b
  rw [masked_dot]
  split_ifs
  · simpa [bits] using mul_nonneg (bit_nonneg (bounds i) a) (bit_nonneg (bounds j) b)
  · exact old .. 

omit [Fintype N] in
theorem masked_norm (change : N → Bool) (x : N → ℝ) (u : N → U → ℝ)
    (bounds : ∀ i, x i ∈ Set.Icc (0:ℝ) 1)
    (old : ∀ i, Coupling.dot u i i ≤ x i*(1-x i)) (i : N) :
    Coupling.dot (masked change u) i i ≤ x i*(1-x i) := by
  rw [masked_dot]; split_ifs
  · exact mul_nonneg (bounds i).1 (sub_nonneg.mpr (bounds i).2)
  · exact old i

/-- The mean of a Gram correction on two histories is nonnegative under PSD control. -/
theorem mean_dot_nonneg {p : Law N} (J : Coupling p) {rho : ℝ} (ctrl : J.Control rho)
    (v : N → D → ℝ) : 0 ≤ J.mean (Coupling.dot v) := by
  unfold Coupling.dot
  rw [J.mean_sum]
  apply sum_nonneg; intro k _
  have h := ctrl.lower (fun i => v i k)
  unfold Coupling.cov Coupling.cross at h
  nlinarith only [h, sq_nonneg (p.mean (fun i => v i k))]

/-- The replacement vector need only pass scalar tests at changed pairs.
On unchanged pairs we retain the old Gram lower bound and may round its tangent down. -/
theorem affineLift {p : Law N} (J : Coupling p) {rho : ℝ} (ctrl : J.Control rho)
    (change : N → Bool) (x a : N → ℝ) (u : N → U → ℝ)
    (c : N → ℝ) (v : N → D → ℝ) (d : D → ℝ)
    (old : ∀ i j, kernelFloor c v i j ≤ binEntropy (x i*x j + Coupling.dot u i j))
    (rounded : ∀ i, change i = false → a i ≤ tangent c v d i)
    (changed : ∀ i j, (change i || change j) = true →
      (a i + a j)/2 ≤ binEntropy (x i*x j)) :
    p.mean a ≤ J.mean (fun i j => binEntropy (x i*x j+Coupling.dot (masked change u) i j)) := by
  let w := masked change (centered v d)
  have pair (i j : N) : (1/2)*(a i+a j) + Coupling.dot w i j ≤
      binEntropy (x i*x j+Coupling.dot (masked change u) i j) := by
    dsimp only [w]; rw [masked_dot,masked_dot]
    cases hi : change i <;> cases hj : change j <;> simp
    · linarith only [centered_kernel c v d i j,old i j,rounded i hi,rounded j hj]
    all_goals linarith only [changed i j (by simp [hi,hj])]
  have h := J.mean_mono pair
  rw [J.mean_add,J.mean_smul,J.mean_add,J.fst_mean,J.snd_mean] at h
  linarith only [h,mean_dot_nonneg J ctrl w]

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.affineLift
