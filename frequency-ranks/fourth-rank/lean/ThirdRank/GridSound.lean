import ThirdRank.Grid
import ThirdRank.Endpoints

namespace NagelRank.ThirdTable
open Real
set_option maxHeartbeats 800000

private theorem chord {l r x y : ℝ} (l0 : 0 ≤ l) (r1 : r ≤ 1)
    (y0 : 0 ≤ y) (y1 : y ≤ 1) (lx : l ≤ x) (xr : x ≤ r) (f : ℝ → ℝ)
    (aff : ∀ t : ℝ, f ((1-t)*l+t*r) = (1-t)*f l+t*f r)
    (left : f l ≤ 2*binEntropy (l*y)) (right : f r ≤ 2*binEntropy (r*y)) :
    f x ≤ 2*binEntropy (x*y) := by
  rcases (lx.trans xr).eq_or_lt with eq | lt
  · have : x=l := by linarith
    simpa [this] using left
  let t := (x-l)/(r-l)
  have t0 : 0 ≤ t := div_nonneg (sub_nonneg.mpr lx) (sub_pos.mpr lt).le
  have t1 : t ≤ 1 := (div_le_one (sub_pos.mpr lt)).2 (by linarith)
  have ht : (1-t)*l+t*r = x := by dsimp [t]; field_simp; ring
  have rng (s : ℝ) (hs : 0 ≤ s) (hs1 : s ≤ 1) : s*y ∈ Set.Icc (0:ℝ) 1 :=
    ⟨mul_nonneg hs y0,(mul_le_mul_of_nonneg_right hs1 y0).trans (by simpa using y1)⟩
  have z := strictConcave_binEntropy.concaveOn.2
    (rng l l0 (lx.trans (xr.trans r1))) (rng r (l0.trans (lx.trans xr)) r1)
    (sub_nonneg.mpr t1) t0 (show (1-t)+t=1 by ring)
  simp only [smul_eq_mul] at z
  rw [show (1-t)*(l*y)+t*(r*y)=x*y by rw [← ht]; ring] at z
  rw [← ht,aff]
  rw [ht]
  linarith only [mul_le_mul_of_nonneg_left left (sub_nonneg.mpr t1),
    mul_le_mul_of_nonneg_left right t0,z]

def ValidAffine (c : Certificate) : Prop :=
  0 ≤ c.slope ∧ c.slope ≤ 17/10 ∧ c.slope*(1/256)+c.intercept ≤ 0

noncomputable def ValidAt (c : Certificate) (x y : ℝ) : Prop :=
  ((c.slope:ℝ)*x+(c.intercept:ℝ))*binEntropy y +
  ((c.slope:ℝ)*y+(c.intercept:ℝ))*binEntropy x ≤ 2*binEntropy (x*y)

