import Rank.Heads

namespace NagelRank
open Finset
open scoped FinsetFamily
variable {α : Type*} [DecidableEq α]

def cell (F : Family α) (T S : Finset α) := F.filter (fun A => A ∩ T = S)
def traces (F : Family α) (T : Finset α) := F.image (· ∩ T)

theorem mem_cell {F : Family α} {T S A : Finset α} :
    A ∈ cell F T S ↔ A ∈ F ∧ A ∩ T = S := mem_filter

theorem size_of_trace {F : Family α} {U T S : Finset α}
    (hyp : ∀ A ∈ F, A ⊆ U ∧ A ∩ T = S) :
    F.card ≤ 2^(U \ T).card := by
  rw [← card_powerset]
  apply card_le_card_of_injOn (fun A => A \ T)
  · intro A hA
    exact mem_powerset.mpr (fun x hx => mem_sdiff.mpr ⟨(hyp A hA).1 (mem_sdiff.mp hx).1,(mem_sdiff.mp hx).2⟩)
  · intro A hA B hB eq
    have eq1 := (hyp A hA).2.trans (hyp B hB).2.symm
    change A \ T = B \ T at eq
    simpa only [sdiff_union_inter] using congrArg₂ (· ∪ ·) eq eq1

theorem cell_card_le (F : Family α) (T S : Finset α) :
    (cell F T S).card ≤ 2^((support F) \ T).card :=
  size_of_trace fun _ h => ⟨row_subset_support (mem_cell.mp h).1,(mem_cell.mp h).2⟩

theorem cell_mul (F : Family α) (closed : Closed F) (T S R : Finset α) :
    (cell F T S).card * (cell F T R).card ≤
      2^((support F) \ T).card * (cell F T (S ∪ R)).card := by
  apply ((cell F T S).le_card_infs_mul_card_sups (cell F T R)).trans
  apply Nat.mul_le_mul
  · apply size_of_trace (S:=S∩R)
    intro A hA
    obtain ⟨a,ha,b,hb,rfl⟩ := mem_infs.mp hA
    obtain ⟨am,at'⟩ := mem_cell.mp ha
    obtain ⟨_,bt⟩ := mem_cell.mp hb
    refine ⟨inter_subset_left.trans (row_subset_support am),?_⟩
    change a ∩ b ∩ T = S ∩ R
    rw [← at',← bt]
    ext x; simp only [mem_inter]; tauto
  · apply card_le_card
    intro A hA
    obtain ⟨a,ha,b,hb,rfl⟩ := mem_sups.mp hA
    obtain ⟨am,at'⟩ := mem_cell.mp ha
    obtain ⟨bm,bt⟩ := mem_cell.mp hb
    exact mem_cell.mpr ⟨closed _ am _ bm,by simp only [union_inter_distrib_right,at',bt]⟩

theorem traces_closed {F : Family α} (h : Closed F) (T : Finset α) : Closed (traces F T) := by
  rintro _ hx _ hy
  obtain ⟨a,ha,rfl⟩ := mem_image.mp hx
  obtain ⟨b,hb,rfl⟩ := mem_image.mp hy
  exact mem_image.mpr ⟨a ∪ b,h _ ha _ hb,union_inter_distrib_right ..⟩

theorem mem_traces {F : Family α} {T S : Finset α} :
    S ∈ traces F T ↔ (cell F T S).Nonempty := by simp [traces,cell,Finset.Nonempty]

end NagelRank
