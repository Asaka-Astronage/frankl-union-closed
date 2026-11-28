import TripleSeed
import TripleGateCounting
import TripleBudget
import TripleSecondStage

namespace FranklCyclic
open Finset
universe u

def LargeGapTriple (C N : ℕ) : Prop :=
  ∃ (X : Type u) (_ : Fintype X) (_ : DecidableEq X) (F : Finset (Finset X)) (S : Finset X),
    S ∈ F ∧ S.card=3 ∧ Closed F ∧ univ ∈ F ∧ ∅ ∉ F ∧ coatoms X ⊆ F ∧
    (∀ x, 2*freq F x=F.card) ∧ (∀ B ∈ F, B=S ∨ N ≤ B.card) ∧
    F.card ≤ C*Fintype.card X

theorem triple_stage_input {Y : Type u} [Fintype Y] [DecidableEq Y] [Nonempty Y]
    (F : Finset (Finset Y)) (a : ℕ) (ha : 4 ≤ a) (hcard : F.card=2*a+1)
    (hF : Closed F) (ht : univ ∈ F) (h0 : ∅ ∈ F) (hf : ∀ y, freq F y=a) (N : ℕ) :
    ∃ (Z : Type u) (_ : Fintype Z) (_ : DecidableEq Z) (_ : Nonempty Z) (G : TraceRows (Fin 3) Z)
      (s e c m : ℕ), TripleGateData G s e N ∧ e+c=s+2 ∧ Fintype.card Z ≤ c ∧ N+1 ≤ 3*c ∧
      2 ≤ c ∧ 12+6*c ≤ m ∧ 2*(s+5*c)+m=(G.card+6*c)+2 ∧ N ≤ m ∧
      G.card ≤ (8*((4*a+3)+4^(4*a+3))+1)*m := by
  let l := a+2
  let r := a-3
  let I := TripleIndex l r
  let K := 4*a+3
  have hK : 3*l+r=K := by dsimp [K,l,r]; omega
  have hKI : Fintype.card I=K := (tripleIndex_card l r).trans hK
  have hK1 : K-1=4*a+2 := by dsimp [K] <;> omega
  have hK2 : K-2=4*a+1 := by dsimp [K] <;> omega
  obtain ⟨X,fX,dX,nX,U,h,f,hU,hUt,hUc,hUf,hfp,hfr,hhu,hKn,hXN⟩ :=
    triple_letters F a N ha hcard hF ht h0 hf
  let _ : Fintype X := fX
  let _ : DecidableEq X := dX
  let _ : Nonempty X := nX
  let _ : Nonempty I := Fintype.card_pos_iff.mp (by rw [hKI]; dsimp [K]; omega)
  let H := @tripleTrace l r
  let G := tripleGateFamily U H
  obtain ⟨P,Px,s,e,hP,hPx,hM,hs,he,hGi,hGe⟩ :=
    tripleGate_counts U hUt f l r hUf (by rw [hK]; dsimp [K]; omega)
  change P+(U.card-1)^(3*l+r)=U.card^(3*l+r) at hP
  change Px+(f-1)*(U.card-1)^(3*l+r-1)=f*U.card^(3*l+r-1) at hPx
  change G.card+3*(3*l+r)*(U.card-1)^(3*l+r-1)=1+8*P at hM
  change s+((3*l+r)+2*l)*(U.card-1)^(3*l+r-1)=1+4*P at hs
  change e+3*((U.card-1)^(3*l+r-1)+(3*l+r-1)*((f-1)*(U.card-1)^(3*l+r-2)))=8*Px at he
  have hU1 : U.card-1=h := by omega
  rw [hU1,hUc,hK] at hP
  rw [hU1,hUc,hK,hK1] at hPx
  rw [hU1,hK,hK1] at hM hs
  rw [hU1,hK,hK1,hK2] at he
  have hOld : Fintype.card (I × X)=K*Fintype.card X := by simp [Fintype.card_prod,hKI]
  have hNg : N ≤ Fintype.card (I × X) := by
    rw [hOld]
    have hp : 1≤K := by dsimp [K] <;> omega
    exact hXN.trans (by simpa using Nat.mul_le_mul_right (Fintype.card X) hp)
  obtain ⟨c,m,hbal,hroom,hN1,hc2,hroom2,hcount,hsize,_,hbound⟩ :=
    triple_budget a h f N (Fintype.card (I × X)) G.card s e P Px ha hhu
      (hOld.symm ▸ hKn) hNg hfp hfr hP hPx hM hs he
  have hg : TripleGateData G s e N := by
    refine ⟨tripleGate_closed U hU hUt H (fun i => (tripleTrace_valid i).1)
      (fun i => (tripleTrace_valid i).2.1),mem_insert_self _ _,
      fun x => tripleGate_full U hUt H (by rw [hKI]; dsimp [K]; omega) x,hGi,hGe,?_⟩
    intro p hp
    exact (tripleGate_large U hUt H p hp).imp_right (fun h => hXN.trans h)
  exact ⟨I × X,inferInstance,inferInstance,inferInstance,G,s,e,c,m,hg,hbal,hroom,hN1,hc2,
    hroom2,hcount,hsize,hbound⟩

