module

public import Primal

@[expose] public section

namespace Frankl.Certificate
open Finset
noncomputable section
variable (z : Var → ℝ)

def W (b : B) (f : N → N → ℝ) := ∑ i, ∑ j, f i j*z (.w b i j)
def Gm (s : S) (k : K) (f : N → ℝ) := ∑ n, f n*z (.gamma s k n)

def avg (f : N → N → ℝ) (i j : N) := (f i j+f j i)/2

theorem avg_sorted (f : N → N → ℝ) (i j : N) :
    avg f (min i j) (max i j) = avg f i j := by
  rcases le_total i j with h | h
  · rw [min_eq_left h,max_eq_right h]
  · rw [min_eq_right h,max_eq_left h]; unfold avg; rw [add_comm]

private theorem only_w (b : B) (g : N → N → ℚ) :
    linear z (fun | .w c i j => if c=b then g i j else 0 | _ => 0) =
      W z b (fun i j => (g i j:ℝ)) := by
  unfold linear; rw [sum_cases]
  simp [W,apply_ite (fun q : ℚ => (q:ℝ)),ite_mul,sum_ite_irrel]

private theorem only_gamma (s : S) (k : K) (g : N → ℚ) :
    linear z (fun | .gamma t u i => if t=s ∧ u=k then g i else 0 | _ => 0) =
      Gm z s k (fun i => (g i:ℝ)) := by
  unfold linear; rw [sum_cases]
  simp [Gm,ite_and,apply_ite (fun q : ℚ => (q:ℝ)),ite_mul,sum_ite_irrel]

theorem tap_global (b : B) (f : ℕ → ℕ → ℚ) :
    tap z (.global b) f = W z b (fun i j => (f (min i j) (max i j) : ℝ)) := by
  rw [← only_w z b (fun i j => f (min i j) (max i j))]
  unfold tap; congr 1; funext v
  cases v <;> simp [hitSum,hits,hitW]

theorem tap_directed (b : B) (f : ℕ → ℕ → ℚ) :
    tap z (.directed b) f = W z b (avg (fun i j => (f i j : ℝ))) := by
  let g (i j : N) := f i j/2+f j i/2
  have eq : hitSum (.directed b) f = (fun | .w c i j => if c=b then g (min i j) (max i j) else 0 | _ => 0) := by
    funext v; cases v with
    | w c i j => by_cases h : c=b <;> simp [hitSum,hits,hitW,h,g,div_eq_inv_mul]
    | _ => simp [hitSum,hits]
  rw [tap,eq,only_w]
  congr 1; funext i j
  calc
    _ = avg (fun i j => (f i j : ℝ)) (min i j) (max i j) := by dsimp [g,avg]; push_cast; ring
    _ = _ := avg_sorted .. 

theorem tap_local (b : B) (n : N) (f : ℕ → ℕ → ℚ) :
    tap z (.localW b n) f = W z b (avg (fun i j => if i=n then (f j i : ℝ) else 0)) := by
  let a (i j : N) := if i=n then f j i else 0
  let g (i j : N) := a i j/2+a j i/2
  have eq : hitSum (.localW b n) f = (fun | .w c i j => if c=b then g (min i j) (max i j) else 0 | _ => 0) := by
    funext v; cases v with
    | w c i j =>
      by_cases h : c=b <;> simp [hitSum,hits,hitW,h,g,a,div_eq_inv_mul,mul_ite]
    | _ => simp [hitSum,hits]
  rw [tap,eq,only_w]
  congr 1; funext i j
  calc
    _ = avg (fun i j => if i=n then (f j i : ℝ) else 0) (min i j) (max i j) := by
      dsimp [g,a,avg]; push_cast; split_ifs <;> push_cast <;> ring
    _ = _ := avg_sorted .. 

theorem tap_bin (s : S) (k : K) (f : ℕ → ℕ → ℚ) :
    tap z (.bin s k) f = Gm z s k (fun n => (f n 0 : ℝ)) := by
  rw [← only_gamma z s k (fun n => f n 0)]
  unfold tap; congr 1; funext v; cases v <;> simp [hitSum,hits,hitW]

theorem tap_node (s : S) (n : N) (f : ℕ → ℕ → ℚ) :
    tap z (.node s n) f = ∑ k, (f n 0:ℝ)*z (.gamma s k n) := by
  unfold tap linear; rw [sum_cases]
  simp [hitSum,hits,hitW,ite_and,apply_ite (fun q : ℚ => (q:ℝ)),ite_mul,sum_ite_irrel]

theorem tap_reward (s : S) (k : K) (f : ℕ → ℕ → ℚ) :
    tap z (.reward s k) f = (f 0 0:ℝ)*z (.reward s k) := by
  unfold tap linear; rw [sum_cases]
  simp [hitSum,hits,hitW,ite_and,apply_ite (fun q : ℚ => (q:ℝ)),ite_mul,sum_ite_irrel]

theorem tap_gain (b : B) (f : ℕ → ℕ → ℚ) :
    tap z (.gain b) f = (f 0 0:ℝ)*z (.g b) := by
  unfold tap linear; rw [sum_cases]
  simp [hitSum,hits,hitW,apply_ite (fun q : ℚ => (q:ℝ)),ite_mul]

theorem tap_low (k : Fin 3) (f : ℕ → ℕ → ℚ) :
    tap z (.low k) f = (f 0 0:ℝ)*z (.low k) := by
  unfold tap linear; rw [sum_cases]
  simp [hitSum,hits,hitW,apply_ite (fun q : ℚ => (q:ℝ)),ite_mul]

end
end Frankl.Certificate
#print axioms Frankl.Certificate.tap_local
