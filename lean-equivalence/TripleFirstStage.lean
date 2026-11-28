import TripleColorRepair

namespace FranklCyclic
open Finset
universe u
variable {Y W : Type u} [Fintype Y] [DecidableEq Y] [Fintype W] [DecidableEq W]

structure TripleGateData (G : TraceRows (Fin 3) Y) (s e N : ℕ) : Prop where
  closed : TraceClosed G
  root : (univ,∅) ∈ G
  full : ∀ x, (x,univ) ∈ G
  inside : ∀ x, insideFreq G x=s
  outside : ∀ y, outsideFreq G y=e
  large : ∀ p ∈ G, p=(univ,∅) ∨ N≤p.2.card

structure TripleColorData (G : TraceRows (Fin 3) (Fin 3 × W)) (f N : ℕ) (extra : ℕ := 0) : Prop where
  closed : TraceClosed G
  root : (univ,∅) ∈ G
  full : ∀ x, (x,univ) ∈ G
  inside : ∀ x, insideFreq G x=f
  outside : ∀ y, outsideFreq G y=f+extra
  large : ∀ p ∈ G, p=(univ,∅) ∨ N≤p.2.card
  shell : ∀ y x, (x,coatom y) ∈ G ↔ x=univ ∨ x=coatom y.1

theorem first_triple_stage_offset [Nonempty Y] (G : TraceRows (Fin 3) Y) (s e c N extra : ℕ)
    (hG : TripleGateData G s e N) (hbal : e+c=s+2+extra) (hroom : Fintype.card Y≤c)
    (hsize : N+1≤3*c) :
    ∃ (W : Type u) (_ : Fintype W) (_ : DecidableEq W) (H : TraceRows (Fin 3) (Fin 3 × W)),
      Fintype.card W=c ∧ H.card=G.card+6*c ∧ TripleColorData H (s+5*c) N extra := by
  classical
  let W := Y ⊕ Fin (c-Fintype.card Y)
  let y₀ : Y := Classical.choice inferInstance
  let π : Fin 3 × W → Y := fun p => p.2.elim id (fun _ => y₀)
  have hsur : Function.Surjective π := fun y => ⟨(0,Sum.inl y),rfl⟩
  have hW : Fintype.card W=c := by simp [W,Fintype.card_sum]; omega
  have hZ : Fintype.card (Fin 3 × W)=3*c := by simp [Fintype.card_prod,hW]
  have htw (z : Fin 3 × W) : ∃ v, v≠z ∧ π v=π z := by
    refine ⟨(z.1+1,z.2),?_,rfl⟩
    intro he
    have hh : z.1+1=z.1 := congrArg Prod.fst he
    exact (show ∀ x : Fin 3, x+1≠x by decide) _ hh
  let F := traceLifts G π
  let col : Fin 3 × W → Fin 3 := Prod.fst
  let H := F ∪ colorRows col
  have hfree (p : Finset (Fin 3) × Finset (Fin 3 × W)) (hp : p∈F) (z : Fin 3 × W) :
      p.2 ≠ coatom z := by
    obtain ⟨q, _,rfl⟩ := mem_image.mp hp
    exact traceLift_ne_coatom π z (htw z) q.2
  have hfull (x : Finset (Fin 3)) : (x,univ) ∈ F := traceLifts_full G π x (hG.full x)
  have hcol (x : Fin 3) : (univ.filter fun y => col y=x).card=c := by
    have he : (univ.filter fun y => col y=x) = {x} ×ˢ (univ : Finset W) := by
      ext ⟨s,w⟩
      simp [col,eq_comm]
    simp [he,hW]
  have hh := colorRepair_counts F col hfree
  have hFi (x : Fin 3) : insideFreq F x=s := (traceLifts_in _ _ hsur x).trans (hG.inside x)
  have hFo (y : Fin 3 × W) : outsideFreq F y=e := (traceLifts_out _ _ hsur y).trans (hG.outside _)
  have hC : H.card=G.card+6*c := by
    rw [show H=F ∪ colorRows col from rfl,card_union_of_disjoint (colorRows_disjoint _ _ hfree),
      colorRows_card,traceLifts_card G π hsur,hZ]
    ring
  refine ⟨W,inferInstance,inferInstance,H,hW,hC,
    ⟨colorRows_closed F col (traceLifts_closed G π hG.closed) hfull,
      mem_union_left _ (traceLifts_root G π univ hG.root),
      fun s => mem_union_left _ (hfull s),?_,?_,?_,?_⟩⟩
  · intro x
    have hd := hh.1 x
    rw [hZ,hFi,hcol] at hd
    change insideFreq (F ∪ colorRows col) x=_
    omega
  · intro y
    have hd := hh.2 y
    rw [hZ,hFo] at hd
    change outsideFreq (F ∪ colorRows col) y=_
    omega
  · intro p hp
    rcases mem_union.mp hp with hp0|hp0
    · obtain ⟨q,hq,rfl⟩ := mem_image.mp hp0
      rcases hG.large q hq with he|he
      · left; rw [he]; simp [liftRow]
      · exact Or.inr (he.trans (liftRow_card_ge π hsur q.2))
    · obtain ⟨⟨z,b⟩,_,he⟩ := mem_image.mp hp0
      right
      have hx : p.2 = coatom z := (congrArg Prod.snd he).symm
      rw [hx,coatom,card_erase_of_mem (mem_univ _),card_univ,hZ]
      omega
  · intro y x
    exact colorRows_coatom_trace F col hfree y x

theorem first_triple_stage [Nonempty Y] (G : TraceRows (Fin 3) Y) (s e c N : ℕ)
    (hG : TripleGateData G s e N) (hbal : e+c=s+2) (hroom : Fintype.card Y≤c)
    (hsize : N+1≤3*c) :
    ∃ (W : Type u) (_ : Fintype W) (_ : DecidableEq W) (H : TraceRows (Fin 3) (Fin 3 × W)),
      Fintype.card W=c ∧ H.card=G.card+6*c ∧ TripleColorData H (s+5*c) N :=
  first_triple_stage_offset G s e c N 0 hG hbal hroom hsize

#print axioms first_triple_stage
end FranklCyclic
