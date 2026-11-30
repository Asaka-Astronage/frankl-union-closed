module

public import CurveRounding

@[expose] public section

namespace Frankl.GridRounding
open Mesh Certificate Certificate.Data Real Set
noncomputable section

def phi (u x : ℝ) := max 0 (x-u)
def old (u : ℚ) (n : N) : ℝ := beforeHinge (fun t => (pt t).xQ) u n
def stopLine (u : ℚ) (k : Fin 23) (x : ℝ) : ℝ :=
  let l : ℝ := edge k
  let r : ℝ := edge (k.val+1)
  if (u:ℝ)≤l then x-u else if (u:ℝ)<r then (x-l)*(r-u)/(r-l) else 0

def loss (u l x r : ℝ) : ℝ :=
  if l<u ∧ u<x then (u-l)*(x-u)/(x-l) else if x<u ∧ u<r then (u-x)*(r-u)/(r-x) else 0

private theorem loss_nonneg (u l x r : ℝ) : 0≤loss u l x r := by
  unfold loss
  split_ifs with h g
  · exact div_nonneg (mul_nonneg (sub_nonneg.mpr h.1.le) (sub_nonneg.mpr h.2.le)) (sub_nonneg.mpr (h.1.trans h.2).le)
  · exact div_nonneg (mul_nonneg (sub_nonneg.mpr g.1.le) (sub_nonneg.mpr g.2.le)) (sub_nonneg.mpr (g.1.trans g.2).le)
  · rfl

def prev (n : N) : N := ⟨n.val-1,by omega⟩
def nxt (n : N) : N := ⟨min (n.val+1) 140,by omega⟩

private theorem old_eq (u : ℚ) (n : N) :
    old u n = phi u (x n)-loss u (x (prev n)) (x n) (x (nxt n)) := by
  unfold old beforeHinge hinge phi loss x prev nxt
  simp only [Rat.cast_sub,Rat.cast_max,Rat.cast_zero,Rat.cast_lt]
  split_ifs <;> simp [eta]

theorem old_le (u : ℚ) (n : N) : old u n ≤ phi u (x n) := by
  rw [old_eq]; exact sub_le_self _ (loss_nonneg ..)

