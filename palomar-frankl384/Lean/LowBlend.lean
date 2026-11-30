module

public import ScalarFull
public import Law
public import LowAlgebra
import all Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section

namespace Frankl.Low
open Real Scalar
noncomputable section
abbrev M : ℝ := 203/100
abbrev C : ℝ := 246/100
abbrev a : ℝ := 115/1000
abbrev b : ℝ := 37/100

def other (x : ℝ) := (1-alpha x)*x/M

private theorem mark_pair {x y : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) (hy : y ∈ Set.Icc (0:ℝ) 1) :
    amp x*amp y + amp x*other y + amp y*other x ≤ binEntropy (x*y) := by
  have d := FranklDiagonal.entropy_product_diagonal x y hx hy
  rw [Real.sqrt_mul (binEntropy_nonneg (sq_nonneg _) (pow_le_one₀ hx.1 hx.2))] at d
  refine FranklEntropy.harmonic_mark_pair hx.1 hy.1 (alpha_range hx).1 (alpha_range hx).2
    (alpha_range hy).1 (alpha_range hy).2 (by norm_num : 0 < M) d
    (FranklLow.entropy_product_linear x y hx hy) ?_ (scalar_at hx).1 (scalar_at hy).1
  simpa [mul_comm] using FranklLow.entropy_product_linear y x hy hx

private theorem amp_upper {x : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) :
    amp x ≤ M*binEntropy x := by
  have h := (scalar_at hx).1
  have := mul_nonneg (sub_nonneg.mpr (alpha_range hx).2) (binEntropy_nonneg hx.1 hx.2)
  dsimp [M]
  linarith only [h,this]

private theorem other_range {x : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) :
    other x ∈ Set.Icc (0:ℝ) (1/M) := by
  unfold other
  have h := alpha_range hx
  constructor
  · exact div_nonneg (mul_nonneg (sub_nonneg.mpr h.2) hx.1) (by norm_num)
  · apply div_le_div_of_nonneg_right _ (by norm_num)
    exact (mul_le_of_le_one_left hx.1 (by linarith [h.1])).trans hx.2

private theorem other_lower {x : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) :
    x-C*binEntropy x ≤ M*other x := by
  rcases hx.1.eq_or_lt with h0 | h0
  · subst x; simp [other]
  have h := (le_div_iff₀ h0).mp (min_le_right 1 (C*binEntropy x/x))
  change alpha x*x ≤ _ at h
  unfold other
  rw [mul_comm M, div_mul_cancel₀ _ (by norm_num : M ≠ 0)]
  linarith only [h]

/-- Parameters supplied for each correlation regime. This form works for any s₀,w admitting
the stated square completion. It does not assume s₀ ≥ 0.6167. -/
structure Params (s₀ w rho t r : ℝ) : Prop where
  rho0 : 0 ≤ rho
  t0 : 0 ≤ t
  tw : t*(M*w) ≤ 1
  rpos : 0 < r
  square : r^2 ≤ 1+2*t*((s₀-C*w)/M) - t^2*rho/(4*M^2)

variable {ι : Type*} [Fintype ι] {p : Law ι}

