module

public import Mathlib.Tactic

@[expose] public section

/-! Algebraic parts of the uniform low-entropy estimate and of the
    two-dimensional Rayleigh bound in the reverse hypercontractivity proof. -/

namespace FranklEntropy

/-- Each pair output dominates the two entropy concavity bounds and the
geometric mean of its two diagonal entropies. Fractional central marks then
give a sum of three functions of the two marginal probabilities. -/
theorem harmonic_mark_pair {x y hx hy k l a b M H : ℝ}
    (hx0 : 0 ≤ x) (hy0 : 0 ≤ y) (ha : 0 ≤ a) (ha1 : a ≤ 1)
    (hb : 0 ≤ b) (hb1 : b ≤ 1) (hM : 0 < M)
    (hdiag : k*l ≤ H) (hleft : y*hx ≤ H) (hright : x*hy ≤ H)
    (hfx : 2*(a*k) ≤ M*(1+a)*hx) (hfy : 2*(b*l) ≤ M*(1+b)*hy) :
    (a*k)*(b*l) + (a*k)*((1-b)*y/M) + (b*l)*((1-a)*x/M) ≤ H := by
  have cross {p q u hv kk : ℝ} (hp : 0 ≤ p) (hq : q ≤ 1) (hu : 0 ≤ u)
      (hbound : 2*(p*kk) ≤ M*(1+p)*hv) (hdom : u*hv ≤ H) :
      (p*kk)*((1-q)*u/M) ≤ (1+p)*(1-q)/2*H := by
    have hscaled : p*kk/M ≤ (1+p)*hv/2 := by
      apply (div_le_iff₀ hM).2
      nlinarith only [hbound]
    have hr : 0 ≤ (1+p)*(1-q)/2 := by positivity
    calc
      (p*kk)*((1-q)*u/M) = (p*kk/M)*((1-q)*u) := by ring
      _ ≤ ((1+p)*hv/2)*((1-q)*u) :=
        mul_le_mul_of_nonneg_right hscaled (mul_nonneg (sub_nonneg.mpr hq) hu)
      _ = ((1+p)*(1-q)/2)*(u*hv) := by ring
      _ ≤ ((1+p)*(1-q)/2)*H := mul_le_mul_of_nonneg_left hdom hr
  have h0 : (a*k)*(b*l) ≤ (a*b)*H := by
    calc
      (a*k)*(b*l) = (a*b)*(k*l) := by ring
      _ ≤ (a*b)*H := mul_le_mul_of_nonneg_left hdiag (mul_nonneg ha hb)
  have h1 := cross ha hb1 hy0 hfx hleft
  have h2 := cross hb ha1 hx0 hfy hright
  linarith only [h0, h1, h2]

/-- The optimum of the joint PSD/correlation-square estimate, after
multiplying the cross term by an admissible weight t*A. -/
theorem covariance_floor (A σ r β t V : ℝ)
    (hw0 : 0 ≤ t*A) (hw1 : t*A ≤ 1)
    (hout : A^2+σ^2+2*max 0 (A*β-σ*r) ≤ V) :
    A^2*(1+2*t*β-t^2*r^2) ≤ V := by
  have hcross : (t*A)*(A*β-σ*r) ≤ max 0 (A*β-σ*r) := by
    calc
      (t*A)*(A*β-σ*r) ≤ (t*A)*max 0 (A*β-σ*r) :=
        mul_le_mul_of_nonneg_left (le_max_right _ _) hw0
      _ ≤ 1*max 0 (A*β-σ*r) :=
        mul_le_mul_of_nonneg_right hw1 (le_max_left _ _)
      _ = max 0 (A*β-σ*r) := one_mul _
  nlinarith only [sq_nonneg (σ-t*A*r), hcross, hout]

/-- Combining the two available output amplitudes before squaring. -/
theorem blend_amplitudes {d f g h a b r V : ℝ}
    (hd : 0 ≤ d) (ha : 0 ≤ a) (hb : 0 ≤ b) (hr : 0 < r)
    (henv : d ≤ a*f+b*g) (hf : r*f ≤ h) (hg : g ≤ h) (hV : h^2 ≤ V) :
    d^2 ≤ (a/r+b)^2*V := by
  have hfr : f ≤ h/r := (le_div_iff₀ hr).2 (by simpa [mul_comm] using hf)
  have hbnd : d ≤ (a/r+b)*h := by
    calc
      d ≤ a*f+b*g := henv
      _ ≤ a*(h/r)+b*h := add_le_add (mul_le_mul_of_nonneg_left hfr ha)
          (mul_le_mul_of_nonneg_left hg hb)
      _ = (a/r+b)*h := by ring
  calc
    d^2 ≤ ((a/r+b)*h)^2 := pow_le_pow_left₀ hd hbnd 2
    _ = (a/r+b)^2*h^2 := mul_pow _ _ _
    _ ≤ (a/r+b)^2*V := mul_le_mul_of_nonneg_left hV (sq_nonneg _)


end FranklEntropy