private theorem crossing {l r u t : ℝ} (ltu : l<u) (utr : u<r) (ht : t∈Icc (0:ℝ) 1) :
    mix t (phi u l) (phi u r) - (u-l)*(r-u)/(r-l) ≤ phi u (mix t l r) := by
  rw [phi,max_eq_left (sub_nonpos.mpr ltu.le),phi,max_eq_right (sub_nonneg.mpr utr.le)]
  let q := mix t l r
  have dp := sub_pos.mpr (ltu.trans utr)
  rcases le_total q u with h | h
  · change _ ≤ max 0 (q-u)
    rw [max_eq_left (sub_nonpos.mpr h)]
    dsimp [q,mix] at h ⊢
    apply sub_nonpos.mpr
    apply (le_div_iff₀ dp).mpr
    nlinarith only [mul_le_mul_of_nonneg_right h (sub_nonneg.mpr utr.le)]
  · change _ ≤ max 0 (q-u)
    rw [max_eq_right (sub_nonneg.mpr h)]
    apply (sub_le_iff_le_add).mpr
    rw [← sub_le_iff_le_add',le_div_iff₀ dp]
    dsimp [q,mix] at h ⊢
    nlinarith only [mul_le_mul_of_nonneg_right h (sub_nonneg.mpr ltu.le)]

theorem old_cell {q : ℝ} (C : Cell q) (u : ℚ) : C.law.mean (old u) ≤ phi u q := by
  let a := C.idx.castSucc
  let b := C.idx.succ
  let l := x a
  let r := x b
  have lr : l<r := x_strict (Fin.castSucc_lt_succ (i:=C.idx))
  have eq : mix C.t l r=q := C.exact_rate
  have interval := C.range
  change l≤q ∧ q≤r at interval
  rcases le_or_gt (u:ℝ) l with ul | lu
  · apply (C.law.mean_mono (old_le u)).trans
    rw [C.mean]
    change mix C.t (phi u l) (phi u r) ≤ phi u q
    simp only [phi,max_eq_right (sub_nonneg.mpr ul),max_eq_right (sub_nonneg.mpr (ul.trans lr.le)),
      max_eq_right (sub_nonneg.mpr (ul.trans interval.1))]
    unfold mix at *; linarith only [eq]
  rcases le_or_gt r (u:ℝ) with ru | ur
  · apply (C.law.mean_mono (old_le u)).trans
    rw [C.mean]
    change mix C.t (phi u l) (phi u r) ≤ phi u q
    simp [phi,max_eq_left (sub_nonpos.mpr (lr.le.trans ru)),max_eq_left (sub_nonpos.mpr ru),
      max_eq_left (sub_nonpos.mpr (interval.2.trans ru)),mix]
  have nA : nxt a=b := by ext; dsimp [nxt,a,b]; omega
  have pB : prev b=a := by ext; simp [prev,a,b]
  let e := ((u:ℝ)-l)*(r-u)/(r-l)
  have ea : old u a=phi u l-e := by
    rw [old_eq,nA]
    change _-loss u _ l r=_
    rw [loss,if_neg (show ¬(_ < (u:ℝ) ∧ (u:ℝ)<l) by intro h; linarith only [h.2,lu]),if_pos ⟨lu,ur⟩]
  have eb : old u b=phi u r-e := by
    rw [old_eq,pB]
    change _-loss u l r _=_
    rw [loss,if_pos ⟨lu,ur⟩]
  rw [C.mean]; change mix C.t (old u a) (old u b) ≤ phi u q
  rw [ea,eb]
  have cr := crossing lu ur C.parameter
  rw [eq] at cr
  change mix C.t (phi u l) (phi u r)-e ≤ _ at cr
  unfold mix at *; linarith only [cr]

theorem chord_above (u : ℚ) (k : Fin 23) {q : ℝ}
    (bounds : q∈Icc (edge k : ℝ) (edge (k.val+1) : ℝ)) :
    phi u q ≤ stopLine u k q := by
  let l : ℝ := edge k
  let r : ℝ := edge (k.val+1)
  change max 0 (q-u) ≤ if (u:ℝ)≤l then q-u else if (u:ℝ)<r then (q-l)*(r-u)/(r-l) else 0
  change l≤q ∧ q≤r at bounds
  split_ifs with h g
  · exact max_le (sub_nonneg.mpr (h.trans bounds.1)) le_rfl
  · have lt : l<(u:ℝ) := lt_of_not_ge h
    have pos := sub_pos.mpr (lt.trans g)
    apply max_le (div_nonneg (mul_nonneg (sub_nonneg.mpr bounds.1) (sub_nonneg.mpr g.le)) pos.le)
    apply (le_div_iff₀ pos).mpr
    nlinarith only [mul_nonneg (sub_nonneg.mpr bounds.2) (sub_nonneg.mpr lt.le)]
  · exact max_le le_rfl (sub_nonpos.mpr (bounds.2.trans (le_of_not_gt g)))

theorem mean_chord {ι : Type*} [Fintype ι] (p : Law ι) (g : ι → ℝ) (u : ℚ) (k : Fin 23) :
    p.mean (fun i => stopLine u k (g i))=stopLine u k (p.mean g) := by
  dsimp only [stopLine]
  split_ifs
  · simp only [Law.mean_sub,Law.mean_const]
  · let a : ℝ := ((edge (k.val+1):ℝ)-u)/((edge (k.val+1):ℝ)-edge k)
    have eq (y : ℝ) : (y-(edge k:ℝ))*((edge (k.val+1):ℝ)-u)/((edge (k.val+1):ℝ)-edge k)=
        a*(y-(edge k:ℝ)) := by dsimp [a]; ring
    simp only [eq,Law.mean_smul,Law.mean_sub,Law.mean_const]
  · simp

end
end Frankl.GridRounding
#print axioms Frankl.GridRounding.old_cell
#print axioms Frankl.GridRounding.chord_above