/-- The independent-bit choice on an arbitrary admissible history. -/
private theorem independent_choice {s₀ w rho t r : ℝ} (hp : Params s₀ w rho t r)
    (J : Coupling p) (control : J.Control rho) (q : ι → ℝ)
    (hq : ∀ i, q i ∈ Set.Icc (0:ℝ) 1)
    (hs : s₀ ≤ p.mean q) (hw : p.mean (binEntropy ∘ q) ≤ w) :
    (r*p.mean (amp ∘ q))^2 ≤ J.mean (fun i j => binEntropy (q i*q j)) := by
  let f := amp ∘ q
  let g := other ∘ q
  let A := p.mean f
  let σ := √(J.cov f f)
  let δ := √rho/(2*M)
  let β := (s₀-C*w)/M
  have f0 (i) : 0 ≤ f i := amp_nonneg (hq i)
  have g0 (i) : 0 ≤ g i := (other_range (hq i)).1
  have A0 : 0 ≤ A := p.mean_nonneg f0
  have Af : A ≤ M*w := calc
    A ≤ p.mean (fun i => M*(binEntropy ∘ q) i) := p.mean_mono fun i => amp_upper (hq i)
    _ = M*p.mean (binEntropy ∘ q) := p.mean_smul _ _
    _ ≤ _ := mul_le_mul_of_nonneg_left hw (by norm_num)
  have gb : β ≤ p.mean g := by
    have h := p.mean_mono fun i => other_lower (hq i)
    change p.mean (fun i => q i-C*(binEntropy ∘ q) i) ≤ p.mean (fun i => M*g i) at h
    rw [p.mean_sub,p.mean_smul,p.mean_smul] at h
    dsimp [β,C,M] at *
    linarith only [hs,hw,h]
  have vg : p.variance g ≤ (1/(2*M))^2 := by
    refine (p.variance_le_centered g (1/(2*M))).trans ?_
    rw [← p.mean_const ((1/(2*M))^2)]
    apply p.mean_mono; intro i
    have range := other_range (hq i)
    change 0 ≤ g i ∧ g i ≤ _ at range
    have h := mul_nonneg range.1 (sub_nonneg.mpr range.2)
    dsimp [M] at h ⊢
    nlinarith only [h]
  have covbound := (control.upper g).trans (mul_le_mul_of_nonneg_left vg hp.rho0)
  have sig2 : σ^2 = J.cov f f := sq_sqrt (control.lower f)
  have deltaSq : δ^2 = rho/(4*M^2) := by dsimp [δ]; rw [div_pow,sq_sqrt hp.rho0]; ring
  have cs := (J.cov_sq_le control f g).trans (mul_le_mul_of_nonneg_left covbound (control.lower f))
  have crosslow : -(σ*δ) ≤ J.cov f g := by
    have sd : 0 ≤ σ*δ := mul_nonneg (sqrt_nonneg _) (div_nonneg (sqrt_nonneg _) (by norm_num))
    have eq : (σ*δ)^2 = J.cov f f*(rho*(1/(2*M))^2) := by rw [mul_pow,sig2,deltaSq]; ring
    rw [← eq] at cs
    exact (abs_le.mp ((sq_le_sq.mp cs).trans_eq (abs_of_nonneg sd))).1
  have gcross : A*β-σ*δ ≤ J.cross f g := by
    have h := mul_le_mul_of_nonneg_left gb A0
    unfold Coupling.cov at crosslow
    change _ ≤ J.cross f g-A*p.mean g at crosslow
    linarith
  have gn : 0 ≤ J.cross f g := J.mean_nonneg fun i j => mul_nonneg (f0 i) (g0 j)
  have raw := J.mean_mono (fun i j => mark_pair (hq i) (hq j))
  change J.mean (fun i j => f i*f j + f i*g j + f j*g i) ≤ _ at raw
  rw [J.mean_add,J.mean_add] at raw
  have swap : J.mean (fun i j => f j*g i) = J.cross f g := J.mean_swap _
  rw [swap] at raw
  change J.cross f f+J.cross f g+J.cross f g ≤ _ at raw
  have ff : A^2+σ^2 = J.cross f f := by rw [sig2]; unfold Coupling.cov A; ring
  have out := FranklEntropy.covariance_floor A σ δ β t _ (mul_nonneg hp.t0 A0)
    ((mul_le_mul_of_nonneg_left Af hp.t0).trans hp.tw) (show
      A^2+σ^2+2*max 0 (A*β-σ*δ) ≤ J.mean (fun i j => binEntropy (q i*q j)) by
        rw [ff]; linarith only [max_le gn gcross,raw])
  have coef : r^2 ≤ 1+2*t*β-t^2*δ^2 := by rw [deltaSq]; convert hp.square using 1; ring
  change (r*A)^2 ≤ _
  nlinarith only [mul_le_mul_of_nonneg_left coef (sq_nonneg A),out]

/-- The deficit for independent histories is controlled by the mean of the pointwise
square-root feature, before applying either candidate for the actual history. -/
theorem iid_deficit (q : ι → ℝ) (hq : ∀ i, q i ∈ Set.Icc (0:ℝ) 1) :
    2*p.mean q*p.mean (binEntropy ∘ q)-p.iid (fun i j => binEntropy (q i*q j)) ≤
      (p.mean (fun i => √(Deficit.deficit (q i))))^2 := by
  let F := fun i => √(Deficit.deficit (q i))
  have h : p.iid (fun i j => Deficit.kernel (q i) (q j)) ≤ p.iid (fun i j => F i*F j) :=
    p.mean_mono fun i => p.mean_mono fun j => Deficit.kernel_le_sqrt (hq i) (hq j)
  rw [p.iid_mul] at h
  unfold Deficit.kernel Law.iid at h
  simp only [p.mean_sub,p.mean_add] at h
  have t1 : p.mean (fun i => p.mean (fun j => q i*binEntropy (q j))) =
      p.mean q*p.mean (binEntropy ∘ q) := p.iid_mul q (binEntropy ∘ q)
  have t2 : p.mean (fun i => p.mean (fun j => q j*binEntropy (q i))) =
      p.mean (binEntropy ∘ q)*p.mean q := by
    simpa only [Law.iid, Function.comp_apply, mul_comm] using p.iid_mul (binEntropy ∘ q) q
  rw [t1,t2] at h
  change _ ≤ (p.mean F)^2
  unfold Law.iid; linarith only [h]

