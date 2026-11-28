import TripleGateWords
import TriplePatterns

namespace FranklCyclic
open Finset
variable {I V S : Type*} [Fintype I] [DecidableEq I] [DecidableEq V] [DecidableEq S]

def rawGate (A : I → Finset V) (t : V) (H : I → Finset S) (G : Finset S) :
    Finset (S × (I → V)) :=
  (univ.biUnion fun i => H i ×ˢ gateSingle A t i) ∪ (G ×ˢ gateMany A t)

theorem mem_rawGate (A : I → Finset V) (t : V) (H : I → Finset S) (G : Finset S) (s : S) (w : I → V) :
    (s,w) ∈ rawGate A t H G ↔ (∃ i, s ∈ H i ∧ w ∈ gateSingle A t i) ∨ (s ∈ G ∧ w ∈ gateMany A t) := by
  simp [rawGate]

theorem rawGate_card (A : I → Finset V) (t : V) (ht : ∀ i, t ∈ A i) (H : I → Finset S) (G : Finset S) :
    (rawGate A t H G).card = (∑ i, (H i).card*(gateSingle A t i).card) + G.card*(gateMany A t).card := by
  have hd : (↑(univ : Finset I) : Set I).PairwiseDisjoint (fun i => H i ×ˢ gateSingle A t i) := by
    intro i _ j _ hij
    rw [Function.onFun, disjoint_left]
    intro p hi hj
    exact (disjoint_left.mp (gateSingle_disj A t ht hij)) (mem_product.mp hi).2 (mem_product.mp hj).2
  have hm : Disjoint (univ.biUnion fun i => H i ×ˢ gateSingle A t i) (G ×ˢ gateMany A t) := by
    rw [disjoint_left]
    intro p hp hq
    obtain ⟨i,_,hi⟩ := mem_biUnion.mp hp
    exact (mem_sdiff.mp (mem_product.mp hq).2).2 (mem_biUnion.mpr ⟨i,mem_univ _,(mem_product.mp hi).2⟩)
  simp [rawGate,card_union_of_disjoint hm,card_biUnion hd]

theorem rawGate_inner_filter (A : I → Finset V) (t : V) (H : I → Finset S) (G : Finset S)
    (P : S → Prop) [DecidablePred P] :
    (rawGate A t H G).filter (fun p => P p.1) = rawGate A t (fun i => (H i).filter P) (G.filter P) := by
  ext ⟨s,w⟩
  simp only [mem_filter,mem_rawGate]
  grind

theorem rawGate_outer_filter (A : I → Finset V) (t : V) (ht : ∀ i, t ∈ A i) (H : I → Finset S) (G : Finset S)
    (P : V → Prop) [DecidablePred P] (hp : P t) (j : I) :
    (rawGate A t H G).filter (fun p => P (p.2 j)) = rawGate (Function.update A j ((A j).filter P)) t H G := by
  ext ⟨s,w⟩
  simp only [mem_filter,mem_rawGate,← gateSingle_filter A t ht P hp,← gateMany_filter A t ht P hp]
  grind [Finset.mem_filter]

variable {X : Type*} [Fintype X] [DecidableEq X]

def flattenGate (p : Finset (Fin 3) × (I → Finset X)) : Finset (Fin 3) × Finset (I × X) :=
  (p.1, flattenRow p.2)

theorem flattenGate_injective : Function.Injective (flattenGate (I := I) (X := X)) := by
  rintro ⟨s,w⟩ ⟨u,v⟩ he
  exact Prod.ext (Prod.mk.inj he).1 (flattenRow_injective (Prod.mk.inj he).2)

def tripleGateFamily (F : Finset (Finset X)) (H : I → Finset (Finset (Fin 3))) : TraceRows (Fin 3) (I × X) :=
  insert (univ,∅) ((rawGate (fun _ => F) univ H univ).image flattenGate)

