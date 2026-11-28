import TripleColorRepair
import AnchoredShell

namespace FranklCyclic
open Finset
universe u
variable {U : Type u} [Fintype U] [DecidableEq U]
abbrev OuterStage (U : Type u) := Fin 3 ⊕ U
abbrev TripleSpace (U : Type u) := Fin 3 ⊕ OuterStage U

def finalBlock : OuterStage U → Finset (TripleSpace U)
  | .inl s => {Sum.inl s, Sum.inr (Sum.inl s)}
  | .inr u => {Sum.inr (Sum.inr u)}

theorem finalBlock_partition (v : TripleSpace U) : ∃! y, v ∈ finalBlock y := by
  rcases v with s | (s|u)
  · refine ⟨Sum.inl s,by simp [finalBlock],?_⟩
    rintro (s'|u) h <;> simpa [finalBlock,eq_comm] using h
  · refine ⟨Sum.inl s,by simp [finalBlock],?_⟩
    rintro (s'|u) h <;> simpa [finalBlock,eq_comm] using h
  · refine ⟨Sum.inr u,by simp [finalBlock],?_⟩
    rintro (s|u') h <;> simpa [finalBlock,eq_comm] using h

theorem finalBlock_left (s : Fin 3) :
    (finalBlock (U := U) (Sum.inl s))ᶜ = traceEncode (coatom s, coatom (Sum.inl s)) := by
  ext v
  rcases v with x|(x|x) <;> simp [finalBlock,traceEncode,coatom]

theorem finalBlock_right (u : U) :
    (finalBlock (Sum.inr u))ᶜ = traceEncode ((univ : Finset (Fin 3)), coatom (Sum.inr u)) := by
  ext v
  rcases v with x|(x|x) <;> simp [finalBlock,traceEncode,coatom]

structure TripleFinalData (G : TraceRows (Fin 3) (OuterStage U)) (f N : ℕ) : Prop where
  closed : TraceClosed G
  root : (univ,∅) ∈ G
  full : ∀ x, (x,univ) ∈ G
  inner : ∀ s, insideFreq G s=f
  outer : ∀ y, outsideFreq G y=f
  size : ∀ p ∈ G, p=(univ,∅) ∨ N≤p.2.card
  color_coatom : ∀ s, (univ,coatom (Sum.inl s)) ∈ G
  no_pair : ∀ s, (coatom s,coatom (Sum.inl s)) ∉ G
  no_single : ∀ u, (univ,coatom (Sum.inr u)) ∉ G

/-- Final finite construction over three singly retained internal and external points. -/
theorem close_triple_shell (G : TraceRows (Fin 3) (OuterStage U)) (f N : ℕ)
    (hG : TripleFinalData G f N) (hN : 0<N) (hspace : N ≤ Fintype.card (OuterStage U))
    (hcount : 2*f+Fintype.card (OuterStage U)=G.card+2) :
    ∃ F : Finset (Finset (TripleSpace U)), ∃ S ∈ F, S.card=3 ∧
      Closed F ∧ univ ∈ F ∧ ∅ ∉ F ∧ coatoms (TripleSpace U) ⊆ F ∧
      (∀ x, 2*freq F x=F.card) ∧ (∀ B ∈ F, B=S ∨ N≤B.card) ∧
      F.card=G.card+Fintype.card (OuterStage U) := by
  classical
  let O := G.image traceEncode
  let D : OuterStage U → Finset (TripleSpace U) := finalBlock
  let X := TripleSpace U
  have ho : O.card=G.card := card_image_of_injective _ traceEncode_injective
  have hparts (i : OuterStage U) : (D i).Nonempty := by cases i <;> simp [D,finalBlock]
  have hsize (i : OuterStage U) : (D i).card≤2 := by cases i <;> simp [D,finalBlock]
  have hreg (v : X) : freq O v=f := by
    cases v with
    | inl x => exact (traceEncode_freq_in _ _).trans (hG.inner x)
    | inr y => exact (traceEncode_freq_out _ _).trans (hG.outer y)
  have htop : univ ∈ O := mem_image.mpr ⟨_,hG.full univ,traceEncode_full⟩
  have hnot : ∅ ∉ O := by
    intro he
    obtain ⟨p,hp,hh⟩ := mem_image.mp he
    have hc := traceEncode_card p
    rw [hh,card_empty] at hc
    rcases hG.size p hp with hr|hr
    · rw [hr] at hc
      simp at hc
    · omega
  have hdis : Disjoint O (partitionRows D) := by
    rw [disjoint_left]
    intro B hb hd
    obtain ⟨p,hp,rfl⟩ := mem_image.mp hb
    obtain ⟨y,_,he⟩ := mem_image.mp hd
    cases y with
    | inl s =>
      change (finalBlock (.inl s))ᶜ = traceEncode p at he
      rw [finalBlock_left] at he
      exact hG.no_pair s (traceEncode_injective he ▸ hp)
    | inr u =>
      change (finalBlock (.inr u))ᶜ = traceEncode p at he
      rw [finalBlock_right] at he
      exact hG.no_single u (traceEncode_injective he ▸ hp)
  have hfaces (i : OuterStage U) (hi : 1 < (D i).card) (v : X) (hv : v ∈ D i) : coatom v ∈ O := by
    cases i with
    | inr u => simp [D,finalBlock] at hi
    | inl s =>
      change v ∈ ({Sum.inl s,Sum.inr (Sum.inl s)} : Finset X) at hv
      rcases mem_insert.mp hv with rfl|hv
      · exact mem_image.mpr ⟨_,hG.full (coatom s),traceEncode_coatom_in s⟩
      · obtain rfl := mem_singleton.mp hv
        exact mem_image.mpr ⟨_,hG.color_coatom s,traceEncode_coatom_out _⟩
  have hcardX : Fintype.card X = 3+Fintype.card (OuterStage U) := by
    simp [X,TripleSpace,Fintype.card_sum]
  have hh := anchored_partition_shell O D f (traceEncode_closed _ hG.closed) htop hnot hreg
    hparts finalBlock_partition hsize hfaces hdis (by change 2<Fintype.card X; omega) (by omega)
  let F := O ∪ partitionRows D
  let S := traceEncode ((univ : Finset (Fin 3)),(∅ : Finset (OuterStage U)))
  have hroot : S ∈ F := mem_union_left _ (mem_image.mpr ⟨_,hG.root,rfl⟩)
  refine ⟨F,S,hroot,by simp [S,traceEncode_card],hh.1,hh.2.1,hh.2.2.1,hh.2.2.2.1,
    hh.2.2.2.2,?_,?_⟩
  · intro B hb
    rcases mem_union.mp hb with old|new
    · obtain ⟨p,hp,rfl⟩ := mem_image.mp old
      rcases hG.size p hp with he|he
      · left; rw [he]
      · right; rw [traceEncode_card]; omega
    · right
      obtain ⟨i,_,rfl⟩ := mem_image.mp new
      have hc := card_compl (D i)
      change N≤(D i)ᶜ.card
      have hdi := hsize i
      change (D i)ᶜ.card = Fintype.card X-(D i).card at hc
      omega
  · rw [show F=O ∪ partitionRows D from rfl,card_union_of_disjoint hdis,ho,
      partitionRows_card D hparts finalBlock_partition]

#print axioms close_triple_shell
end FranklCyclic
