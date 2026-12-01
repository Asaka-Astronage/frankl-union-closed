module

public import Clock0905.SignChecks
public import Clock0905.TableStep

@[expose] public section

namespace Clock0905Private.SignStep
end Clock0905Private.SignStep
open Clock0905Private.SignStep

namespace Frankl.Clock0905.Sign
open Finset History Real Grid
noncomputable section
abbrev dim := 32
def entry (xs : List ℤ) (i : ℕ) := xs[i]?.getD 0
def vec (xs : List ℤ) (i : Fin dim) : ℝ := (entry xs i : ℝ)/(unit:ℝ)

theorem dotZ_sum (n : ℕ) (xs ys : List ℤ) (hx : xs.length≤n) (hy : ys.length≤n) :
    dotZ xs ys = ∑ k : Fin n, entry xs k * entry ys k := by
  induction n generalizing xs ys with
  | zero =>
    have a : xs=[] := List.length_eq_zero_iff.mp (by omega)
    have b : ys=[] := List.length_eq_zero_iff.mp (by omega)
    subst xs; subst ys; simp [dotZ]
  | succ n ih =>
    rw [Fin.sum_univ_succ]
    cases xs with
    | nil => simp [entry,dotZ]
    | cons x xs =>
      cases ys with
      | nil => simp [entry,dotZ]
      | cons y ys =>
        simp only [List.length_cons,Nat.add_le_add_iff_right] at hx hy
        rw [dotZ,ih xs ys hx hy]
        simp [entry]

theorem sign_dist (xs ys : List ℤ) (hx : xs.length≤dim) (hy : ys.length≤dim) :
    (halfDist xs ys : ℝ) = ∑ k : Fin dim, (vec xs k-vec ys k)^2/2 := by
  unfold halfDist distZ
  push_cast
  rw [dotZ_sum dim xs xs hx hx,dotZ_sum dim ys ys hy hy,dotZ_sum dim xs ys hx hy]
  push_cast
  simp only [← Finset.sum_add_distrib,Finset.mul_sum,← sum_sub_distrib,Finset.sum_div]
  apply Finset.sum_congr rfl; intro k _
  unfold vec; ring


variable (B : SignBank) (ok : ∀ i, signRow B i = true)

include ok in
theorem _root_.Clock0905Private.SignStep.node (i : Fin 233) :
    B[i].amp ≤ grid0905[i] ∧ B[i].amp + grid0905[i] ≤ 10^8 ∧ B[i].features.length ≤ 32 :=
  of_decide_eq_true (Bool.and_eq_true_iff.mp (ok i)).1

def amp (i : Fin 233) : ℝ := (B[i].amp:ℝ)/10^8
def c (i : Fin 233) : ℝ := (B[i].constant:ℝ)/10^8
def axes (i : Fin 233) := vec B[i].features

include ok
theorem amp_bounds (i : Fin 233) : 0 ≤ amp B i ∧ amp B i ≤ gridX i ∧ amp B i ≤ 1-gridX i := by
  obtain ⟨h,k,_⟩ := node B ok i
  have a := Nat.cast_le (α:=ℝ).mpr h
  have b : (B[i].amp:ℝ)+grid0905[i] ≤ 100000000 := by exact_mod_cast k
  unfold amp gridX; exact ⟨by positivity,by linarith only [a],by linarith only [b]⟩

theorem _root_.Clock0905Private.SignStep.linear (i j : Fin 233) :
    2*(10^16:ℝ)*kernelFloor (c B) (axes B) i j =
      (2*(10^8:ℤ)*(B[i].constant+B[j].constant)-distZ B[i].features B[j].features:ℤ) := by
  have e := sign_dist B[i].features B[j].features (node B ok i).2.2 (node B ok j).2.2
  unfold halfDist at e
  push_cast at e ⊢
  unfold kernelFloor distanceHalf c axes
  change _ / _ = _ at e
  norm_num only [unit,Nat.cast_ofNat] at e
  linarith only [e]

