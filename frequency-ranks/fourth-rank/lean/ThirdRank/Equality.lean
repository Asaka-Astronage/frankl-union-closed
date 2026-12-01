import ThirdRank.Finite

namespace NagelRank.Three
open Finset
variable {α : Type*} [DecidableEq α]

/-- The tight d=4 case. All four head-only rows occur. Joining with the
full head identifies the unique row over each nonempty transverse trace. -/
theorem four_structure {F : Family α} {T : Finset α} (closed : Closed F)
    (tr : Transversal F T T) (tc : T.card=3) (heads : ((support F) \ T).card=2)
    (degrees : ∀ i ∈ T, degree F i ≤ 4) (rows : F.card=11) :
    let H := support F \ T
    F = H.powerset ∪ (pieces T).image (H ∪ ·) := by
  let H := support F \ T
  let e := extra F T T
  have cap (i) (it : i ∈ T) : ∑ S ∈ through T i, e S ≤ 0 := by
    have z := incidence_extra tr degrees it
    simp only [tc,sdiff_self] at z
    dsimp only [e]; omega
  have res := (residual_bounds e 0 cap).1
  simp only [Nat.mul_zero,Nat.le_zero] at res
  have total := total_extra tr
  change _ = _ + _ + ∑ S ∈ pieces T, e S at total
  simp [res,tc,rows] at total
  have emptySub : cell F T ∅ ⊆ H.powerset := by
    intro A h
    obtain ⟨af,eq⟩ := mem_cell.mp h
    apply mem_powerset.mpr
    intro i hi
    refine mem_sdiff.mpr ⟨row_subset_support af hi,fun it => ?_⟩
    have z := mem_inter.mpr ⟨hi,it⟩
    rw [eq] at z; exact notMem_empty _ z
  have empties : cell F T ∅ = H.powerset := eq_of_subset_of_card_le emptySub (by
    rw [card_powerset]; change 2^((support F) \ T).card ≤ _; rw [heads]; omega)
  have head : H ∈ F := (mem_cell.mp (empties ▸ mem_powerset.mpr (Subset.rfl : H ⊆ H))).1
  have one (S) (hs : S ∈ pieces T) : (cell F T S).card ≤ 1 := by
    have z := single_le_sum (f:=e) (fun _ _ => Nat.zero_le _) hs
    rw [res] at z
    change (cell F T S).card-(1 + if S=T then (T \ T).card else 0) ≤ 0 at z
    simp at z; omega
  have row_of_trace {A S} (ac : A ∈ cell F T S) (hs : S ∈ pieces T) : A = H ∪ S := by
    obtain ⟨af,at'⟩ := mem_cell.mp ac
    have hc : H ∩ T = ∅ := by simp [H]
    have up : H ∪ A ∈ cell F T S := mem_cell.mpr ⟨closed _ head _ af,by
      rw [union_inter_distrib_right,hc,at',empty_union]⟩
    have eq := card_le_one_iff.mp (one _ hs) ac up
    calc
      A = H ∪ A := eq
      _ = H ∪ S := by
        rw [← at']
        ext i
        by_cases it : i ∈ T
        · simp [it]
        · have h (a : i ∈ A) : i ∈ H := mem_sdiff.mpr ⟨row_subset_support af a,it⟩
          simpa [it] using h
  change F = H.powerset ∪ (pieces T).image (H ∪ ·)
  ext A; constructor
  · intro af
    by_cases empty : A ∩ T=∅
    · exact mem_union_left _ (empties ▸ mem_cell.mpr ⟨af,empty⟩)
    · have hs := mem_pieces.mpr ⟨ne_empty_iff_nonempty.mp empty,inter_subset_right (s₁:=A) (s₂:=T)⟩
      exact mem_union_right _ (mem_image.mpr ⟨_,hs,(row_of_trace (mem_cell.mpr ⟨af,rfl⟩) hs).symm⟩)
  · intro h
    rcases mem_union.mp h with a | b
    · exact (mem_cell.mp (empties.symm ▸ a)).1
    · obtain ⟨S,hs,rfl⟩ := mem_image.mp b
      obtain ⟨a,ha⟩ := tr.all_traces S (mem_pieces.mp hs).2 (mem_pieces.mp hs).1
      exact row_of_trace ha hs ▸ (mem_cell.mp ha).1

end NagelRank.Three
