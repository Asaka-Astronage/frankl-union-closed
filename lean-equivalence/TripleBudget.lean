import TripleNumerics

namespace FranklCyclic

theorem triple_budget (a h f N n M s e P Px : ℕ)
    (ha : 4 ≤ a) (hlarge : 40*4^(4*a+3)+40 ≤ h) (hn : n ≤ h^2) (hN : N ≤ n)
    (hfpos : 1 ≤ f) (hletter : (2*a+1)*f=a*(h+1))
    (hP : P+h^(4*a+3)=(h+1)^(4*a+3))
    (hPx : Px+(f-1)*h^(4*a+2)=f*(h+1)^(4*a+2))
    (hM : M+3*(4*a+3)*h^(4*a+2)=1+8*P)
    (hS : s+((4*a+3)+2*(a+2))*h^(4*a+2)=1+4*P)
    (hE : e+3*(h^(4*a+2)+(4*a+2)*((f-1)*h^(4*a+1)))=8*Px) :
    ∃ c m : ℕ, e+c=s+2 ∧ n ≤ c ∧ N+1 ≤ 3*c ∧ 2 ≤ c ∧ 12+6*c ≤ m ∧
      2*(s+5*c)+m=(M+6*c)+2 ∧ N ≤ m ∧ h^(4*a+2) ≤ m ∧
      M ≤ (8*((4*a+3)+4^(4*a+3))+1)*m := by
  let k := 4*a+1
  let H₁ := h^(4*a+2)
  let H₂ := h^(4*a+1)
  let L₁ := (h+1)^(4*a+2)
  let R := gateRemainder k h
  have hh : 1 ≤ h := by omega
  have h12 : H₁=h*H₂ := by dsimp [H₁,H₂]; ring
  have hP1 : P+h*H₁=(h+1)*L₁ := by
    convert hP using 1 <;> dsimp [H₁,L₁] <;> ring
  have hrem : P=(4*a+3)*H₁+R := by
    have he := gateRemainder_expansion k h
    change (h+1)^(4*a+3)=h^(4*a+3)+(4*a+3)*H₁+R at he
    omega
  have hS' : s+((4*a+3)+2*(a+2))*H₁=1+4*P := hS
  have hM' : M+3*(4*a+3)*H₁=1+8*P := hM
  have hE' : e+3*(H₁+(4*a+2)*((f-1)*H₂))=8*Px := hE
  have hPx' : Px+(f-1)*H₁=f*L₁ := hPx
  have hz : (2*(a:ℤ)+1)*((s:ℤ)-e-1)=4*(R:ℤ)-3*((a:ℤ)+1)*(4*(a:ℤ)+2)*(H₂:ℤ)
      ∧ (M:ℤ)+1=2*(s:ℤ)+5*(H₁:ℤ) := by
    zify [hfpos] at hM' hS' hE' hP1 hPx' hletter hrem h12
    exact triple_signed_counts a h H₁ H₂ L₁ M s e P Px f R hM' hS' hE' hP1 hPx' hletter hrem h12
  have hl : (4*a+3)*(4*a+2)*H₂ ≤ 2*R := gateRemainder_lower k h
  have hu : R ≤ 4^(4*a+3)*H₂ := gateRemainder_upper k h hh
  have hbp : (0:ℤ)<2*(a:ℤ)+1 := by positivity
  have hs1z : (H₂:ℤ) ≤ (s:ℤ)-e-1 := by
    apply le_of_mul_le_mul_left (a := 2*(a:ℤ)+1) _ hbp
    rw [hz.1]
    zify at hl
    have hpos : (0:ℤ) ≤ (2*(a:ℤ)+1)*(10*(a:ℤ)+5)*(H₂:ℤ) := by positivity
    nlinarith only [hl,hpos]
  have hs2z : (s:ℤ)-e-1 ≤ 4*(R:ℤ) := by
    have hpos : (0:ℤ) ≤ 2*(a:ℤ)*((s:ℤ)-e-1) :=
      mul_nonneg (by positivity) ((by positivity : (0:ℤ) ≤ H₂).trans hs1z)
    have hneg : (0:ℤ) ≤ 3*((a:ℤ)+1)*(4*(a:ℤ)+2)*(H₂:ℤ) := by positivity
    linarith [hz.1]
  have hs1 : e+1+H₂ ≤ s := by omega
  have hs2 : s ≤ e+1+4*R := by omega
  let c := s-e+2
  have hc : e+c=s+2 := by dsimp [c]; omega
  have hpow : h^2 ≤ H₂ := Nat.pow_le_pow_right hh (by omega : 2 ≤ 4*a+1)
  have hHp : 1 ≤ H₂ := Nat.one_le_pow _ _ hh
  have hcN : n ≤ c := by omega
  have hc2 : 2 ≤ c := by omega
  have hcu : c ≤ (4*4^(4*a+3)+3)*H₂ := by nlinarith only [hc,hs2,hu,hHp]
  have h10 : 10*c+11 ≤ 5*H₁ := by
    have hk : 10*(4*4^(4*a+3)+3)+2 ≤ h := by omega
    have hm := Nat.mul_le_mul_right H₂ hk
    have hbase : 10*c+2 ≤ H₁ := by nlinarith only [hm,hcu,hHp,h12]
    have hh3 : 3 ≤ h := by omega
    have hhi : 3 ≤ H₁ := by rw [h12]; simpa using Nat.mul_le_mul hh3 hHp
    omega
  let m := 5*H₁+1-4*c
  have hm : m+4*c=5*H₁+1 := by dsimp [m]; omega
  have hMs : M+1=2*s+5*H₁ := by exact_mod_cast hz.2
  have hbig : H₁ ≤ m := by omega
  have hH12 : H₂ ≤ H₁ := by rw [h12]; simpa using Nat.mul_le_mul_right H₂ hh
  have hwe := Nat.mul_le_mul_left (4^(4*a+3)) hH12
  have hbound : M ≤ (8*((4*a+3)+4^(4*a+3))+1)*H₁ := by
    nlinarith only [hM',hrem,hu,hwe,hH12,hHp,Nat.zero_le ((4*a+3)*H₁)]
  exact ⟨c,m,hc,hcN,by omega,hc2,by omega,by omega,by omega,hbig,
    hbound.trans (Nat.mul_le_mul_left _ hbig)⟩

#print axioms triple_budget
end FranklCyclic