private theorem rawGate_active (F : Finset (Finset X)) (ht : univ ∈ F) (H : I → Finset (Finset (Fin 3)))
    (s : Finset (Fin 3)) (w : I → Finset X) (hw : (s,w) ∈ rawGate (fun _ => F) univ H univ) :
    (∀ i, w i ∈ F) ∧ ∃ i, w i=univ := by
  rcases (mem_rawGate _ _ _ _ _ _).mp hw with ⟨i,_,h⟩|⟨_,h⟩
  · have hh := (mem_gateSingle _ _ (fun _ => ht) i _).mp h
    exact ⟨hh.1,i,hh.2.1⟩
  · obtain ⟨h',i,_,_,hi,_⟩ := (mem_gateMany _ _ (fun _ => ht) _).mp h
    exact ⟨h',i,hi⟩

private theorem rawGate_label (F : Finset (Finset X)) (ht : univ ∈ F) (H : I → Finset (Finset (Fin 3)))
    (s : Finset (Fin 3)) (w : I → Finset X) (hw : (s,w) ∈ rawGate (fun _ => F) univ H univ)
    (i : I) (hi : ∀ j, w j=univ → j=i) : s ∈ H i := by
  rcases (mem_rawGate _ _ _ _ _ _).mp hw with ⟨j,hs,h⟩|⟨_,h⟩
  · have he := hi j ((mem_gateSingle _ _ (fun _ => ht) j _).mp h).2.1
    simpa [he] using hs
  · obtain ⟨_,j,k,hne,hj,hk⟩ := (mem_gateMany _ _ (fun _ => ht) _).mp h
    exact (hne ((hi j hj).trans (hi k hk).symm)).elim

theorem tripleGate_closed (F : Finset (Finset X)) (hF : Closed F) (ht : univ ∈ F)
    (H : I → Finset (Finset (Fin 3))) (hH : ∀ i, Closed (H i)) (hs : ∀ i, univ ∈ H i) :
    TraceClosed (tripleGateFamily F H) := by
  let A := fun _ : I => F
  let R := rawGate A univ H univ
  have hroot (p : Finset (Fin 3) × (I → Finset X)) (hp : p ∈ R) : (univ,p.2) ∈ R := by
    rcases (mem_rawGate _ _ _ _ p.1 p.2).mp hp with ⟨i,_,h⟩|⟨_,h⟩
    · exact (mem_rawGate _ _ _ _ _ _).mpr (Or.inl ⟨i,hs i,h⟩)
    · exact (mem_rawGate _ _ _ _ _ _).mpr (Or.inr ⟨mem_univ _,h⟩)
  have hnew (p q : Finset (Fin 3) × (I → Finset X)) (hp : p ∈ R) (hq : q ∈ R) :
      (p.1 ∪ q.1, fun j => p.2 j ∪ q.2 j) ∈ R := by
    let w := fun j => p.2 j ∪ q.2 j
    have hpp := rawGate_active F ht H p.1 p.2 hp
    have hqq := rawGate_active F ht H q.1 q.2 hq
    have hwall (i : I) : w i ∈ F := hF _ (hpp.1 i) _ (hqq.1 i)
    obtain ⟨i,hi⟩ := hpp.2
    have hwi : w i=univ := by simp [w,hi]
    by_cases hu : ∀ j, w j=univ → j=i
    · have ha := rawGate_label F ht H p.1 p.2 hp i fun j hj => hu j (by simp [w,hj])
      have hb := rawGate_label F ht H q.1 q.2 hq i fun j hj => hu j (by simp [w,hj])
      apply (mem_rawGate _ _ _ _ _ _).mpr
      exact Or.inl ⟨i,hH i _ ha _ hb,(mem_gateSingle A _ (fun _ => ht) i _).mpr ⟨hwall,hwi,hu⟩⟩
    · push_neg at hu
      obtain ⟨j,hj,hji⟩ := hu
      apply (mem_rawGate _ _ _ _ _ _).mpr
      exact Or.inr ⟨mem_univ _,(mem_gateMany A _ (fun _ => ht) _).mpr ⟨hwall,j,i,hji,hj,hwi⟩⟩
  intro p hp q hq
  rcases mem_insert.mp hp with rfl|hp0 <;> rcases mem_insert.mp hq with rfl|hq0
  · exact mem_insert.mpr (Or.inl (by simp))
  · obtain ⟨w,hw,rfl⟩ := mem_image.mp hq0
    apply mem_insert_of_mem
    exact mem_image.mpr ⟨_,hroot w hw,by simp [flattenGate]⟩
  · obtain ⟨w,hw,rfl⟩ := mem_image.mp hp0
    apply mem_insert_of_mem
    exact mem_image.mpr ⟨_,hroot w hw,by simp [flattenGate]⟩
  · obtain ⟨v,hv,rfl⟩ := mem_image.mp hp0
    obtain ⟨w,hw,rfl⟩ := mem_image.mp hq0
    apply mem_insert_of_mem
    refine mem_image.mpr ⟨_,hnew v w hv hw,?_⟩
    apply Prod.ext
    · rfl
    · ext ⟨j,x⟩
      simp [flattenGate,flattenRow]

