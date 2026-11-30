module

public import CertData.IndexAll
public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
open Finset

private theorem allAt {n : ℕ} {f : ℕ → Bool} (h : (List.range n).all f = true) (i : ℕ) (hi : i<n) :
    f i = true := List.all_eq_true.mp h i (List.mem_range.mpr hi)

private theorem key_bound (v : Var) (p : Port) (hp : p ∈ ports v) : p.key<1140 := by
  cases v with
  | w b i j =>
    simp only [ports,wPorts,List.mem_cons,List.not_mem_nil,or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl <;>
      simp only [globalKey,directedKey,localKey] <;> omega
  | gamma s k i =>
    simp only [ports,List.mem_cons,List.not_mem_nil,or_false] at hp
    rcases hp with rfl | rfl <;> simp only [binKey,nodeKey] <;> omega
  | reward s k => simp only [ports,List.mem_singleton] at hp; subst p; simp only [rewardKey]; omega
  | g b => simp only [ports,List.mem_singleton] at hp; subst p; simp only [gainKey]; omega
  | low t => simp only [ports,List.mem_singleton] at hp; subst p; simp only [lowKey]; omega

theorem gathered_exact (v : Var) :
    amount (ports v) = column (value tables) ports (packed rows) v := by
  apply compiled_eq
  intro p hp
  exact of_decide_eq_true (allAt indexAll _ (key_bound v p hp))

private theorem w_floor (all_w : ∀ b : Fin 4, (List.range 141).all (wTest b) = true) (b : Fin 4) (i j : ℕ) (le : i≤j) (endp : j<141) :
    (-4096:ℚ) ≤ amount (wPorts b i j) := by
  have row := allAt (all_w b) i (by omega)
  let d := j-i
  let c := d/8
  let k := d%8
  have dec : d=8*c+k := (Nat.div_add_mod d 8).symm
  have rangeC : c < (141-i+7)/8 := by dsimp [c,d]; omega
  have rangeK : k < min 8 (141-(i+8*c)) := by dsimp [k,c,d]; omega
  have chunk := allAt (f:=wChunk b i) row c rangeC
  have h := of_decide_eq_true (allAt (f:=fun z => decide ((-4096:ℚ) ≤ amount (wPorts b i (i+8*c+z))))
    chunk k rangeK)
  simpa only [show i+8*c+k=j by dsimp [d] at dec; omega] using h

theorem floor_of_checks (all_w : ∀ b : Fin 4, (List.range 141).all (wTest b) = true)
    (all_gamma : ∀ s : Fin 3, (List.range 23).all (gammaTest s) = true) (v : Var) : (-4096:ℚ) ≤ column (value tables) ports (packed rows) v := by
  rw [← gathered_exact]
  cases v with
  | w b i j =>
    exact w_floor all_w b _ _ ((min_le_left ..).trans (le_max_left ..)) (max_lt i.isLt j.isLt)
  | gamma s k i =>
    have row := allAt (all_gamma s) k k.isLt
    exact of_decide_eq_true (allAt (f:=fun n => decide ((-4096:ℚ) ≤
      amount [⟨binKey s k,n,0,1⟩,⟨nodeKey s n,n,0,1⟩])) row i i.isLt)
  | reward s k =>
    exact of_decide_eq_true (allAt (f:=fun k => singletonTest (rewardKey s k))
      (allAt rewardSmall s s.isLt) k k.isLt)
  | g b => exact of_decide_eq_true (allAt (f:=fun b => singletonTest (gainKey b)) gainSmall b b.isLt)
  | low t => exact of_decide_eq_true (allAt (f:=fun t => singletonTest (lowKey t)) lowSmall t t.isLt)

end Frankl.Certificate.Data