private theorem rect_sound {c : Certificate} (va : ValidAffine c)
    {l r u v : ℚ} (hl : 0 ≤ l) (hr : r ≤ 1) (hu : 0 ≤ u) (hv : v ≤ 1)
    (lr : l < r) (uv : u < v) (ck : rect c l r u v)
    {x y : ℝ} (hx : (l:ℝ) ≤ x) (hx' : x ≤ (r:ℝ))
    (hy : (u:ℝ) ≤ y) (hy' : y ≤ (v:ℝ)) : ValidAt c x y := by
  let B := max c.intercept (-c.slope*l)
  let C := max c.intercept (-c.slope*u)
  let f (x y : ℝ) := ((c.slope:ℝ)*x+(B:ℝ))*tangentR ((u+v)/2) y +
    ((c.slope:ℝ)*y+(C:ℝ))*tangentR ((l+r)/2) x
  have pt {a b : ℚ} (a0 : 0 ≤ a) (a1 : a ≤ 1) (b0 : 0 ≤ b) (b1 : b ≤ 1)
      (h : cornerTest c l r u v a b) : f a b ≤ 2*binEntropy ((a:ℝ)*b) := by
    have h' := of_decide_eq_true h
    have hh : f a b ≤ 2*((ent (a*b)).1:ℝ) := by
      dsimp only [f,B,C]
      simpa only [Rat.cast_add,Rat.cast_mul,tangent_cast,Rat.cast_ofNat] using
        (Rat.cast_le (K:=ℝ)).mpr h'
    have low := (ent_spec (mul_nonneg a0 b0) ((mul_le_mul_of_nonneg_right a1 b0).trans (by simpa using b1))).1
    rw [Rat.cast_mul] at low
    linarith
  simp only [rect,Bool.and_eq_true] at ck
  have ll := pt hl (lr.le.trans hr) hu (uv.le.trans hv) ck.1.1.1
  have lu := pt hl (lr.le.trans hr) (hu.trans uv.le) hv ck.1.1.2
  have rl := pt (hl.trans lr.le) hr hu (uv.le.trans hv) ck.1.2
  have ru := pt (hl.trans lr.le) hr (hu.trans uv.le) hv ck.2
  have l0 : (0:ℝ) ≤ l := by exact_mod_cast hl
  have r1 : (r:ℝ) ≤ 1 := by exact_mod_cast hr
  have u0 : (0:ℝ) ≤ u := by exact_mod_cast hu
  have v1 : (v:ℝ) ≤ 1 := by exact_mod_cast hv
  have x0 := l0.trans hx
  have x1 := hx'.trans r1
  have y0 := u0.trans hy
  have y1 := hy'.trans v1
  have side (a : ℝ) (a0 : 0 ≤ a) (a1 : a ≤ 1)
      (p : f a u ≤ 2*binEntropy (a*u)) (q : f a v ≤ 2*binEntropy (a*v)) :
      f a y ≤ 2*binEntropy (a*y) := by
    rw [mul_comm a y]
    apply chord u0 v1 a0 a1 hy hy' (f a)
    · intro t; dsimp [f,tangentR]; ring
    · simpa only [mul_comm a] using p
    · simpa only [mul_comm a] using q
  have upper := chord l0 r1 y0 y1 hx hx' (fun x => f x y)
    (fun t => by dsimp [f,tangentR]; ring)
    (side _ l0 (hx.trans x1) ll lu) (side _ (x0.trans hx') r1 rl ru)
  have aff_le {a : ℝ} {i : ℚ} (hi : (i:ℝ) ≤ a) :
      0 ≤ (c.slope:ℝ)*a+(max c.intercept (-c.slope*i):ℚ) := by
    have h : ((-c.slope*i:ℚ):ℝ) ≤ (max c.intercept (-c.slope*i):ℚ) := by exact_mod_cast le_max_right c.intercept (-c.slope*i)
    push_cast at h ⊢
    nlinarith only [h,mul_le_mul_of_nonneg_left hi ((Rat.cast_nonneg (K:=ℝ)).2 va.1)]
  have b_le : (c.intercept:ℝ) ≤ (B:ℝ) := by exact_mod_cast le_max_left c.intercept (-c.slope*l)
  have c_le : (c.intercept:ℝ) ≤ (C:ℝ) := by exact_mod_cast le_max_left c.intercept (-c.slope*u)
  have tx := tangent_spec (show 0 < (l+r)/2 by linarith) (show (l+r)/2 < 1 by linarith) x0 x1
  have ty := tangent_spec (show 0 < (u+v)/2 by linarith) (show (u+v)/2 < 1 by linarith) y0 y1
  exact (add_le_add (mul_le_mul (add_le_add (le_refl _) b_le) ty (binEntropy_nonneg y0 y1) (aff_le hx))
     (mul_le_mul (add_le_add (le_refl _) c_le) tx (binEntropy_nonneg x0 x1) (aff_le hy))).trans upper

private theorem small_left {c : Certificate} (va : ValidAffine c) {x y : ℝ}
    (x0 : 0 ≤ x) (x1 : x ≤ 1/256) (y0 : 0 ≤ y) (y1 : y ≤ 1) : ValidAt c x y := by
  have slope := (Rat.cast_nonneg (K:=ℝ)).2 va.1
  have coef : (c.slope:ℝ)*(1/256)+(c.intercept:ℝ) ≤ 0 := by simpa only [Rat.cast_add,Rat.cast_mul,Rat.cast_div,Rat.cast_one,Rat.cast_ofNat,Rat.cast_zero] using (Rat.cast_le (K:=ℝ)).mpr va.2.2
  have ub : (c.slope:ℝ) ≤ 17/10 := by simpa only [Rat.cast_div,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr va.2.1
  have intercept : (c.intercept:ℝ) ≤ 0 := by linarith
  have nn := binEntropy_nonneg y0 y1
  have xx : x ≤ 1 := by linarith
  have nn' := binEntropy_nonneg x0 xx
  -- At small x, the coefficient of H(y) is nonpositive. Concavity gives H(xy) ≥ y H(x).
  have h := strictConcave_binEntropy.concaveOn.2 (show (0:ℝ) ∈ Set.Icc 0 1 by norm_num)
    (show x ∈ Set.Icc (0:ℝ) 1 from ⟨x0,xx⟩) (sub_nonneg.mpr y1) y0 (show (1-y)+y=1 by ring)
  simp only [smul_eq_mul,binEntropy_zero,mul_zero,zero_add] at h
  rw [mul_comm y x] at h
  unfold ValidAt
  have lo : (c.slope:ℝ)*x+c.intercept ≤ 0 := by nlinarith only [coef,mul_le_mul_of_nonneg_left x1 slope]
  have hi : (c.slope:ℝ)*y+c.intercept ≤ 2*y := by nlinarith only [intercept,mul_le_mul_of_nonneg_right ub y0,y0]
  linarith only [h,mul_nonpos_of_nonpos_of_nonneg lo nn,mul_le_mul_of_nonneg_right hi nn']

private theorem big_corner {c : Certificate} (va : ValidAffine c) {x y : ℝ}
    (xl : 999999/1000000 ≤ x) (xr : x ≤ 1) (yl : 999999/1000000 ≤ y) (yr : y ≤ 1) : ValidAt c x y := by
  have slope := (Rat.cast_nonneg (K:=ℝ)).2 va.1
  have coef : (c.slope:ℝ)*(1/256)+(c.intercept:ℝ) ≤ 0 := by simpa only [Rat.cast_add,Rat.cast_mul,Rat.cast_div,Rat.cast_one,Rat.cast_ofNat,Rat.cast_zero] using (Rat.cast_le (K:=ℝ)).mpr va.2.2
  have ub : (c.slope:ℝ) ≤ 17/10 := by simpa only [Rat.cast_div,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr va.2.1
  have b : (c.intercept:ℝ) ≤ 0 := by linarith
  have step (z : ℝ) (hz : 0 ≤ z) : (c.slope:ℝ)*z+c.intercept ≤ 17/10*z := by
    linarith only [mul_le_mul_of_nonneg_right ub hz,b]
  have x0 : 0 ≤ x := by linarith
  have y0 : 0 ≤ y := by linarith
  unfold ValidAt
  linarith only [Endpoints.corner xl xr yl yr,mul_le_mul_of_nonneg_right (step x x0) (binEntropy_nonneg y0 yr),
    mul_le_mul_of_nonneg_right (step y y0) (binEntropy_nonneg x0 xr)]

theorem grid_sound {c : Certificate} (va : ValidAffine c) {l r u v : ℚ} {n : ℕ}
    (hl : 0 ≤ l) (hr : r ≤ 1) (hu : 0 ≤ u) (hv : v ≤ 1) (lr : l < r) (uv : u < v)
    (ck : grid c l r u v n) {x y : ℝ} (hx : (l:ℝ) ≤ x) (hx' : x ≤ (r:ℝ))
    (hy : (u:ℝ) ≤ y) (hy' : y ≤ (v:ℝ)) : ValidAt c x y := by
  induction n generalizing l r u v with
  | zero => contradiction
  | succ n ih =>
    simp only [grid,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq] at ck
    rcases ck with (((small | small) | big) | test) | sub
    · exact small_left va ((by exact_mod_cast hl : (0:ℝ)≤l).trans hx)
        (hx'.trans (by simpa only [Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr small)) ((by exact_mod_cast hu : (0:ℝ)≤u).trans hy)
        (hy'.trans (by exact_mod_cast hv))
    · have h := small_left (c:=c) va ((by exact_mod_cast hu : (0:ℝ)≤u).trans hy)
        (hy'.trans (by simpa only [Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr small)) ((by exact_mod_cast hl : (0:ℝ)≤l).trans hx) (hx'.trans (by exact_mod_cast hr))
      unfold ValidAt at h ⊢; rwa [add_comm,mul_comm x y]
    · exact big_corner va ((by simpa only [Rat.cast_div,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr big.1 : (999999/1000000:ℝ)≤l).trans hx)
        (hx'.trans (by exact_mod_cast hr)) ((by simpa only [Rat.cast_div,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr big.2 : (999999/1000000:ℝ)≤u).trans hy) (hy'.trans (by exact_mod_cast hv))
    · exact rect_sound va hl hr hu hv lr uv test hx hx' hy hy'
    rcases le_total x (((l+r)/2:ℚ):ℝ) with xL|xR <;>
      rcases le_total y (((u+v)/2:ℚ):ℝ) with yL|yR
    · exact ih hl (by linarith) hu (by linarith) (by linarith) (by linarith) sub.1.1.1 hx xL hy yL
    · exact ih hl (by linarith) (by linarith) hv (by linarith) (by linarith) sub.1.1.2 hx xL yR hy'
    · exact ih (by linarith) hr hu (by linarith) (by linarith) (by linarith) sub.1.2 xR hx' hy yL
    · exact ih (by linarith) hr (by linarith) hv (by linarith) (by linarith) sub.2 xR hx' yR hy'

end NagelRank.ThirdTable
