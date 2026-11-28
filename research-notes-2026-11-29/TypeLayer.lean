import Mathlib

namespace TypeLayer

variable {I X : Type*} [Fintype I] [DecidableEq I] [DecidableEq X]

abbrev Word (I X : Type*) := I → Finset X

/-- Match one occurrence of each source letter to a dominating position. -/
def Dominates (g y : Word I X) : Prop :=
  ∃ σ : Equiv.Perm I, ∀ j, g (σ j) ⊆ y j

/-- Nonempty finite unions of coordinate permutations of one word. -/
inductive Hull (g : Word I X) : Word I X → Prop where
  | perm (σ : Equiv.Perm I) : Hull g (fun j => g (σ j))
  | join {a b} : Hull g a → Hull g b → Hull g (fun j => a j ∪ b j)

def ClosedLetters (g : Word I X) : Prop :=
  ∀ a ∈ Set.range g, ∀ b ∈ Set.range g, a ∪ b ∈ Set.range g

omit [Fintype I] [DecidableEq X] in
private theorem match_one {g y : Word I X} (h : Dominates g y)
    (j : I) (hj : y j ∈ Set.range g) :
    ∃ τ : Equiv.Perm I, (∀ i, g (τ i) ⊆ y i) ∧ g (τ j) = y j := by
  classical
  obtain ⟨σ,hσ⟩ := h
  obtain ⟨k,hk⟩ := hj
  let t := σ.symm k
  have ht : g (σ t) = y j := by simpa [t] using hk
  refine ⟨(Equiv.swap j t).trans σ, ?_, ?_⟩
  · intro i
    change g (σ (Equiv.swap j t i)) ⊆ y i
    by_cases hij : i = j
    · subst i
      simp [ht]
    by_cases hit : i = t
    · subst i
      rw [Equiv.swap_apply_right]
      exact (hσ j).trans (ht ▸ hσ t)
    rw [Equiv.swap_apply_of_ne_of_ne hij hit]
    exact hσ i
  · simpa using ht

theorem hull_iff {g y : Word I X} (closed : ClosedLetters g) :
    Hull g y ↔ (∀ j, y j ∈ Set.range g) ∧ Dominates g y := by
  classical
  constructor
  · intro h
    induction h with
    | perm σ => exact ⟨fun j => ⟨σ j,rfl⟩, σ, fun _ _ ha => ha⟩
    | @join a b _ _ ia ib =>
      obtain ⟨σ,hσ⟩ := ia.2
      exact ⟨fun j => closed _ (ia.1 j) _ (ib.1 j), σ,
        fun j => (hσ j).trans Finset.subset_union_left⟩
  · rintro ⟨hy,hm⟩
    have partialMatch (S : Finset I) :
        ∃ w : Word I X, Hull g w ∧ (∀ j, w j ⊆ y j) ∧ ∀ j ∈ S, w j = y j := by
      induction S using Finset.induction_on with
      | empty =>
        obtain ⟨σ,hσ⟩ := hm
        exact ⟨_, Hull.perm σ, hσ, by simp⟩
      | @insert j S _ ih =>
        obtain ⟨w,hw,hsub,hfix⟩ := ih
        obtain ⟨τ,hτ,heq⟩ := match_one hm j (hy j)
        refine ⟨_, Hull.join hw (Hull.perm τ), fun i => Finset.union_subset
          (hsub i) (hτ i), ?_⟩
        intro i hi
        rcases Finset.mem_insert.mp hi with rfl | hi
        · rw [heq]
          exact Finset.union_eq_right.mpr (hsub i)
        · simpa [hfix i hi] using Finset.union_eq_left.mpr (hτ i)
    obtain ⟨w,hw,_,he⟩ := partialMatch Finset.univ
    have : w = y := funext fun j => he j (Finset.mem_univ j)
    exact this ▸ hw

/-- Exact cross-union of two type hulls. The two matchings are independent. -/
theorem cross_iff {g h y : Word I X}
    (cg : ClosedLetters g) (ch : ClosedLetters h) :
    (∃ a b : Word I X, Hull g a ∧ Hull h b ∧ ∀ j, a j ∪ b j = y j) ↔
    (∀ j, ∃ A ∈ Set.range g, ∃ B ∈ Set.range h, A ∪ B = y j) ∧
      Dominates g y ∧ Dominates h y := by
  constructor
  · rintro ⟨a,b,ha,hb,hy⟩
    obtain ⟨ar,σ,hs⟩ := (hull_iff cg).mp ha
    obtain ⟨br,τ,ht⟩ := (hull_iff ch).mp hb
    exact ⟨fun j => ⟨a j, ar j, b j, br j, hy j⟩, ⟨σ,fun j =>
      (hs j).trans (hy j ▸ Finset.subset_union_left)⟩, ⟨τ,fun j =>
      (ht j).trans (hy j ▸ Finset.subset_union_right)⟩⟩
  · rintro ⟨localRows,⟨σ,hs⟩,⟨τ,ht⟩⟩
    choose A hA B hB hU using localRows
    let a : Word I X := fun j => A j ∪ g (σ j)
    let b : Word I X := fun j => B j ∪ h (τ j)
    refine ⟨a,b,(hull_iff cg).mpr ⟨fun j => cg _ (hA j) _ ⟨σ j,rfl⟩,
      σ,fun _ => Finset.subset_union_right⟩, (hull_iff ch).mpr
      ⟨fun j => ch _ (hB j) _ ⟨τ j,rfl⟩, τ, fun _ => Finset.subset_union_right⟩, ?_⟩
    intro j
    apply Finset.Subset.antisymm
    · apply Finset.union_subset
      · exact Finset.union_subset (hU j ▸ Finset.subset_union_left) (hs j)
      · exact Finset.union_subset (hU j ▸ Finset.subset_union_right) (ht j)
    · rw [← hU j]
      exact Finset.union_subset_union Finset.subset_union_left Finset.subset_union_left

#print axioms cross_iff
end TypeLayer