theorem _root_.Clock0905Private.SignStep.ordered (i j : Fin 233) (le : i ≤ j) :
    kernelFloor (c B) (axes B) i j ≤ binEntropy (gridX i*gridX j+amp B i*amp B j) := by
  have hi : j.val-i.val < 233-i.val := by omega
  have h := List.all_eq_true.mp (Bool.and_eq_true_iff.mp (ok i)).2
    (j.val-i.val) (List.mem_range.mpr hi)
  simp only [Nat.add_sub_of_le (show i.val ≤ j.val from le)] at h
  have bj : B.toArray[j.val]! = B[j] := by rw [getElem!_pos]; rfl
  have xj : grid0905.toArray[j.val]! = grid0905[j] := by rw [getElem!_pos]; rfl
  rw [bj,xj] at h
  rcases Bool.or_eq_true_iff.mp h with neg|pass
  · have g := (Int.cast_le (R:=ℝ)).mpr (of_decide_eq_true neg)
    rw [← linear B ok,Int.cast_zero] at g
    have ip := amp_bounds B ok i
    have jp := amp_bounds B ok j
    apply le_trans (show kernelFloor (c B) (axes B) i j ≤ 0 by linarith only [g])
    apply binEntropy_nonneg (add_nonneg (mul_nonneg (grid_range i).1 (grid_range j).1) (mul_nonneg ip.1 jp.1))
    have z := mul_le_mul ip.2.1 jp.2.2 jp.1 (grid_range i).1
    linarith only [z,(grid_range i).2]
  · have g := entropyTest_sound pass
    change ((2*(10^8:ℤ)*(B[i].constant+B[j].constant)-distZ B[i].features B[j].features:ℤ):ℝ) ≤ _ at g
    rw [← linear B ok] at g
    push_cast at g
    have eq : gridX i*gridX j+amp B i*amp B j =
        ((grid0905[i]:ℝ)*grid0905[j]+B[i].amp*B[j].amp)/10000000000000000 := by
      unfold gridX amp; ring
    rw [eq]; linarith only [g]

theorem pair (i j : Fin 233) :
    kernelFloor (c B) (axes B) i j ≤ binEntropy (gridX i*gridX j+amp B i*amp B j) := by
  rcases le_total i j with h|h
  · exact ordered B ok i j h
  · have e : distanceHalf (axes B) i j = distanceHalf (axes B) j i := by
      apply sum_congr rfl; intro k _; ring
    simpa only [kernelFloor,e,add_comm (c B j),mul_comm (gridX j),mul_comm (amp B j)] using ordered B ok j i h

end
end Frankl.Clock0905.Sign

namespace Frankl.Clock0905
open Finset History Real Grid
noncomputable section

def centerOK (B : SignBank) (z : List ℤ) (old : IntTable) (i : Fin 233) : Bool :=
  decide (10^6 * old.get i.val ≤ 2*(10^8:ℤ)*B[i].constant-distZ B[i].features z)

theorem sign_step (B : SignBank) (ok : ∀ i, signRow B i = true) (z : List ℤ) (len : z.length ≤ 32)
    {old new : IntTable} (floors : ∀ i, centerOK B z old i = true) (W : LiftWitness old new) :
    PhysicalTable new := by
  have h := sign_allowed _ (Sign.amp_bounds B ok)
  apply W.physical (signFeature (Sign.amp B)) (Sign.c B) (Sign.axes B) (Sign.vec z) h.1 h.2
  · simpa only [signDot] using Sign.pair B ok
  · intro i
    have q := (Int.cast_le (R:=ℝ)).mpr (of_decide_eq_true (floors i))
    have hl := (of_decide_eq_true (Bool.and_eq_true_iff.mp (ok i)).1).2.2
    have e := Sign.sign_dist B[i].features z hl len
    unfold halfDist at e
    rw [← sum_div] at e
    push_cast at q e
    norm_num only [unit,Nat.cast_ofNat] at e
    unfold tangent Sign.c Sign.axes
    linarith only [q,e]

end
end Frankl.Clock0905
