module

public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Tactic

@[expose] public section

namespace Frankl
open Finset

abbrev Closed {α : Type*} [DecidableEq α] (F : Finset (Finset α)) : Prop :=
  ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F

abbrev Occupied {α : Type*} (F : Finset (Finset α)) : Prop := ∃ A ∈ F, A.Nonempty

abbrev Frequent {α : Type*} [DecidableEq α] (c : ℚ) (F : Finset (Finset α)) (x : α) : Prop :=
  c * (F.card : ℚ) < ((F.filter fun A => x ∈ A).card : ℚ)

/-- The precise goal of the base certificate. -/
def Target (α : Type*) [DecidableEq α] : Prop :=
  ∀ F : Finset (Finset α), Closed F → Occupied F → ∃ x, Frequent (38494648/100000000) F x

theorem occupied_iff {α : Type*} [DecidableEq α] {F : Finset (Finset α)} :
    Occupied F ↔ F.Nonempty ∧ F ≠ {∅} := by
  constructor
  · rintro ⟨A,hA,h⟩
    refine ⟨⟨A,hA⟩,?_⟩
    rintro rfl
    simpa using h.ne_empty (mem_singleton.mp hA)
  · rintro ⟨⟨A,hA⟩,hne⟩
    by_contra hall
    have empty (B) (hB : B ∈ F) : B = ∅ := by
      by_contra h
      exact hall ⟨B,hB,ne_empty_iff_nonempty.mp h⟩
    exact hne (Finset.ext fun B => by
      constructor
      · intro hB; simpa using empty B hB
      · intro hB; rw [mem_singleton.mp hB, ← empty A hA]; exact hA)

theorem singleton_frequent {α : Type*} [DecidableEq α] {F : Finset (Finset α)}
    (h : Occupied F) (size : F.card = 1) {c : ℚ} (hc : c < 1) : ∃ x, Frequent c F x := by
  obtain ⟨A,rfl⟩ := card_eq_one.mp size
  obtain ⟨B,hB,x,hx⟩ := h
  obtain rfl := mem_singleton.mp hB
  refine ⟨x,?_⟩
  simpa [Frequent, Finset.filter_eq_self.mpr (show ∀ a ∈ ({B} : Finset (Finset α)), x ∈ a from fun a ha => (mem_singleton.mp ha) ▸ hx)] using hc

/-- Encode a family on the union of its members. The embedding recovers every
original member, so the number of members and all frequencies in the support are preserved. -/
theorem fin_representation {α : Type*} [DecidableEq α] (F : Finset (Finset α)) :
    ∃ (n : ℕ) (e : Fin n ↪ α) (G : Finset (Finset (Fin n))),
      G.map (Finset.mapEmbedding e).toEmbedding = F := by
  classical
  let S := F.biUnion id
  let equiv := Fintype.equivFin ↥S
  let e := equiv.symm.toEmbedding.trans (Function.Embedding.subtype (· ∈ S))
  let G := univ.filter fun B : Finset (Fin (Fintype.card ↥S)) => B.map e ∈ F
  refine ⟨_,e,G,?_⟩
  ext A
  constructor
  · intro h
    obtain ⟨B,hB,rfl⟩ := mem_map.mp h
    exact (mem_filter.mp hB).2
  · intro hA
    let T := A.subtype (· ∈ S)
    have cover : T.map (Function.Embedding.subtype (· ∈ S)) = A :=
      subtype_map_of_mem fun x hx => mem_biUnion.mpr ⟨A,hA,hx⟩
    have hback : (T.map equiv.toEmbedding).map e = A := by
      rw [map_map]
      convert cover using 2
      ext x
      simp [e]
    refine mem_map.mpr ⟨T.map equiv.toEmbedding,mem_filter.mpr ⟨mem_univ _,hback ▸ hA⟩,hback⟩

theorem target_of_fin (base : ∀ n, Target (Fin n)) (α : Type*) [DecidableEq α] : Target α := by
  intro F closed occupied
  obtain ⟨n,e,G,hG⟩ := fin_representation F
  subst F
  let E := (Finset.mapEmbedding e).toEmbedding
  have gc : Closed G := by
    intro A hA B hB
    have h := closed (E A) (mem_map.mpr ⟨A,hA,rfl⟩) (E B) (mem_map.mpr ⟨B,hB,rfl⟩)
    apply (mem_map' E).mp
    simpa [E,map_union] using h
  have go : Occupied G := by
    obtain ⟨A,hA,h⟩ := occupied
    obtain ⟨B,hB,rfl⟩ := mem_map.mp hA
    exact ⟨B,hB,Finset.map_nonempty.mp h⟩
  obtain ⟨x,hx⟩ := base n G gc go
  refine ⟨e x,?_⟩
  unfold Frequent at hx ⊢
  rw [card_map,filter_map,card_map]
  simpa [Function.comp_def, Finset.mem_map'] using hx

/-- Restricting the ground type to numbered finite supports is lossless. -/
theorem target_iff_fin : (∀ (α : Type) [DecidableEq α], Target α) ↔ ∀ n, Target (Fin n) :=
  ⟨fun h n => h (Fin n), fun h α _ => target_of_fin h α⟩

/-- Fixing a trace produces another union-closed family, including singleton fibres. -/
def fiber {α : Type*} [DecidableEq α] (F : Finset (Finset α)) (K P : Finset α) :=
  F.filter fun A => A ∩ P = K

theorem fiber_closed {α : Type*} [DecidableEq α] {F : Finset (Finset α)}
    (h : Closed F) (K P : Finset α) : Closed (fiber F K P) := by
  intro A hA B hB
  obtain ⟨a,ha⟩ := mem_filter.mp hA
  obtain ⟨b,hb⟩ := mem_filter.mp hB
  exact mem_filter.mpr ⟨h A a B b,by rw [union_inter_distrib_right,ha,hb,union_self]⟩

end Frankl
#print axioms Frankl.target_of_fin
#print axioms Frankl.fiber_closed