/-- L6: the better of the two choices is made on the whole joint law. -/
theorem low_blend {s₀ w rho t r : ℝ} (hp : Params s₀ w rho t r) (J : Coupling p)
    (control : J.Control rho) (q : ι → ℝ) (hq : ∀ i, q i ∈ Set.Icc (0:ℝ) 1)
    (hs : s₀ ≤ p.mean q) (hw : p.mean (binEntropy ∘ q) ≤ w) :
    max 0 ((1/(a/r+b)^2)*(2*s₀*p.mean (binEntropy ∘ q)-p.iid (fun i j => binEntropy (q i*q j)))) ≤
      max (J.mean (fun i j => binEntropy (q i*q j)))
          (J.mean (fun i j => binEntropy (FranklClipped.rate (q i) (q j)))) := by
  let f := amp ∘ q
  let g := clippedAmp ∘ q
  let d := fun i => √(Deficit.deficit (q i))
  let V := max (J.mean (fun i j => binEntropy (q i*q j)))
    (J.mean (fun i j => binEntropy (FranklClipped.rate (q i) (q j))))
  have f0 := p.mean_nonneg fun i => amp_nonneg (hq i)
  have d0 : 0 ≤ p.mean d := p.mean_nonneg fun _ => sqrt_nonneg _
  have fSq : (r*p.mean f)^2 ≤ V := (independent_choice hp J control q hq hs hw).trans (le_max_left ..)
  have gSq : (p.mean g)^2 ≤ V := by
    have pt (i j) : g i*g j ≤ binEntropy (FranklClipped.rate (q i) (q j)) := by
      have ct := diag_range (hq i)
      simpa only [clippedAmp,g,Function.comp_apply,Real.sqrt_mul (binEntropy_nonneg ct.1 ct.2)] using
        FranklClipped.clipped_diagonal _ _ (hq i) (hq j)
    have low := control.lower g
    unfold Coupling.cov at low
    exact (show (p.mean g)^2 ≤ J.cross g g by linarith only [low]).trans
      ((J.mean_mono pt).trans (le_max_right ..))
  have dBound : p.mean d ≤ a*p.mean f + b*p.mean g := by
    rw [← p.mean_smul,← p.mean_smul,← p.mean_add]
    apply p.mean_mono; intro i
    apply Real.sqrt_le_iff.mpr
    exact ⟨add_nonneg (mul_nonneg (by norm_num) (amp_nonneg (hq i)))
      (mul_nonneg (by norm_num) (sqrt_nonneg _)), (scalar_at (hq i)).2⟩
  have v0 : 0 ≤ V := (sq_nonneg _).trans fSq
  have e0 : 0 ≤ p.mean (binEntropy ∘ q) := p.mean_nonneg fun i => binEntropy_nonneg (hq i).1 (hq i).2
  have dh := FranklEntropy.blend_amplitudes d0 (by norm_num : 0 ≤ a) (by norm_num : 0 ≤ b)
    hp.rpos dBound (Real.le_sqrt_of_sq_le fSq) (Real.le_sqrt_of_sq_le gSq) (Real.sq_sqrt v0).le
  have total : 2*s₀*p.mean (binEntropy ∘ q)-p.iid (fun i j => binEntropy (q i*q j)) ≤ (a/r+b)^2*V :=
    (sub_le_sub_right (mul_le_mul_of_nonneg_right (by linarith : 2*s₀ ≤ 2*p.mean q) e0) _).trans
      ((iid_deficit q hq).trans dh)
  apply max_le v0
  have rp := hp.rpos
  rw [one_div,inv_mul_eq_div]
  exact (div_le_iff₀ (by dsimp [a,b]; positivity)).mpr (by simpa only [mul_comm] using total)

def L1 : ℚ := 162137904262246890000/34355249986801599241
def L53 : ℚ := 216214782788989690000/43435615152512688561

theorem params_one : Params (615538/10^6) (9/100) 1 (40005007/12500000) (127333383/10^8) := by
  constructor <;> norm_num [M,C]
theorem params_spectral : Params (615538/10^6) (9/100) (53/100) (10000/1827) (147042437/10^8) := by
  constructor <;> norm_num [M,C]
theorem L1_eq : (L1:ℝ) = 1/(a/(127333383/10^8)+b)^2 := by norm_num [L1,a,b]
theorem L53_eq : (L53:ℝ) = 1/(a/(147042437/10^8)+b)^2 := by norm_num [L53,a,b]

end
end Frankl.Low
#print axioms Frankl.Low.low_blend
