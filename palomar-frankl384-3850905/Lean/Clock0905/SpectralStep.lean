module

public import Clock0905.SpectralChecks
public import Clock0905.SignStep

@[expose] public section

namespace Clock0905Private.SpectralStep
end Clock0905Private.SpectralStep
open Clock0905Private.SpectralStep

namespace Frankl.Clock0905
open Finset History Real Grid
noncomputable section
set_option maxRecDepth 8000

namespace SpectralBank
variable (B : SpectralBank) (ok : ∀ i, spectralRow B i = true)
def correction (i : Fin 233) := Sign.vec B.w[i]
def output (i j : Fin 233) := kernelFloor (Sign.c B.base) (Sign.axes B.base) i j +
  (1-53/100)*distanceHalf B.correction i j

include ok
theorem node (i : Fin 233) :
    B.base[i].amp ≤ grid0905[i] ∧ B.base[i].amp + grid0905[i] ≤ 10^8 ∧
      100*B.base[i].amp*B.base[i].amp ≤ 53*grid0905[i]*(10^8-grid0905[i]) ∧
      B.base[i].features.length ≤ 32 ∧ B.w[i].length ≤ 32 :=
  of_decide_eq_true (Bool.and_eq_true_iff.mp (ok i)).1

theorem bounds (i : Fin 233) : 0 ≤ Sign.amp B.base i ∧ Sign.amp B.base i ≤ gridX i ∧ Sign.amp B.base i ≤ 1-gridX i := by
  obtain ⟨h,k,_⟩ := B.node ok i
  have a := Nat.cast_le (α:=ℝ).mpr h
  have b : (B.base[i].amp:ℝ)+grid0905[i] ≤ 100000000 := by exact_mod_cast k
  unfold Sign.amp gridX; exact ⟨by positivity,by linarith only [a],by linarith only [b]⟩

theorem norm (i : Fin 233) : Coupling.dot (signFeature (Sign.amp B.base)) i i ≤ (53/100)*gridX i*(1-gridX i) := by
  obtain ⟨_,k,h,_⟩ := B.node ok i
  have hx : grid0905[i] ≤ 10^8 := by omega
  have e := (Nat.cast_le (α:=ℝ)).mpr h
  simp only [Nat.cast_mul,Nat.cast_sub hx] at e
  norm_num only [Nat.cast_ofNat,Nat.cast_pow] at e
  rw [signDot]; unfold Sign.amp gridX; linarith only [e]

theorem linear (i j : Fin 233) :
    2*(10^16:ℝ)*(kernelFloor (Sign.c B.base) (Sign.axes B.base) i j+distanceHalf B.correction i j) =
      (2*(10^8:ℤ)*(B.base[i].constant+B.base[j].constant)-distZ B.base[i].features B.base[j].features+
        distZ B.w[i] B.w[j] : ℤ) := by
  have l := B.node ok i
  have r := B.node ok j
  have v := Sign.sign_dist _ _ l.2.2.2.1 r.2.2.2.1
  have w := Sign.sign_dist _ _ l.2.2.2.2 r.2.2.2.2
  unfold halfDist at v w; push_cast at v w ⊢
  norm_num only [unit,Nat.cast_ofNat] at v w
  unfold kernelFloor distanceHalf Sign.c Sign.axes correction
  linarith only [v,w]

theorem ordered (i j : Fin 233) (le : i ≤ j) :
    kernelFloor (Sign.c B.base) (Sign.axes B.base) i j+distanceHalf B.correction i j ≤
      binEntropy (gridX i*gridX j+Sign.amp B.base i*Sign.amp B.base j) := by
  have h := List.all_eq_true.mp (Bool.and_eq_true_iff.mp (ok i)).2 (j.val-i.val)
    (List.mem_range.mpr (show j.val-i.val < 233-i.val by omega))
  simp only [Nat.add_sub_of_le (show i.val ≤ j.val from le)] at h
  have bj : B.base.toArray[j.val]! = B.base[j] := by rw [getElem!_pos]; rfl
  have wj : B.w.toArray[j.val]! = B.w[j] := by rw [getElem!_pos]; rfl
  have xj : grid0905.toArray[j.val]! = grid0905[j] := by rw [getElem!_pos]; rfl
  rw [bj,wj,xj] at h
  rcases Bool.or_eq_true_iff.mp h with neg|good
  · have g := (Int.cast_le (R:=ℝ)).mpr (of_decide_eq_true neg)
    rw [← B.linear ok,Int.cast_zero] at g
    have ip := B.bounds ok i
    have jp := B.bounds ok j
    apply le_trans (show kernelFloor (Sign.c B.base) (Sign.axes B.base) i j+distanceHalf B.correction i j ≤ 0 by linarith only [g])
    apply binEntropy_nonneg (add_nonneg (mul_nonneg (grid_range i).1 (grid_range j).1) (mul_nonneg ip.1 jp.1))
    linarith only [mul_le_mul ip.2.1 jp.2.2 jp.1 (grid_range i).1,(grid_range i).2]
  · have g := entropyTest_sound good
    rw [← B.linear ok] at g; push_cast at g
    have eq : gridX i*gridX j+Sign.amp B.base i*Sign.amp B.base j =
        ((grid0905[i]:ℝ)*grid0905[j]+B.base[i].amp*B.base[j].amp)/10000000000000000 := by
      unfold gridX Sign.amp; ring
    rw [eq]; linarith only [g]

theorem pair (i j : Fin 233) :
    kernelFloor (Sign.c B.base) (Sign.axes B.base) i j + distanceHalf B.correction i j ≤
      binEntropy (gridX i*gridX j+Coupling.dot (signFeature (Sign.amp B.base)) i j) := by
  rw [signDot]
  rcases le_total i j with h|h
  · exact B.ordered ok i j h
  · have e (f : Fin 233 → Fin 32 → ℝ) : distanceHalf f j i = distanceHalf f i j := by
      apply sum_congr rfl; intro k _; ring
    simpa only [kernelFloor,e,add_comm (Sign.c B.base j),mul_comm (gridX j),mul_comm (Sign.amp B.base j)] using B.ordered ok j i h

theorem step {Ω α : Type*} [Fintype Ω] [Fintype α] [DecidableEq α] (p : Law Ω) (A : Ω → Finset α)
    (T : Finset α) (i : α) (fresh : i ∉ T) :
    Advances p A (53/100) T i ((readLaw p A T i).iid B.output) := by
  let K := readCoin p A T i
  let u := signFeature (Sign.amp B.base)
  have ub (h) : (K h).mean gridX = rate p A T i h := roundLaw_unbiased ..
  have allowed := (sign_allowed _ (B.bounds ok)).1
  apply advances_kernel p A fresh (by norm_num)
  intro J ctrl
  refine ⟨1,fun h l => (K h).mean (fun n => u n l),?_,?_,?_⟩
  · simpa only [ub] using Coupling.integrated_allowed K allowed
  · intro h; simpa only [ub] using Coupling.integrated_norm (rho:=53/100) (by norm_num) K gridX u (B.norm ok) h
  · have h := (J.rounded K).spectral_floor (J.rounded_control ctrl (by norm_num) K)
        (Sign.c B.base) (Sign.axes B.base) B.correction _ (B.pair ok)
    exact h.trans (by simpa only [ub] using J.integrated_entropy K gridX u grid_range allowed)

end SpectralBank
end
end Frankl.Clock0905
