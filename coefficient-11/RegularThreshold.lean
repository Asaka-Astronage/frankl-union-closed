import FranklEquivalence
import PrescribedRatio

namespace RegularThreshold
open Finset Filter Topology FranklCyclic PrescribedRatio
universe u

-- The original half-threshold proof keeps these two elementary capacity bounds private.
private theorem exponential_dominates (N D : ℕ) (hN : 2 ≤ N) :
    ∃ k : ℕ, 0 < k ∧ D*k^2*(N-1)^k < N^k := by
  let r : ℝ := ((N-1 : ℕ) : ℝ) / (N : ℝ)
  have hNp : (0 : ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  have hsub : ((N-1 : ℕ) : ℝ) < (N : ℝ) := by exact_mod_cast (show N-1 < N by omega)
  have hr : 0 ≤ r := by dsimp [r]; positivity
  have hlt : r < 1 := (div_lt_one hNp).mpr hsub
  have lim := (tendsto_pow_const_mul_const_pow_of_lt_one 2 hr hlt).const_mul (D : ℝ)
  have ev : ∀ᶠ k : ℕ in atTop, (D : ℝ)*((k:ℝ)^2*r^k) < 1 :=
    lim.eventually_lt_const (by norm_num)
  obtain ⟨k,hk,hpos⟩ := (ev.and (eventually_ge_atTop 1)).exists
  refine ⟨k, hpos, ?_⟩
  have hp : 0 < (N:ℝ)^k := by positivity
  have hreal : (D:ℝ)*(k:ℝ)^2*((N-1 : ℕ):ℝ)^k < (N:ℝ)^k := by
    apply (div_lt_one hp).mp
    dsimp [r] at hk
    rw [div_pow] at hk
    convert hk using 1
    ring
  exact_mod_cast hreal

private theorem gadget_capacity (N C k : ℕ) (hN : 2 ≤ N) (hk : 0 < k) :
    2*(C*(N-1)^k)+1 ≤ 2^((2*C+N+3)*k-1) := by
  have hp : 1 ≤ (N-1)^k := Nat.one_le_pow _ _ (by omega)
  calc
    _ ≤ (2*C+1)*(N-1)^k := by nlinarith
    _ ≤ 2^(2*C+1) * (2^N)^k :=
      Nat.mul_le_mul (Nat.lt_two_pow_self.le) (Nat.pow_le_pow_left
        ((Nat.sub_le _ _).trans (Nat.lt_two_pow_self.le)) _)
    _ = 2^(2*C+1+N*k) := by rw [pow_add 2 (2*C+1) (N*k), pow_mul 2 N k]
    _ ≤ _ := by
      apply Nat.pow_le_pow_right (by decide : 0 < 2)
      have h := Nat.mul_le_mul_left (2*C+3) hk
      have h' : 2*C+1+N*k+1 ≤ (2*C+N+3)*k := by nlinarith
      omega

private theorem repair_at {Y : Type u} [Fintype Y] [DecidableEq Y] [Nonempty Y]
    {F : Finset (Finset Y)} {a' b' A B N t C m k : ℕ} (hF : NearData Y F a' b' N t C k)
    (hY : Fintype.card Y = k*m) (hb' : 0 < b') (gap : B*a' < A*b')
    (hN : 2 ≤ N) (ht : 0 < t) (hk : 0 < k)
    (hmargin : ((b'*(A+B))*(2*m*(2*C+N+3)*(2*C+1)+3*C))*k^2*(N-1)^k < N^k) :
    ∃ (X : Type u) (_ : Fintype X) (_ : DecidableEq X) (_ : Nonempty X)
        (H : Finset (Finset X)) (f : ℕ), Regular H f ∧ B*f < A*H.card := by
  classical
  let E := C*(N-1)^k
  let model := t*N^k
  let h := (2*C+N+3)*k
  have hh : 2 ≤ h := by dsimp [h]; nlinarith [Nat.mul_le_mul_left (2*C+N+3) hk]
  let _ : NeZero h := ⟨by omega⟩
  let V := ZMod h ⊕ ZMod h
  have hvcard : Fintype.card V = 2*h := by simp [V, Fintype.card_sum, ZMod.card]; omega
  obtain ⟨y0,_,hy0⟩ := (univ : Finset Y).exists_min_image (freq F) univ_nonempty
  let μ := freq F y0
  have hmin (y : Y) : μ ≤ freq F y := hy0 _ (mem_univ _)
  have hmu : b'*μ ≤ a'*model + b'*E := hF.degreeHigh y0
  have hlo : a'*model ≤ b'*μ + b'*E := hF.degreeLow y0
  have hdiff (y : Y) : freq F y - μ + 1 ≤ 2*E+1 := by
    have hhi : b'*freq F y ≤ a'*model + b'*E := hF.degreeHigh y
    have hd : b'*freq F y ≤ b'*(μ+2*E) := by nlinarith
    have hl : freq F y ≤ μ+2*E := Nat.le_of_mul_le_mul_left hd hb'
    omega
  choose D hd _hs hprop hdeg using fun y =>
    exact_omission_degree_on h (freq F y-μ+1) hh (by omega)
      ((hdiff y).trans (gadget_capacity N C k hN hk))
  obtain ⟨H, extra, hH, hH0, hHt, hHcard, hExtra, hReg⟩ :=
    apply_fibre_repair F hF.closed hF.emptyFree hF.full D hd hprop μ (2*E+1) hmin hdeg
      (fun y v => (hdeg y v).le.trans (hdiff y))
  let p := (N-1)^k
  have hp : 1 ≤ p := Nat.one_le_pow _ _ (by omega)
  have hK : 2*E+1 ≤ (2*C+1)*p := by dsimp [E,p] at *; nlinarith
  have hcost : extra ≤ (2*m*(2*C+N+3)*(2*C+1))*k^2*p := by
    calc
      extra ≤ Fintype.card Y * (Fintype.card V*(2*E+1)) := hExtra
      _ ≤ (k*m)*(2*h*((2*C+1)*p)) := by rw [hY,hvcard]; gcongr
      _ = _ := by dsimp [h]; ring
  have hka : 1 ≤ k^2 := Nat.one_le_pow _ _ hk
  have heCost : (b'*(A+B))*(extra+3*E) < N^k := by
    apply lt_of_le_of_lt _ hmargin
    have hka : 1 ≤ k^2 := Nat.one_le_pow 2 k hk
    have he : E ≤ C*k^2*p := by
      change C*p ≤ C*k^2*p
      exact Nat.mul_le_mul_right _ (by simpa using Nat.mul_le_mul_left C hka)
    calc
      _ ≤ (b'*(A+B))*((2*m*(2*C+N+3)*(2*C+1))*k^2*p + 3*(C*k^2*p)) := by gcongr
      _ = _ := by dsimp [p]; ring
  have hsize : model ≤ F.card + E := hF.sizeLow
  have hspace : (b'*(A+B))*(extra+3*E) < model :=
    heCost.trans_le (by dsimp [model]; simpa using Nat.mul_le_mul_right (N^k) ht)
  let w : Y × V := Classical.choice inferInstance
  let f := freq H w
  have hf : f+1 = μ+extra := hReg w
  have reg (z : Y × V) : freq (insert ∅ H) z = f := by
    have hz := hReg z
    have eq : freq (insert ∅ H) z = freq H z := by simp [freq,filter_insert]
    omega
  refine ⟨Y × V,inferInstance,inferInstance,inferInstance,insert ∅ H,f,
    ⟨closed_insert_empty _ hH,mem_insert_self ..,mem_insert_of_mem hHt,reg⟩,?_⟩
  rw [card_insert_of_notMem hH0,hHcard]
  have hn : b'*(B*f) < b'*(A*(F.card+extra+1)) := by
    have hbudget : b'*B*extra + (A+B)*b'*E < model :=
      lt_of_le_of_lt (by nlinarith only [Nat.zero_le (b'*A*extra), Nat.zero_le ((A+B)*b'*E)]) hspace
    have g := Nat.mul_le_mul_right model (Nat.succ_le_of_lt gap)
    have d := Nat.mul_le_mul_left B hmu
    have v := Nat.mul_le_mul_left (A*b') hsize
    have t₁ := Nat.mul_le_mul_left (b'*B) (show f ≤ μ+extra by omega)
    nlinarith only [g,d,v,t₁,hbudget,Nat.zero_le (b'*A*extra),Nat.zero_le (b'*A)]
  exact Nat.lt_of_mul_lt_mul_left hn

/-- A family below a/b produces a regular alphabet of *exactly* a/b, with
both the empty row and the full row. All inequalities in the construction
are integer inequalities. -/
theorem exact_ratio {X : Type u} [Fintype X] [DecidableEq X] [Nonempty X]
    (F : Finset (Finset X)) (a c : ℕ) (hc : 0 < c) (ha : 0 < a) (hle : a ≤ c)
    (hF : Closed F) (htop : univ ∈ F) (low : ∀ x, (a+c)*freq F x < a*F.card) :
    ∃ (Y : Type u) (_ : Fintype Y) (_ : DecidableEq Y) (_ : Nonempty Y)
      (H : Finset (Finset Y)) (s : ℕ), Regular H (a*s) ∧ H.card = (a+c)*s := by
  classical
  let a' := 2*a*F.card-1
  let b' := 2*(a+c)*F.card
  have hpos : 0 < F.card := card_pos.mpr ⟨univ,htop⟩
  have prod := Nat.mul_pos ha hpos
  have eq : a'+1 = 2*a*F.card := by
    dsimp [a']
    apply Nat.sub_add_cancel
    exact Nat.mul_pos (Nat.mul_pos (by decide : 0 < 2) ha) hpos
  have hapos : 0 < a' := by nlinarith only [eq,prod]
  have hbpos : 0 < b' := by dsimp [b']; positivity
  have hab : 2*a' ≤ b' := by
    dsimp [b']
    nlinarith only [eq,Nat.mul_le_mul_right F.card hle]
  have gap : (a+c)*a' < a*b' := by
    have h := congrArg ((a+c)*·) eq
    dsimp [b']
    nlinarith only [h,ha,hc]
  have lower (x : X) : b'*freq F x < a'*F.card := by
    dsimp [b']
    have h := Nat.mul_le_mul_left (2*F.card) (Nat.succ_le_of_lt (low x))
    have e := congrArg (·*F.card) eq
    nlinarith only [h,e,hpos]
  obtain ⟨V,fV,dV,nV,K,hK,hK0,hKt,hKc,hKb⟩ :=
    prepare_counterexample F a' b' hapos hF htop lower
  let _ : Fintype V := fV
  let _ : DecidableEq V := dV
  let _ : Nonempty V := nV
  obtain ⟨D,fD,dD,nD,t,⟨T⟩⟩ := make_mode_template K a' b' hbpos hab hK hK0 hKt hKc hKb
  let _ : Fintype D := fD
  let _ : DecidableEq D := dD
  let _ : Nonempty D := nD
  obtain ⟨C, gen⟩ := nearly_regular_from_template T
  let N := T.base.card
  let m := Fintype.card (D × Bool)
  have hN : 2 ≤ N := by
    have sub : ({∅,univ} : Finset (Finset D)) ⊆ T.base := by
      intro R h
      rcases mem_insert.mp h with rfl | h
      · exact T.empty
      · exact (mem_singleton.mp h) ▸ T.full
    simpa [N,Finset.univ_nonempty.ne_empty.symm] using card_le_card sub
  have htwo : 2 ≤ t := by simpa using T.twoModes
  obtain ⟨k,hk,space⟩ := exponential_dominates N
    ((b'*(a+(a+c)))*(2*m*(2*C+N+3)*(2*C+1)+3*C)) hN
  obtain ⟨z,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
  obtain ⟨G,hG,h0,htopG,hlo,hhi,hd⟩ := gen z
  have dat : NearData (Fin (z+1) × (D × Bool)) G a' b' N t C (z+1) :=
    ⟨hG,h0,htopG,by simpa [N] using hlo,by simpa [N] using hhi,
      fun y => by simpa [N] using (hd y).1,fun y => by simpa [N] using (hd y).2⟩
  obtain ⟨Y,fY,dY,nY,H,f,reg,strict⟩ := repair_at dat (m := m)
    (by simp [m,Fintype.card_prod]) hbpos gap hN (by omega) hk space
  let _ : Fintype Y := fY
  let _ : DecidableEq Y := dY
  let _ : Nonempty Y := nY
  exact exact_ratio_from_regular reg hc strict

#print axioms exact_ratio
end RegularThreshold
