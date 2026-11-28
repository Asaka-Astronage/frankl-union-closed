import Mathlib

namespace PermutationMoments
open Finset

variable {I : Type*} [Fintype I] [DecidableEq I]

omit [Fintype I] in
private theorem transport_pair (i j u v : I) (hij : i ≠ j) (huv : u ≠ v) :
    ∃ e : Equiv.Perm I, e i = u ∧ e j = v := by
  let g := Equiv.swap i u
  have gi : g i = u := Equiv.swap_apply_left ..
  have hg : u ≠ g j := by rw [← gi]; exact g.injective.ne hij
  refine ⟨g.trans (Equiv.swap (g j) v), ?_, ?_⟩
  · change Equiv.swap (g j) v (g i) = u
    rw [gi, Equiv.swap_apply_of_ne_of_ne hg huv]
  · exact Equiv.swap_apply_left ..

/-- Averaging an indicator under all relabellings, with no division. -/
theorem single (E : Finset I) (i : I) :
    Fintype.card I * (univ.filter fun e : Equiv.Perm I => e i ∈ E).card =
      Fintype.card (Equiv.Perm I) * E.card := by
  classical
  let cnt := fun j : I => (univ.filter fun e : Equiv.Perm I => e j ∈ E).card
  have same (j : I) : cnt j = cnt i := by
    simp only [cnt, card_filter]
    convert Equiv.sum_comp (Equiv.mulRight (Equiv.swap i j))
      (fun e : Equiv.Perm I => if e i ∈ E then (1:ℕ) else 0) using 1
    apply sum_congr rfl
    intro e _
    change (if e j ∈ E then 1 else 0) = (if e ((Equiv.swap i j) i) ∈ E then 1 else 0)
    rw [Equiv.swap_apply_left]
  calc
    _ = ∑ j : I, cnt j := by simp only [same, sum_const, card_univ, nsmul_eq_mul]; rfl
    _ = ∑ e : Equiv.Perm I, ∑ j : I, if e j ∈ E then 1 else 0 := by
      simp only [cnt, card_filter]; rw [sum_comm]
    _ = _ := by
      have each (e : Equiv.Perm I) :
          (∑ j : I, if e j ∈ E then 1 else 0) = E.card := by
        rw [Equiv.sum_comp e (fun j => if j ∈ E then (1:ℕ) else 0), sum_boole]
        simp
      simp [each]

/-- Ordered sampling without replacement for two fixed, different indices. -/
theorem pair (E : Finset I) (i j : I) (hij : i ≠ j) :
    (univ : Finset I).offDiag.card *
      (univ.filter fun e : Equiv.Perm I => e i ∈ E ∧ e j ∈ E).card =
      Fintype.card (Equiv.Perm I) * E.offDiag.card := by
  classical
  let D := (univ : Finset I).offDiag
  let cnt := fun p : I × I =>
    (univ.filter fun e : Equiv.Perm I => e p.1 ∈ E ∧ e p.2 ∈ E).card
  have same (p : I × I) (hp : p ∈ D) : cnt p = cnt (i,j) := by
    obtain ⟨g,gi,gj⟩ := transport_pair i j p.1 p.2 hij (mem_offDiag.mp hp).2.2
    simp only [cnt, card_filter]
    convert Equiv.sum_comp (Equiv.mulRight g)
      (fun e : Equiv.Perm I => if e i ∈ E ∧ e j ∈ E then (1:ℕ) else 0) using 1
    apply sum_congr rfl
    intro e _
    change (if e p.1 ∈ E ∧ e p.2 ∈ E then 1 else 0) =
      (if e (g i) ∈ E ∧ e (g j) ∈ E then 1 else 0)
    rw [gi,gj]
  have each (e : Equiv.Perm I) :
      (D.filter fun p => e p.1 ∈ E ∧ e p.2 ∈ E).card = E.offDiag.card := by
    apply card_bij (fun p _ => (e p.1, e p.2))
    · intro p hp
      obtain ⟨hD,h1,h2⟩ := mem_filter.mp hp
      exact mem_offDiag.mpr ⟨h1,h2,e.injective.ne (mem_offDiag.mp hD).2.2⟩
    · intro p _ q _ h
      exact Prod.ext (e.injective (congrArg Prod.fst h)) (e.injective (congrArg Prod.snd h))
    · intro p hp
      obtain ⟨h1,h2,h3⟩ := mem_offDiag.mp hp
      refine ⟨(e.symm p.1, e.symm p.2), ?_, ?_⟩
      · apply mem_filter.mpr
        exact ⟨mem_offDiag.mpr ⟨mem_univ _,mem_univ _,e.symm.injective.ne h3⟩,
          by simpa using h1, by simpa using h2⟩
      · simp
  calc
    _ = ∑ p ∈ D, cnt p := by
      rw [sum_congr rfl same]; simp [D,cnt]
    _ = ∑ e : Equiv.Perm I, (D.filter fun p => e p.1 ∈ E ∧ e p.2 ∈ E).card := by
      simp only [cnt,card_filter]; rw [sum_comm]
    _ = _ := by simp [each]

end PermutationMoments
