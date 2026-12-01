module

public import Clock0905.OrderedHistory
import all Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section

namespace Frankl.Clock0905
open Finset Real
noncomputable section

def capBias (B q : ℝ) := min B (max 0 (2*q-1))

def gainAt (q b : ℝ) := q*log (1+b)+(1-q)*log (1-b)

def phi (B q : ℝ) := gainAt q (capBias B q)

theorem cap_bounds {B : ℝ} (hB : B ∈ Set.Ico (0:ℝ) 1) (q : ℝ) :
    capBias B q ∈ Set.Ico (0:ℝ) 1 :=
  ⟨le_min hB.1 (le_max_left ..), (min_le_left ..).trans_lt hB.2⟩

theorem phi_lower_branch {B q : ℝ} (hB : 0 ≤ B) (hq : q ≤ 1/2) : phi B q = 0 := by
  simp [phi, gainAt, capBias, max_eq_left (by linarith : 2*q-1 ≤ 0), min_eq_right hB]

theorem phi_upper_branch {B q : ℝ} (hq : (1+B)/2 ≤ q) : phi B q = gainAt q B := by
  rw [phi,capBias,min_eq_left ((show B ≤ 2*q-1 by linarith).trans (le_max_right ..))]

theorem phi_middle_branch {B q : ℝ} (hB : B < 1) (hq : 1/2 ≤ q) (hmax : q ≤ (1+B)/2) :
    phi B q = log 2-binEntropy q := by
  have qp : 0 < q := by linarith
  have cp : 0 < 1-q := by linarith
  rw [phi,capBias,max_eq_right (by linarith),min_eq_right (by linarith)]
  simp only [gainAt, binEntropy, log_inv]
  rw [show 1+(2*q-1)=2*q by ring, show 1-(2*q-1)=2*(1-q) by ring,
      log_mul (by norm_num) qp.ne', log_mul (by norm_num) cp.ne']
  ring

variable {α : Type*} [Fintype α] [LinearOrder α]

/-- Finite adaptive projection row before averaging the two clock times.
A forced zero pays the full upper-cap logarithm even if its own chosen bias is smaller. -/
theorem capped_projection (S : Finset (Finset α)) (hS : Closed S) (R : Finset α)
    (inside : ∀ A ∈ S, A ⊆ R) (p : Law ↥S) (B : α → ℝ)
    (hB : ∀ i, B i ∈ Set.Ico (0:ℝ) 1) :
    p.entropy + ∑ i ∈ R, ((p.map (past i)).mean (fun h => phi (B i) (posterior p i h))
      - p.mean (forcedBit i)*log (1+B i)) ≤ log S.card := by
  let b := fun i h => capBias (B i) (posterior p i h)
  have ub := ordered_history S hS R inside p b (fun i h => cap_bounds (hB i) _)
  apply le_trans _ ub
  apply add_le_add_right
  apply sum_le_sum; intro i _
  have avg : (p.map (past i)).mean (certainMass p i) = p.mean (forcedBit i) := p.tower .. 
  rw [← avg, mul_comm _ (log _), ← Law.mean_smul, ← Law.mean_sub]
  apply Law.mean_mono; intro h
  have nonneg : 0 ≤ certainMass p i h := Law.mean_nonneg _ (fun A => by
    unfold forcedBit; split_ifs <;> norm_num)
  have hi : log (1+b i h) ≤ log (1+B i) :=
    log_le_log (by linarith [(cap_bounds (hB i) (posterior p i h)).1] : 0 < 1+capBias (B i) (posterior p i h))
      (add_le_add_right (min_le_left ..) _)
  change gainAt (posterior p i h) (b i h) - _ ≤ _
  unfold gainAt
  linarith only [mul_le_mul_of_nonneg_right hi nonneg]

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.capped_projection
