import Mathlib

namespace FourTraceMoments

noncomputable def Q (m v h : ℕ) : ℝ := (v.choose h : ℝ) / (m.choose h : ℝ)

private theorem choose_step (n h : ℕ) :
    ((n.choose (h+1) : ℕ) : ℝ) * (h+1) = (n.choose h : ℝ) * ((n:ℝ)-h) := by
  by_cases he : h ≤ n
  · exact_mod_cast (by simpa using Nat.choose_succ_right_eq n h :
        n.choose (h+1) * (h+1) = n.choose h * (n-h))
  · rw [Nat.choose_eq_zero_of_lt (by omega), Nat.choose_eq_zero_of_lt (by omega)]
    simp

theorem recurrence {m v h : ℕ} (hm : h < m) :
    ((m:ℝ)-h) * (Q m v h-Q m v (h+1)) =
      ((m:ℝ)-v) * (v.choose h : ℝ) / (m.choose h : ℝ) := by
  have pos : (0:ℝ) < m.choose h := by exact_mod_cast Nat.choose_pos hm.le
  have pos' : (0:ℝ) < m.choose (h+1) := by exact_mod_cast Nat.choose_pos hm
  have hh : (0:ℝ) < (h:ℝ)+1 := by positivity
  have den := choose_step m h
  have num := choose_step v h
  unfold Q
  field_simp
  nlinarith only [congrArg (fun z : ℝ => z * (v.choose (h+1) : ℝ)) den,
    congrArg (fun z : ℝ => z * (m.choose (h+1) : ℝ)) num]

private theorem scaled_choose (v k : ℕ) (hv : 0 < v) :
    (v.choose (k+1) : ℝ) * (k+1) = (v:ℝ) * ((v-1).choose k : ℝ) := by
  obtain ⟨a,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hv.ne'
  exact_mod_cast (Nat.add_one_mul_choose_eq a k).symm

/-- Finite-population analogue of two positive absence moments minus one
moment on a smaller absence event. -/
theorem antitone_step (m a b c h : ℕ) (hc : 0 < c) (hca : c ≤ a) (hcb : c ≤ b)
    (ha : a ≤ m) (hb : b ≤ m) (hh : 1 ≤ h) (hm : h < m)
    (U V W : ℝ) (hu : 0 ≤ U) (hv : 0 ≤ V)
    (first : W*c*((m:ℝ)-c) ≤ U*a*((m:ℝ)-a)+V*b*((m:ℝ)-b)) :
    U*Q m a (h+1)+V*Q m b (h+1)-W*Q m c (h+1) ≤
      U*Q m a h+V*Q m b h-W*Q m c h := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : h≠0)
  have fm : (0:ℝ) < (m:ℝ)-(k+1) := sub_pos.mpr (by exact_mod_cast hm)
  have dd : (0:ℝ) < m.choose (k+1) := by exact_mod_cast Nat.choose_pos hm.le
  have positive (v : ℕ) (cv : c ≤ v) (vm : v ≤ m) (w : ℝ) (hw : 0 ≤ w) :
      w * v * ((m:ℝ)-v) * ((c-1).choose k : ℝ) ≤
      w * ((m:ℝ)-v) * (v.choose (k+1) : ℝ) * (k+1) := by
    have le : (((c-1).choose k : ℕ) : ℝ) ≤ (v-1).choose k := by
      exact_mod_cast Nat.choose_le_choose k (by omega : c-1 ≤ v-1)
    have lv : (v:ℝ) ≤ m := by exact_mod_cast vm
    have weight : 0 ≤ w * v * ((m:ℝ)-v) := by positivity
    have prod := mul_le_mul_of_nonneg_left le weight
    have sc := scaled_choose v k (by omega)
    nlinarith only [prod,congrArg (fun t : ℝ => w*((m:ℝ)-v)*t) sc]
  have f := mul_le_mul_of_nonneg_right first
    (by positivity : (0:ℝ) ≤ (c-1).choose k)
  have m1 := positive a hca ha U hu
  have m2 := positive b hcb hb V hv
  have sc := scaled_choose c k hc
  have pre : W*((m:ℝ)-c)*(c.choose (k+1):ℝ) ≤
      U*((m:ℝ)-a)*(a.choose (k+1):ℝ)+V*((m:ℝ)-b)*(b.choose (k+1):ℝ) := by
    apply (le_of_mul_le_mul_right _ (by positivity : (0:ℝ)<(k:ℝ)+1))
    nlinarith only [f,m1,m2,congrArg (fun t : ℝ => W*((m:ℝ)-c)*t) sc]
  have rr (v : ℕ) := eq_div_iff dd.ne' |>.mp (recurrence (v:=v) hm)
  simp only [Nat.cast_add,Nat.cast_one] at rr
  have scale := mul_pos fm dd
  apply (le_of_mul_le_mul_right _ scale)
  nlinarith only [pre,congrArg (fun t : ℝ => U*t) (rr a),
    congrArg (fun t : ℝ => V*t) (rr b),congrArg (fun t : ℝ => W*t) (rr c)]


noncomputable def moment (m a b c : ℕ) (U V W : ℝ) (h : ℕ) : ℝ :=
  U*Q m a h+V*Q m b h-W*Q m c h

noncomputable def iidTwo (m a b c : ℕ) (U V W : ℝ) : ℝ :=
  U*((a:ℝ)/m)^2+V*((b:ℝ)/m)^2-W*((c:ℝ)/m)^2

private theorem two_formula (m v : ℕ) (hm : 1 < m) :
    Q m v 2 = (v:ℝ)*((v:ℝ)-1)/((m:ℝ)*((m:ℝ)-1)) := by
  have rr := recurrence (v:=v) (h:=1) hm
  have pos : (1:ℝ) < m := by exact_mod_cast hm
  have r1 : Q m v 1 = (v:ℝ)/m := by simp [Q]
  rw [r1] at rr
  simp only [Nat.cast_one,Nat.choose_one_right] at rr
  apply (eq_div_iff (by positivity : (m:ℝ)*((m:ℝ)-1) ≠ 0)).mpr
  field_simp at rr
  nlinarith only [rr]

theorem all_le_iidTwo (m a b c h : ℕ) (hm : 1 < m) (hnt : h ≤ m) (hh : 2 ≤ h)
    (hc : 0 < c) (hca : c ≤ a) (hcb : c ≤ b) (ha : a ≤ m) (hb : b ≤ m)
    (U V W : ℝ) (hu : 0 ≤ U) (hv : 0 ≤ V)
    (first : W*c*((m:ℝ)-c) ≤ U*a*((m:ℝ)-a)+V*b*((m:ℝ)-b)) :
    moment m a b c U V W h ≤ iidTwo m a b c U V W := by
  have base : moment m a b c U V W 2 ≤ iidTwo m a b c U V W := by
    unfold moment iidTwo
    rw [two_formula m a hm,two_formula m b hm,two_formula m c hm]
    have pos : (1:ℝ) < m := by exact_mod_cast hm
    field_simp
    nlinarith only [first]
  induction h,hh using Nat.le_induction with
  | base => exact base
  | succ k hk ih =>
    exact (antitone_step m a b c k hc hca hcb ha hb (by omega) (by omega)
      U V W hu hv first).trans (ih (by omega))

#print axioms all_le_iidTwo
#print axioms antitone_step
end FourTraceMoments
