module

public import Family

@[expose] public section

namespace Frankl.Clock0905
open Finset

def FamilyBound (c : ℚ) (α : Type*) [DecidableEq α] : Prop :=
  ∀ F : Finset (Finset α), Closed F → Occupied F → ∃ x, Frequent c F x

/-- A nonempty member rules out the zero-coordinate representation. Thus the
distinguished-coordinate model on Fin (n+1) suffices at every rational target. -/
theorem bound_of_succ {c : ℚ} (h : ∀ n, FamilyBound c (Fin (n+1)))
    (α : Type*) [DecidableEq α] : FamilyBound c α := by
  intro F hc ho
  obtain ⟨m,e,G,rfl⟩ := fin_representation F
  let E := (Finset.mapEmbedding e).toEmbedding
  obtain ⟨_,ha,ne⟩ := ho
  obtain ⟨B,hB,rfl⟩ := mem_map.mp ha
  have hn := Finset.map_nonempty.mp ne
  have pos : 0 < m := by obtain ⟨x,_⟩ := hn; exact Nat.zero_lt_of_lt x.isLt
  obtain ⟨n,rfl⟩ := Nat.exists_eq_succ_of_ne_zero pos.ne'
  have closed : Closed G := by
    intro U hU V hV
    have z := hc (E U) (mem_map.mpr ⟨U,hU,rfl⟩) (E V) (mem_map.mpr ⟨V,hV,rfl⟩)
    apply (mem_map' E).mp
    simpa [E,map_union] using z
  obtain ⟨x,hx⟩ := h n G closed ⟨B,hB,hn⟩
  refine ⟨e x,?_⟩
  unfold Frequent at hx ⊢
  rw [card_map,filter_map,card_map]
  simpa [Function.comp_def,Finset.mem_map'] using hx

theorem target0905_iff_succ :
    (∀ (α : Type) [DecidableEq α], FamilyBound (770181/2000000) α) ↔
      ∀ n, FamilyBound (770181/2000000) (Fin (n+1)) :=
  ⟨fun h n => h (Fin (n+1)),fun h α _ => bound_of_succ h α⟩

end Frankl.Clock0905
#print axioms Frankl.Clock0905.target0905_iff_succ
