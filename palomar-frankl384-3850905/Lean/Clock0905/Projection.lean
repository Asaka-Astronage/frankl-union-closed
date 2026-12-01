module

public import Family
public import FiniteEntropy

@[expose] public section

namespace Frankl.Clock0905
open Finset Real
noncomputable section

variable {α : Type*} [LinearOrder α]

def projection (F : Finset (Finset α)) (R : Finset α) := F.image (fun A => A ∩ R)

theorem projection_closed {F : Finset (Finset α)} (h : Closed F) (R : Finset α) :
    Closed (projection F R) := by
  intro a ha b hb
  obtain ⟨A,hA,rfl⟩ := mem_image.mp ha
  obtain ⟨B,hB,rfl⟩ := mem_image.mp hb
  exact mem_image.mpr ⟨_,h A hA B hB, union_inter_distrib_right ..⟩

def addable (S : Finset (Finset α)) (R A : Finset α) :=
  (R \ A).filter fun i => insert i A ∈ S

theorem add_cube {S : Finset (Finset α)} (closed : Closed S) {R A B : Finset α}
    (mem : A ∈ S) (sub : B ⊆ addable S R A) : A ∪ B ∈ S := by
  induction B using Finset.induction_on with
  | empty => simpa using mem
  | insert i B _ ih =>
    have hi := (mem_filter.mp (sub (mem_insert_self i B))).2
    have hB := ih (fun k hk => sub (mem_insert_of_mem hk))
    convert closed _ hi _ hB using 1
    ext k; simp

variable (b : α → Finset α → ℝ)

/-- The reverse predictor sees the original bits strictly before the current coordinate. -/
def bias (A : Finset α) (i : α) := b i (A.filter (· < i))

def decoder (A Y : Finset α) := ∏ i ∈ Y,
    if i ∈ A then 1-bias b A i else bias b A i

theorem decoder_normalized (Y : Finset α) :
    ∑ A ∈ Y.powerset, decoder b A Y = 1 := by
  induction Y using Finset.induction_on_max with
  | empty => simp [decoder]
  | insert k Y hk ih =>
    have kn : k ∉ Y := fun h => lt_irrefl k (hk k h)
    have split := powerset_insert Y k
    have dis : Disjoint Y.powerset (Y.powerset.image (insert k)) := by
      apply disjoint_left.mpr
      intro A hA h
      obtain ⟨B,_,rfl⟩ := mem_image.mp h
      exact kn (mem_powerset.mp hA (mem_insert_self ..))
    have inj : Set.InjOn (insert k) (↑Y.powerset : Set (Finset α)) := by
      intro A hA B hB e
      have ka : k∉A := fun h => kn (mem_powerset.mp hA h)
      have kb : k∉B := fun h => kn (mem_powerset.mp hB h)
      simpa [ka,kb] using congrArg (fun X : Finset α => X.erase k) e
    rw [split,sum_union dis,sum_image inj,← sum_add_distrib,← ih]
    apply sum_congr rfl
    intro A hA
    have ka : k ∉ A := fun h => kn (mem_powerset.mp hA h)
    have stable (i : α) (hi : i ≤ k) : bias b (insert k A) i = bias b A i := by
      simp [bias, filter_insert, not_lt.mpr hi]
    have same : decoder b (insert k A) Y = decoder b A Y := by
      unfold decoder
      apply prod_congr rfl; intro i hi
      simp [stable i (hk i hi).le, (hk i hi).ne]
    simp only [decoder,prod_insert kn] at same ⊢
    simp only [ka, ite_false, mem_insert_self, ite_true, stable k le_rfl, same]
    ring

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.decoder_normalized
