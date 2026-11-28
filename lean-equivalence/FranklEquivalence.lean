import NearRegular
import FibreRepair
import RegularToHalf

namespace FranklCyclic
open Finset Filter Topology
universe u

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

private theorem repair_near {Y : Type u} [Fintype Y] [DecidableEq Y] [Nonempty Y]
    {F : Finset (Finset Y)} {a b N t C m k : ℕ} (hF : NearData Y F a b N t C k)
    (hY : Fintype.card Y = k*m) (hb : 2*a < b) (hN : 2 ≤ N) (ht : 0 < t) (hk : 0 < k)
    (hmargin : (b*(2*m*(2*C+N+3)*(2*C+1)+3*C))*k^2*(N-1)^k < N^k) :
    ∃ (X : Type u) (_ : Fintype X) (_ : DecidableEq X) (_ : Nonempty X)
        (H : Finset (Finset X)) (M f : ℕ), FamilyData X H M f ∧ 2*f < M := by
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
  have hmu : b*μ ≤ a*model + b*E := hF.degreeHigh y0
  have hlo : a*model ≤ b*μ + b*E := hF.degreeLow y0
  have hdiff (y : Y) : freq F y - μ + 1 ≤ 2*E+1 := by
    have hhi : b*freq F y ≤ a*model + b*E := hF.degreeHigh y
    have hd : b*freq F y ≤ b*(μ+2*E) := by nlinarith
    have hl : freq F y ≤ μ+2*E := Nat.le_of_mul_le_mul_left hd (by omega)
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
  have heCost : b*(extra+3*E) < N^k := by
    apply lt_of_le_of_lt _ hmargin
    have hE : E ≤ C*k^2*p := by
      change C*p ≤ C*k^2*p
      exact Nat.mul_le_mul_right _ (by simpa using Nat.mul_le_mul_left C hka)
    calc
      b*(extra+3*E) ≤ b*((2*m*(2*C+N+3)*(2*C+1))*k^2*p + 3*(C*k^2*p)) := by gcongr
      _ = _ := by dsimp [p]; ring
  have hnmodel : N^k ≤ model := by dsimp [model]; simpa using Nat.mul_le_mul_right (N^k) ht
  have hspace : 2*a*model + b*(extra+3*E) < b*model := by
    have h01 := Nat.mul_le_mul_right model (show 2*a+1 ≤ b by omega)
    nlinarith
  have hsize : model ≤ F.card + E := hF.sizeLow
  have hsmall : 2*μ+extra < F.card := by
    by_contra! hge
    have h1 := Nat.mul_le_mul_left b hge
    have h2 := Nat.mul_le_mul_left b hsize
    nlinarith
  let w : Y × V := Classical.choice inferInstance
  let f := freq H w
  have hf : f+1 = μ+extra := hReg w
  have hEq (z : Y × V) : freq H z = f := by have hz := hReg z; omega
  refine ⟨Y × V,inferInstance,inferInstance,inferInstance,H,H.card,f,
    ⟨hH,hHt,hH0,rfl,hEq⟩,?_⟩
  omega

/-- A strict counterexample always gives an ordinary regular empty-free counterexample. -/
theorem counterexample_to_regular {X : Type u} [Fintype X] [DecidableEq X] [Nonempty X]
    (F : Finset (Finset X)) (hF : Closed F) (htop : univ ∈ F)
    (hbad : ∀ x, 2*freq F x < F.card) :
    ∃ (Y : Type u) (_ : Fintype Y) (_ : DecidableEq Y) (_ : Nonempty Y)
        (H : Finset (Finset Y)) (M f : ℕ), FamilyData Y H M f ∧ 2*f < M := by
  obtain ⟨a,b,N,t,C,m,_,hab,hN,ht,hfam⟩ := counterexample_to_nearly_regular F hF htop hbad
  obtain ⟨k,hk,hmargin⟩ := exponential_dominates N (b*(2*m*(2*C+N+3)*(2*C+1)+3*C)) hN
  obtain ⟨z,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
  obtain ⟨Y,fY,dY,nY,G,hY,hG⟩ := hfam z
  let _ : Fintype Y := fY
  let _ : DecidableEq Y := dY
  let _ : Nonempty Y := nY
  exact repair_near hG hY hab hN ht hk hmargin

def HasStrictCounterexample : Prop :=
  ∃ (X : Type u) (_ : Fintype X) (_ : DecidableEq X) (_ : Nonempty X)
    (F : Finset (Finset X)), Closed F ∧ univ ∈ F ∧ ∀ x, 2*freq F x < F.card

def HasEmptyFreeHalf : Prop :=
  ∃ (X : Type u) (_ : Fintype X) (_ : DecidableEq X) (_ : Nonempty X)
    (F : Finset (Finset X)), Closed F ∧ univ ∈ F ∧ ∅ ∉ F ∧
      (∀ x, 2*freq F x = F.card) ∧ coatoms X ⊆ F

/-- The full equivalence, over finite supports, including separation in the half case. -/
theorem frankl_failure_iff_emptyfree_half : HasStrictCounterexample.{u} ↔ HasEmptyFreeHalf.{u} := by
  constructor
  · rintro ⟨X,fX,dX,nX,F,hF,ht,hb⟩
    let _ : Fintype X := fX
    let _ : DecidableEq X := dX
    let _ : Nonempty X := nX
    obtain ⟨Y,fY,dY,nY,H,M,f,hH,hbad⟩ := counterexample_to_regular F hF ht hb
    let _ : Fintype Y := fY
    let _ : DecidableEq Y := dY
    let _ : Nonempty Y := nY
    obtain ⟨V,fV,dV,K,hK,hKt,hK0,hHalf,hC⟩ := regular_empty_free_to_all_half hH hbad
    let _ : Fintype V := fV
    let _ : DecidableEq V := dV
    have htop : (univ : Finset V) ≠ ∅ := fun he => hK0 (he ▸ hKt)
    obtain ⟨v,_⟩ := ne_empty_iff_nonempty.mp htop
    exact ⟨V,fV,dV,⟨v⟩,K,hK,hKt,hK0,hHalf,hC⟩
  · rintro ⟨X,fX,dX,nX,F,hF,ht,h0,hh,_⟩
    let _ : Fintype X := fX
    let _ : DecidableEq X := dX
    exact ⟨X,fX,dX,nX,insert ∅ F,closed_insert_empty F hF,mem_insert_of_mem ht,
      strict_after_insert_empty F h0 hh⟩

#print axioms counterexample_to_regular
#print axioms frankl_failure_iff_emptyfree_half
end FranklCyclic
