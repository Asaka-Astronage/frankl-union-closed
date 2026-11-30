module

public import GridRounding

@[expose] public section

namespace Frankl.GridRounding
open Mesh Certificate Certificate.Data Real Set
noncomputable section

def successor (n : N) : N := ⟨min (n.val+1) 140,by omega⟩
def predecessor (n : N) : N := ⟨n.val-1,by omega⟩
def nodePenalty (n m : N) := penalty (ratio (x (successor n)) (x (predecessor m)))
def charge (k b : ℕ) (n m : N) := nodePenalty n m*(height k b n:ℝ)^2
def curve (k b : ℕ) (n m : N) : ℝ := (productLo n m:ℝ)-charge k b n m-charge k b m n-
  ((high n-lower n)+(high m-lower m))/2

namespace Cell
variable {q s : ℝ} (C : Cell q) (B : Cell s)

theorem support_mono {f g : N → ℝ} (bound : ∀ a : Bool, f (C.node a)≤g (C.node a)) :
    C.law.mean f ≤ C.law.mean g := by
  rw [C.mean,C.mean]
  exact add_le_add (mul_le_mul_of_nonneg_left (bound false) (sub_nonneg.mpr C.parameter.2))
    (mul_le_mul_of_nonneg_left (bound true) C.parameter.1)

theorem range : q ∈ Icc (x C.idx.castSucc) (x C.idx.succ) := by
  have h := x_strict (Fin.castSucc_lt_succ (i:=C.idx))
  have eq := C.exact_rate
  unfold mix at eq
  exact ⟨by nlinarith only [eq,mul_nonneg C.parameter.1 (sub_nonneg.mpr h.le)],
    by nlinarith only [eq,mul_nonneg (sub_nonneg.mpr C.parameter.2) (sub_nonneg.mpr h.le)]⟩

def commonPenalty := penalty (ratio (x C.idx.succ) (x B.idx.castSucc))

theorem node_penalty_ge (a c : Bool) : C.commonPenalty B ≤ nodePenalty (C.node a) (B.node c) := by
  have up : C.idx.succ ≤ successor (C.node a) := by
    cases a <;> change C.idx.val+1 ≤ min _ 140 <;> simp [node]
  have lo : predecessor (B.node c) ≤ B.idx.castSucc := by
    cases c <;> change _ - 1 ≤ B.idx.val <;> simp [node]
  have ly : x B.idx.castSucc < 1 := (x_strict (Fin.castSucc_lt_succ (i:=B.idx))).trans_le (x_range _).2
  have small : x C.idx.succ*x B.idx.castSucc < 1 :=
    (mul_le_of_le_one_left (x_range _).1 (x_range _).2).trans_lt ly
  have cmp := ratio_mono_cell (x_range (successor (C.node a))) (x_range (predecessor (B.node c)))
    ⟨(x_range _).1,x_strict.monotone up⟩ (x_strict.monotone lo) small
  exact max_le_max_left _ (sub_le_sub_left cmp _)

theorem surplus_left {y : ℝ} (hy : y ∈ Icc (x B.idx.castSucc) 1) :
    C.law.mean (fun n => surplus (x n) y) ≤ surplus q y+
      C.commonPenalty B*(binEntropy q-C.law.mean (binEntropy ∘ x)) := by
  have h := surplus_mix C.parameter (x_range C.idx.castSucc).1 (x_range C.idx.succ).2
    (x_strict (Fin.castSucc_lt_succ (i:=C.idx))).le (x_range B.idx.castSucc) hy
  unfold gap at h
  rw [C.exact_rate] at h
  rw [C.mean,C.mean]
  dsimp only [Function.comp_apply,commonPenalty]
  linarith only [h]

theorem surplus_right (a : Bool) :
    B.law.mean (fun m => surplus (x (C.node a)) (x m)) ≤ surplus (x (C.node a)) s+
      B.commonPenalty C*(binEntropy s-B.law.mean (binEntropy ∘ x)) := by
  have hl : x C.idx.castSucc ≤ x (C.node a) := by
    cases a
    · exact le_rfl
    · exact (x_strict (Fin.castSucc_lt_succ (i:=C.idx))).le
  have h := B.surplus_left C (y:=x (C.node a)) ⟨hl,(x_range _).2⟩
  have sym (a b : ℝ) : surplus a b=surplus b a := by unfold surplus; rw [mul_comm,add_comm]
  simpa only [sym _ (x (C.node a))] using h

/-- The two orientations first pay a common error for their actual cells. Only then
is the profile transported to each possible pair of rounded endpoints. -/
theorem curve_bound {k b : ℕ} (mem : k∈activeProfiles) (stage : b<4) :
    C.law.mean (fun n => B.law.mean (fun m => curve k b n m-(lower n+lower m)/2)) ≤ surplus q s := by
  let dx := C.commonPenalty B * (binEntropy q-C.law.mean (binEntropy ∘ x))
  let dy := B.commonPenalty C * (binEntropy s-B.law.mean (binEntropy ∘ x))
  let ax := C.commonPenalty B * C.law.mean (fun n => (height k b n:ℝ)^2)
  let ay := B.commonPenalty C * B.law.mean (fun m => (height k b m:ℝ)^2)
  have px : dx ≤ ax := mul_le_mul_of_nonneg_left (C.gap_profile mem stage) (le_max_left ..)
  have py : dy ≤ ay := mul_le_mul_of_nonneg_left (B.gap_profile mem stage) (le_max_left ..)
  have h1 : C.law.mean (fun n => surplus (x n) s) ≤ surplus q s+dx :=
    C.surplus_left B ⟨B.range.1,B.range.2.trans (x_range _).2⟩
  have h2 : C.law.mean (fun n => B.law.mean (fun m => surplus (x n) (x m))) ≤
      C.law.mean (fun n => surplus (x n) s+dy) :=
    C.support_mono (fun a => C.surplus_right B a)
  rw [Law.mean_add,Law.mean_const] at h2
  have pt (a c : Bool) :
      curve k b (C.node a) (B.node c)-(lower (C.node a)+lower (B.node c))/2 ≤
      surplus (x (C.node a)) (x (B.node c)) - C.commonPenalty B*(height k b (C.node a):ℝ)^2 -
        B.commonPenalty C*(height k b (B.node c):ℝ)^2 := by
    have cx := mul_le_mul_of_nonneg_right (C.node_penalty_ge B a c) (sq_nonneg (height k b (C.node a):ℝ))
    have cy := mul_le_mul_of_nonneg_right (B.node_penalty_ge C c a) (sq_nonneg (height k b (B.node c):ℝ))
    unfold curve charge surplus
    linarith only [cx,cy,product_bound (C.node a) (B.node c),(bracket (C.node a)).2.1,(bracket (B.node c)).2.1]
  have total := C.support_mono (f:=fun n => B.law.mean (fun m => curve k b n m-(lower n+lower m)/2))
    (g:=fun n => B.law.mean (fun m => surplus (x n) (x m) - C.commonPenalty B*(height k b n:ℝ)^2 -
      B.commonPenalty C*(height k b m:ℝ)^2)) (fun a => B.support_mono (pt a))
  simp only [Law.mean_sub,Law.mean_const,Law.mean_smul] at total
  change _ ≤ _-ax-ay at total
  simp only [Law.mean_sub]
  linarith only [px,py,h1,h2,total]

end Cell
end
end Frankl.GridRounding
#print axioms Frankl.GridRounding.Cell.curve_bound
