import TripleFirstStage
import TripleFinalShell

namespace FranklCyclic
open Finset
universe u
variable {W : Type u} [Fintype W] [DecidableEq W]

/-- Realise the three retained endpoints and distribute every remaining clone. -/
theorem second_triple_stage (G : TraceRows (Fin 3) (Fin 3 × W)) (f N m : ℕ)
    (hG : TripleColorData G f N) (hW : 2 ≤ Fintype.card W)
    (hroom : 3+6*Fintype.card W ≤ m) (hcount : 2*f+m=G.card+2)
    (hN : 0<N) (hsize : N ≤ m) :
    ∃ (X : Type u) (_ : Fintype X) (_ : DecidableEq X) (F : Finset (Finset X)) (S : Finset X),
      S ∈ F ∧ S.card=3 ∧ Closed F ∧ univ ∈ F ∧ ∅ ∉ F ∧ coatoms X ⊆ F ∧
      (∀ x, 2*freq F x=F.card) ∧ (∀ B ∈ F, B=S ∨ N ≤ B.card) ∧
      F.card=G.card+m ∧ Fintype.card X=3+m := by
  let _ : Nontrivial W := Fintype.one_lt_card_iff_nontrivial.mp hW
  obtain ⟨w₀,w₁,hn⟩ := exists_pair_ne W
  let T := {w : W // w ≠ w₀}
  let b := 3+6*Fintype.card T
  have hcardT : Fintype.card T ≤ Fintype.card W := Fintype.card_subtype_le _
  have hb : b ≤ m := by dsimp [b]; omega
  let U := ((Fin 3 × T) × Bool) ⊕ Fin (m-b)
  letI : DecidableEq U := inferInstanceAs (DecidableEq (((Fin 3 × T) × Bool) ⊕ Fin (m-b)))
  letI : Fintype U := inferInstanceAs (Fintype (((Fin 3 × T) × Bool) ⊕ Fin (m-b)))
  let Z := OuterStage U
  letI : DecidableEq Z := inferInstanceAs (DecidableEq (OuterStage U))
  letI : Fintype Z := inferInstanceAs (Fintype (OuterStage U))
  let extra : Fin 3 × W := (0,w₁)
  let π : Z → Fin 3 × W :=
    Sum.elim (fun s => (s+1,w₀)) (Sum.elim (fun p => (p.1.1,p.1.2.1)) (fun _ => extra))
  have hZ : Fintype.card Z=m := by
    simp [Z,OuterStage,U,Fintype.card_sum,Fintype.card_prod,b]
    dsimp [b] at hb
    omega
  have hsur : Function.Surjective π := by
    rintro ⟨c,w⟩
    by_cases he : w=w₀
    · subst w
      exact ⟨Sum.inl (c-1),by simp [π]⟩
    · exact ⟨Sum.inr (Sum.inl ((c,⟨w,he⟩),false)),rfl⟩
  have hpre (s : Fin 3) (z : Z) : π z=(s+1,w₀) ↔ z=Sum.inl s := by
    rcases z with c | (⟨⟨c,w⟩,b⟩|j)
    · change (c+1,w₀)=(s+1,w₀) ↔ (Sum.inl c : Fin 3 ⊕ U)=Sum.inl s
      simp
    · have hw : w.1 ≠ w₀ := w.2
      simp [π,hw]
    · simp [π,extra,Ne.symm hn]
  have htw (u : U) : ∃ v, v ≠ (Sum.inr u : Z) ∧ π v = π (Sum.inr u) := by
    rcases u with ⟨p,b⟩|j
    · refine ⟨Sum.inr (Sum.inl (p,!b)),?_,rfl⟩
      intro he
      have h' : (p,!b)=(p,b) := Sum.inl.inj (Sum.inr.inj he)
      have h'' := congrArg Prod.snd h'
      cases b <;> simp at h''
    · exact ⟨Sum.inr (Sum.inl ((0,⟨w₁,Ne.symm hn⟩),false)),by simp,rfl⟩
  have hco (s : Fin 3) : liftRow π (coatom (s+1,w₀)) = coatom (Sum.inl s) := by
    ext z
    simp [liftRow,coatom,hpre]
  let H := traceLifts G π
  have hdata : TripleFinalData H f N := by
    refine ⟨traceLifts_closed G π hG.closed,traceLifts_root G π univ hG.root,
      fun x => traceLifts_full G π x (hG.full x),
      fun x => (traceLifts_in G π hsur x).trans (hG.inside x),
      fun y => (traceLifts_out G π hsur y).trans (hG.outside _),?_,?_,?_,?_⟩
    · intro p hp
      obtain ⟨q,hq,rfl⟩ := mem_image.mp hp
      rcases hG.large q hq with he|he
      · left; rw [he]; simp [liftRow]
      · exact Or.inr (he.trans (liftRow_card_ge π hsur q.2))
    · intro s
      have ho := (hG.shell (s+1,w₀) univ).mpr (Or.inl rfl)
      exact mem_image.mpr ⟨_,ho,Prod.ext rfl (hco s)⟩
    · intro s hs
      obtain ⟨⟨v,B⟩,hp,he⟩ := mem_image.mp hs
      have hc : B=coatom (s+1,w₀) :=
        liftRow_injective_of_surj π hsur ((Prod.mk.inj he).2.trans (hco s).symm)
      have hv : v=coatom s := (Prod.mk.inj he).1
      rw [hv,hc] at hp
      rcases (hG.shell (s+1,w₀) (coatom s)).mp hp with h|h
      · have hm : s ∈ coatom s := h ▸ mem_univ _
        simp [coatom] at hm
      · have heq : s=s+1 := coatom_injective h
        exact (show ∀ x : Fin 3, x ≠ x+1 by decide) s heq
    · intro u hs
      obtain ⟨⟨v,B⟩,_,he⟩ := mem_image.mp hs
      exact traceLift_ne_coatom π (Sum.inr u) (htw u) B (Prod.mk.inj he).2
  have hc : H.card=G.card := traceLifts_card G π hsur
  obtain ⟨F,S,hs,hsc,hF,hfull,h0,hc0,hfreq,hlarge,hcard⟩ :=
    close_triple_shell H f N hdata hN (hZ.symm ▸ hsize) (by change 2*f+Fintype.card Z = H.card+2; omega)
  refine ⟨TripleSpace U,inferInstance,inferInstance,F,S,hs,hsc,hF,hfull,h0,hc0,hfreq,hlarge,?_,?_⟩
  · change F.card=H.card+Fintype.card Z at hcard
    omega
  · change Fintype.card (Fin 3 ⊕ Z)=_
    simp [Fintype.card_sum,hZ]

#print axioms second_triple_stage
end FranklCyclic
