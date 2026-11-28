import Mathlib

namespace FranklCyclic

/-- Terms of degree at most k after subtracting the first two terms of (h+1)^(k+2). -/
def gateRemainder : ℕ → ℕ → ℕ
  | 0, _ => 1
  | k+1, h => (h+1)*gateRemainder k h + (k+2)*h^(k+1)

theorem gateRemainder_expansion (k h : ℕ) :
    (h+1)^(k+2)=h^(k+2)+(k+2)*h^(k+1)+gateRemainder k h := by
  induction k with
  | zero => simp [gateRemainder]; ring
  | succ k ih =>
    calc
      _ = (h+1)^(k+2)*(h+1) := by ring
      _ = _ := by rw [ih]; simp only [gateRemainder,pow_succ]; ring

theorem gateRemainder_lower (k h : ℕ) :
    (k+2)*(k+1)*h^k ≤ 2*gateRemainder k h := by
  induction k with
  | zero => simp [gateRemainder]
  | succ k ih =>
    have ha := Nat.mul_le_mul_right h ih
    simp only [gateRemainder,pow_succ]
    nlinarith only [ha, Nat.zero_le (gateRemainder k h)]

theorem gateRemainder_upper (k h : ℕ) (hh : 1≤h) :
    gateRemainder k h ≤ 4^(k+2)*h^k := by
  induction k with
  | zero => simp [gateRemainder]
  | succ k ih =>
    have h1 := Nat.mul_le_mul_left (h+1) ih
    have h2 : k+2 ≤ 4^(k+2) := (Nat.lt_two_pow_self.le).trans
      (Nat.pow_le_pow_left (by decide : 2≤4) _)
    have h3 := Nat.mul_le_mul_right (h^(k+1)) h2
    have h4 := Nat.mul_le_mul_left (4^(k+2)*h^k) hh
    change (h+1)*gateRemainder k h + (k+2)*h^(k+1) ≤ 4^(k+2+1)*h^(k+1)
    simp only [pow_succ] at *
    nlinarith only [h1,h3,h4]

/-- Exact signed degree formula for the fixed choice K=4a+3, low count a+2 per colour. -/
theorem triple_signed_counts (a h H₁ H₂ L₁ M s e P Px f R : ℤ)
    (hrow : M+3*(4*a+3)*H₁=1+8*P)
    (hin : s+(4*a+3+2*(a+2))*H₁=1+4*P)
    (hout : e+3*(H₁+(4*a+2)*((f-1)*H₂))=8*Px)
    (hpos : P+h*H₁=(h+1)*L₁)
    (hmark : Px+(f-1)*H₁=f*L₁)
    (hf : (2*a+1)*f=a*(h+1))
    (hrem : P=(4*a+3)*H₁+R) (hh : H₁=h*H₂) :
    (2*a+1)*(s-e-1)=4*R-3*(a+1)*(4*a+2)*H₂ ∧ M+1=2*s+5*H₁ := by
  have hpx : (2*a+1)*Px=a*P+(a+1)*H₁ := by
    linear_combination (2*a+1)*hmark-a*hpos+(L₁-H₁)*hf
  constructor
  · linear_combination (2*a+1)*hin-(2*a+1)*hout-8*hpx+4*hrem+
      3*(4*a+2)*H₂*hf-3*a*(4*a+2)*hh
  · linear_combination hrow-2*hin

#print axioms triple_signed_counts
end FranklCyclic
