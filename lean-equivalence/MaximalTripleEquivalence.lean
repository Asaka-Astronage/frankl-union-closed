import UniqueTripleEquivalence
import TripleMaxShell

namespace FranklCyclic
open Finset
universe u

def MaximalTriple (C N : ℕ) : Prop :=
  ∃ (X : Type u) (_ : Fintype X) (_ : DecidableEq X) (F : Finset (Finset X)) (S : Finset X),
    S ∈ F ∧ S.card=3 ∧ Closed F ∧ univ ∈ F ∧ ∅ ∉ F ∧ coatoms X ⊆ F ∧
    (∀ x, 2*freq F x=F.card) ∧ (∀ B ∈ F, B=S ∨ N ≤ B.card) ∧
    (∀ x, JoinIrredRow F (coatom x) ↔ x ∉ S) ∧ F.card ≤ C*Fintype.card X

private theorem clone_to_given_size {Y : Type u} [Fintype Y] [DecidableEq Y] [Nonempty Y] (m : ℕ)
    (hr : 2*Fintype.card Y ≤ m) :
    ∃ (Z : Type u) (_ : Fintype Z) (_ : DecidableEq Z) (π : Z → Y), Fintype.card Z=m ∧
      Function.Surjective π ∧ ∀ z, ∃ w, w≠z ∧ π w=π z := by
  let Z := (Y × Bool) ⊕ Fin (m-2*Fintype.card Y)
  let y₀ : Y := Classical.choice inferInstance
  let π : Z → Y := Sum.elim Prod.fst (fun _ => y₀)
  refine ⟨Z,inferInstance,inferInstance,π,?_,fun y => ⟨Sum.inl (y,false),rfl⟩,?_⟩
  · simp [Z,Fintype.card_sum,Fintype.card_prod]; omega
  · rintro (⟨y,b⟩|j)
    · refine ⟨Sum.inl (y,!b),?_,rfl⟩
      intro he
      have hb := (Prod.mk.inj (Sum.inl.inj he)).2
      cases b <;> simp at hb
    · exact ⟨Sum.inl (y₀,false),by simp,rfl⟩

theorem maximal_triple_from_seed {Y : Type u} [Fintype Y] [DecidableEq Y] [Nonempty Y]
    (F : Finset (Finset Y)) (a : ℕ) (ha : 4 ≤ a) (hcard : F.card=2*a+1)
    (hF : Closed F) (ht : univ ∈ F) (h0 : ∅ ∈ F) (hf : ∀ y, freq F y=a) :
    ∃ C : ℕ, ∀ N : ℕ, 0<N → MaximalTriple.{u} C N := by
  let B := 8*((4*a+3)+4^(4*a+3))+1
  refine ⟨2*(B+2),fun N hN => ?_⟩
  obtain ⟨V,fV,dV,nV,G,s,e,c,m,hg,hbal,hroom,hN1,hc2,hroom2,hcount,_,hbound⟩ :=
    triple_stage_input F a ha hcard hF ht h0 hf N
  let _ : Fintype V := fV
  let _ : DecidableEq V := dV
  let _ : Nonempty V := nV
  obtain ⟨W,fW,dW,T,hW,hT,hg'⟩ :=
    first_triple_stage_offset G s e (c+1) N 1 hg (by omega) (by omega) (by omega)
  let _ : Fintype W := fW
  let _ : DecidableEq W := dW
  let _ : Nonempty W := Fintype.card_pos_iff.mp (by omega)
  have hE : Fintype.card (Fin 3 × W)=3*(c+1) := by simp [Fintype.card_prod,hW]
  obtain ⟨Z,fZ,dZ,π,hZ,hsur,htw⟩ :=
    clone_to_given_size (Y := Fin 3 × W) (m-6) (by rw [hE]; omega)
  let _ : Fintype Z := fZ
  let _ : DecidableEq Z := dZ
  obtain ⟨K,S,hs,hSc,hK,hKt,hK0,hCo,hFair,hGap,hIr,hRows⟩ :=
    maximal_outer_shell T π hsur htw (s+5*(c+1)) N hg'.closed hg'.root hg'.full hg'.inside
      hg'.outside hg'.large hN (by omega) (by omega)
  refine ⟨Fin 3 ⊕ Z,inferInstance,inferInstance,K,S,hs,hSc,hK,hKt,hK0,hCo,hFair,hGap,hIr,?_⟩
  rw [hRows,hT,Fintype.card_sum,Fintype.card_fin,hZ]
  have hm2 : m ≤ 2*(m-6) := by omega
  change G.card ≤ B*m at hbound
  have hb := Nat.mul_le_mul_left B hm2
  nlinarith only [hbound,hroom2,hm2,hb,Nat.zero_le B,
    show m=(m-6)+6 by omega]

/-- All exterior coatoms can be required to be join-irreducible in the isolated
three-point formulation of Frankl's conjecture. The three remaining coatoms are reducible. -/
theorem frankl_failure_iff_all_exterior_irreducible_triple :
    HasStrictCounterexample.{u} ↔ ∃ C : ℕ, ∀ N : ℕ, 0<N → MaximalTriple.{u} C N := by
  constructor
  · intro h
    obtain ⟨X,fX,dX,nX,H,hH,ht,h0,hf,_⟩ := frankl_failure_iff_emptyfree_half.mp h
    let _ : Fintype X := fX
    let _ : DecidableEq X := dX
    let _ : Nonempty X := nX
    obtain ⟨Y,fY,dY,nY,F,a,ha,hc,hF,hTop,hEmpty,hFreq⟩ := exact_half_triple_seed H hH ht h0 hf
    let _ : Fintype Y := fY
    let _ : DecidableEq Y := dY
    let _ : Nonempty Y := nY
    exact maximal_triple_from_seed F a ha hc hF hTop hEmpty hFreq
  · rintro ⟨C,h⟩
    obtain ⟨X,fX,dX,F,S,_,hSc,hF,ht,h0,hCo,hFair,_,_,_⟩ := h 4 (by decide)
    let _ : Fintype X := fX
    let _ : DecidableEq X := dX
    obtain ⟨x,_⟩ := card_pos.mp (by omega : 0<S.card)
    exact frankl_failure_iff_emptyfree_half.mpr ⟨X,fX,dX,⟨x⟩,F,hF,ht,h0,hFair,hCo⟩

#print axioms frankl_failure_iff_all_exterior_irreducible_triple
end FranklCyclic