theorem large_gap_triple_from_seed {Y : Type u} [Fintype Y] [DecidableEq Y] [Nonempty Y]
    (F : Finset (Finset Y)) (a : ℕ) (ha : 4 ≤ a) (hcard : F.card=2*a+1)
    (hF : Closed F) (ht : univ ∈ F) (h0 : ∅ ∈ F) (hf : ∀ y, freq F y=a) :
    ∃ C : ℕ, ∀ N : ℕ, 0<N → LargeGapTriple.{u} C N := by
  let K := 4*a+3
  let C := 8*(K+4^K)+3
  refine ⟨C,fun N hN => ?_⟩
  obtain ⟨V,fV,dV,nV,G,s,e,c,m,hg,hbal,hroom,hN1,hc2,hroom2,hcount,hsize,hbound⟩ :=
    triple_stage_input F a ha hcard hF ht h0 hf N
  let _ : Fintype V := fV
  let _ : DecidableEq V := dV
  let _ : Nonempty V := nV
  obtain ⟨W,fW,dW,G',hW,hgCard,hg'⟩ := first_triple_stage G s e c N hg hbal hroom hN1
  let _ : Fintype W := fW
  let _ : DecidableEq W := dW
  obtain ⟨Z,fZ,dZ,T,S,hS,hSc,hT,hTop,hEmpty,hCo,hFair,hGap,hRows,hGround⟩ :=
    second_triple_stage G' (s+5*c) N m hg' (by omega) (by omega) (by omega) hN hsize
  let _ : Fintype Z := fZ
  let _ : DecidableEq Z := dZ
  refine ⟨Z,fZ,dZ,T,S,hS,hSc,hT,hTop,hEmpty,hCo,hFair,hGap,?_⟩
  rw [hRows,hgCard,hGround]
  change G.card+6*c+m ≤ (8*(K+4^K)+3)*(3+m)
  change G.card ≤ (8*(K+4^K)+1)*m at hbound
  nlinarith only [hbound,hroom2,Nat.zero_le (K+4^K)]

/-- A strict counterexample exists exactly when one can impose one isolated
three-point member, arbitrary size gap, all coatoms and exact half at every point. -/
theorem frankl_failure_iff_large_gap_triple :
    HasStrictCounterexample.{u} ↔ ∃ C : ℕ, ∀ N : ℕ, 0<N → LargeGapTriple.{u} C N := by
  constructor
  · intro h
    obtain ⟨X,fX,dX,nX,H,hH,ht,h0,hf,_⟩ := frankl_failure_iff_emptyfree_half.mp h
    let _ : Fintype X := fX
    let _ : DecidableEq X := dX
    let _ : Nonempty X := nX
    obtain ⟨Y,fY,dY,nY,F,a,ha,hcard,hF,hTop,hEmpty,hFreq⟩ :=
      exact_half_triple_seed H hH ht h0 hf
    let _ : Fintype Y := fY
    let _ : DecidableEq Y := dY
    let _ : Nonempty Y := nY
    exact large_gap_triple_from_seed F a ha hcard hF hTop hEmpty hFreq
  · rintro ⟨C,h⟩
    obtain ⟨X,fX,dX,F,S,_,hSc,hF,ht,h0,hCo,hFair,_,_⟩ := h 4 (by decide)
    let _ : Fintype X := fX
    let _ : DecidableEq X := dX
    obtain ⟨x,_⟩ := card_pos.mp (by omega : 0<S.card)
    exact frankl_failure_iff_emptyfree_half.mpr ⟨X,fX,dX,⟨x⟩,F,hF,ht,h0,hFair,hCo⟩

#print axioms frankl_failure_iff_large_gap_triple
end FranklCyclic