theorem tripleGate_large (F : Finset (Finset X)) (ht : univ ∈ F) (H : I → Finset (Finset (Fin 3)))
    (p : Finset (Fin 3) × Finset (I × X)) (hp : p ∈ tripleGateFamily F H) :
    p = (univ,∅) ∨ Fintype.card X ≤ p.2.card := by
  rcases mem_insert.mp hp with hr|hr
  · exact Or.inl hr
  obtain ⟨q,hq,rfl⟩ := mem_image.mp hr
  obtain ⟨_,i,hi⟩ := rawGate_active F ht H q.1 q.2 hq
  right
  have hsub : (univ : Finset X).image (Prod.mk i) ⊆ flattenRow q.2 := by
    intro y hy
    obtain ⟨x,_,rfl⟩ := mem_image.mp hy
    simp [flattenRow,hi]
  simpa [flattenGate,card_image_of_injective _ (Prod.mk_right_injective i)] using card_le_card hsub

theorem tripleGate_full (F : Finset (Finset X)) (ht : univ ∈ F) (H : I → Finset (Finset (Fin 3)))
    (hI : 1 < Fintype.card I) (s : Finset (Fin 3)) : (s,univ) ∈ tripleGateFamily F H := by
  let _ : Nontrivial I := Fintype.one_lt_card_iff_nontrivial.mp hI
  obtain ⟨i,j,hij⟩ := exists_pair_ne I
  apply mem_insert_of_mem
  refine mem_image.mpr ⟨(s,fun _ => univ),(mem_rawGate _ _ _ _ _ _).mpr
    (Or.inr ⟨mem_univ _,(mem_gateMany _ _ (fun _ => ht) _).mpr ⟨fun _ => ht,i,j,hij,rfl,rfl⟩⟩),?_⟩
  apply Prod.ext
  · rfl
  · ext x; simp [flattenGate,flattenRow]

theorem root_not_gate [Nonempty X] (F : Finset (Finset X)) (ht : univ ∈ F) (H : I → Finset (Finset (Fin 3))) :
    (univ,∅) ∉ (rawGate (fun _ => F) univ H univ).image flattenGate := by
  intro hr
  obtain ⟨q,hq,he⟩ := mem_image.mp hr
  obtain ⟨_,i,hi⟩ := rawGate_active F ht H q.1 q.2 hq
  let x : X := Classical.choice inferInstance
  have hx : (i,x) ∈ (flattenGate q).2 := by simp [flattenGate,flattenRow,hi]
  rw [he] at hx
  simpa using hx

#print axioms tripleGate_closed
#print axioms tripleGate_large
end FranklCyclic
