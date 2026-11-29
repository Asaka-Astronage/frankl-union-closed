import Mathlib

namespace TripleNormalForm
open Finset

abbrev Trace := Finset (Fin 3)
abbrev Fiber := Finset Trace
def incidence (h : Fiber) (i : Fin 3) : ℤ := (h.filter fun t => i ∈ t).card
def mass (h : Fiber) : ℤ := 3*(∑ i, incidence h i) - 4*(h.card : ℤ)
def valid (h : Fiber) : Prop := univ ∈ h ∧ ∀ a ∈ h, ∀ b ∈ h, a ∪ b ∈ h
instance (h : Fiber) : Decidable (valid h) := by unfold valid; infer_instance

set_option maxRecDepth 20000
set_option maxHeartbeats 6000000

private theorem local_cost : ∀ h : Fiber, valid h → 0 ≤ mass h := by decide
private theorem top_cost : ∀ h : Fiber, univ ∈ h →
    (∀ i : Fin 3, (univ : Trace).erase i ∈ h) → 4 ≤ mass h := by decide
private theorem root_cost : mass {univ} = 5 := by decide
private theorem empty_cost : mass ∅ = 0 := by decide

variable {Y : Type*} [Fintype Y] [DecidableEq Y]

def co (y : Y) : Finset Y := univ.erase y
def size (H : Finset Y → Fiber) : ℤ := ∑ B, ((H B).card : ℤ)

-- Every row is (exterior B, interior t ∈ H B). Empty fibers are allowed.
-- The assumptions use only inner balance and the exterior irreducibilities.
theorem normal_form_bound (H : Finset Y → Fiber) (hy : 2 ≤ Fintype.card Y)
    (root : univ ∈ H ∅) (full : univ ∈ H univ)
    (gap : ∀ B t, t ∈ H B → (B = ∅ ∧ t = univ) ∨ 4 ≤ B.card + t.card)
    (closed : ∀ B t, t ∈ H B → ∀ A u, u ∈ H A → t ∪ u ∈ H (B ∪ A))
    (outer : ∀ y : Y, univ ∈ H (co y))
    (inner : ∀ i : Fin 3, (univ : Trace).erase i ∈ H univ)
    (irreducible : ∀ y : Y, ∀ B t, t ∈ H B → ∀ A u, u ∈ H A →
      B ∪ A = co y → t ∪ u = univ →
      (B = co y ∧ t = univ) ∨ (A = co y ∧ u = univ))
    (half : ∀ i : Fin 3, 2*(∑ B, incidence (H B) i) = size H) :
    10*((Fintype.card Y : ℤ)+3)-12 ≤ size H := by
  classical
  have hnon (B : Finset Y) : 0 ≤ mass (H B) := by
    by_cases he : H B = ∅
    · rw [he, empty_cost]
    · obtain ⟨t, ht⟩ := ne_empty_iff_nonempty.mp he
      apply local_cost
      exact ⟨by simpa using closed B t ht ∅ univ root,
        fun t ht u hu => by simpa using closed B t ht B u hu⟩
  have hroot : H ∅ = {univ} := by
    ext t
    simp only [mem_singleton]
    constructor
    · intro ht
      rcases gap ∅ t ht with h|h
      · exact h.2
      · have hle : t.card ≤ 3 := card_le_univ t
        simp at h
        omega
    · rintro rfl
      exact root
  have hsize (y : Y) : (co y).card + 1 = Fintype.card Y := by
    simpa [co] using card_erase_add_one (mem_univ y)
  have hnempty (y : Y) : co y ≠ ∅ := by
    intro he
    have h := hsize y
    rw [he, card_empty] at h
    omega
  have hproper (y : Y) : co y ≠ univ := by
    intro he
    have h := hsize y
    rw [he, card_univ] at h
    omega
  have hinj : Function.Injective (co : Y → Finset Y) := by
    intro x y he
    by_contra hne
    have h : x ∈ co y := by simp [co, hne]
    rw [← he] at h
    simp [co] at h
  have hs (y : Y) : H (co y) = {univ} := by
    ext t
    simp only [mem_singleton]
    constructor
    · intro ht
      rcases irreducible y (co y) t ht ∅ univ root (by simp) (by simp) with hh|hh
      · exact hh.2
      · exact (hnempty y hh.1.symm).elim
    · rintro rfl
      exact outer y
  let C := (univ : Finset Y).image co
  have h0 : (∅ : Finset Y) ∉ C := by
    simpa [C] using (fun y (_ : y ∈ (univ : Finset Y)) => hnempty y)
  have htop : (univ : Finset Y) ∉ insert ∅ C := by
    have hu : (univ : Finset Y) ≠ ∅ := by
      intro he
      have h' := congrArg Finset.card he
      simp at h'
      omega
    simp [C, hu, hproper]
  have hC : ∑ B ∈ C, mass (H B) = (Fintype.card Y : ℤ)*5 := by
    dsimp [C]
    rw [sum_image (fun _ _ _ _ h => hinj h)]
    simp [hs, root_cost]
  have hforce : ∑ B ∈ insert univ (insert ∅ C), mass (H B) ≤ ∑ B, mass (H B) :=
    sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun B _ _ => hnon B)
  rw [sum_insert htop, sum_insert h0, hroot, root_cost, hC] at hforce
  have htopMass := top_cost _ full inner
  have hdouble : 2*(∑ B, ∑ i : Fin 3, incidence (H B) i) = 3*size H := by
    rw [sum_comm, mul_sum]
    simp [half]
  have hbalance : 2*(∑ B, mass (H B)) = size H := by
    simp only [mass, sum_sub_distrib, ← mul_sum]
    unfold size at hdouble ⊢
    linarith
  linarith

end TripleNormalForm
