import Mathlib

/-! Boolean masks preserving a family U. The statement does not assume
that U is union-closed. A translate of a binary linear code satisfies
the ternary XOR hypothesis below. This file covers the combinatorial
step of the block criterion in FRANKL.md, not the entropy inequalities. -/
namespace AffineBlocks
variable {ι : Type*}

def Stable (U : Set (Set ι)) (d : Set ι) : Prop :=
  ∀ x ∈ U, x ∪ d ∈ U

def Interval (U : Set (Set ι)) : Prop :=
  ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, x ⊆ y → y ⊆ z → x ∪ (z \ y) ∈ U

def xorSet (x y : Set ι) : Set ι := (x \ y) ∪ (y \ x)
def Affine (U : Set (Set ι)) : Prop :=
  ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, xorSet (xorSet x y) z ∈ U

theorem affine_interval {U : Set (Set ι)} (h : Affine U) : Interval U := by
  intro x hx y hy z hz hxy hyz
  have e : x ∪ (z \ y) = xorSet (xorSet x y) z := by
    ext i
    have p : i ∈ x → i ∈ y := fun hi ↦ hxy hi
    have q : i ∈ y → i ∈ z := fun hi ↦ hyz hi
    simp only [xorSet,Set.mem_union,Set.mem_sdiff]
    tauto
  rw [e]
  exact h x hx y hy z hz

theorem subtract {U : Set (Set ι)} (h : Interval U) {a b : Set ι}
    (ha : Stable U a) (hb : Stable U b) : Stable U (a \ b) := by
  intro x hx
  have e : x ∪ (a \ b) = x ∪ (((x ∪ b) ∪ a) \ (x ∪ b)) := by
    ext i;simp only [Set.mem_union,Set.mem_sdiff];tauto
  rw [e]
  exact h x hx _ (hb x hx) _ (ha _ (hb x hx)) Set.subset_union_left Set.subset_union_left

theorem restrict {U : Set (Set ι)} (h : Interval U) {a b : Set ι}
    (ha : Stable U a) (hb : Stable U b) : Stable U (a ∩ b) := by
  have eq : a ∩ b = a \ (a \ b) := by
    ext i;simp only [Set.mem_sdiff,Set.mem_inter_iff];tauto
  rw [eq]
  exact subtract h ha (subtract h ha hb)

def cell (t : Finset (Set ι)) (i : ι) : Set ι :=
  {j | ∀ s ∈ t, j ∈ s ↔ i ∈ s}

theorem cut {U : Set (Set ι)} (h : Interval U) (t : Finset (Set ι)) (i : ι)
    (ht : ∀ s ∈ t, Stable U s) (a : Set ι) (ha : Stable U a) :
    Stable U (a ∩ cell t i) := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    have eq : a ∩ cell ∅ i = a := by ext j;simp [cell]
    rwa [eq]
  | @insert s t hs ih =>
    have ss := ht s (Finset.mem_insert_self _ _)
    have st := ih (fun b hb ↦ ht b (Finset.mem_insert_of_mem hb))
    by_cases hi : i ∈ s
    · have eq : a ∩ cell (insert s t) i = (a ∩ cell t i) ∩ s := by
        ext j;simp [cell,hi];tauto
      rw [eq]
      exact restrict h st ss
    · have eq : a ∩ cell (insert s t) i = (a ∩ cell t i) \ s := by
        ext j;simp [cell,hi];tauto
      rw [eq]
      exact subtract h st ss

theorem block {U : Set (Set ι)} (h : Interval U) (t : Finset (Set ι)) (i : ι)
    (ht : ∀ s ∈ t, Stable U s) (act : ∃ s ∈ t, i ∈ s) :
    Stable U (cell t i) := by
  obtain ⟨a,ha,hx⟩ := act
  have sub : cell t i ⊆ a := fun _ hj ↦ (hj a ha).mpr hx
  have e : a ∩ cell t i = cell t i := Set.inter_eq_right.mpr sub
  exact e ▸ cut h t i ht a (ht a ha)

theorem affine_block {U : Set (Set ι)} (h : Affine U) (t : Finset (Set ι)) (i : ι)
    (ht : ∀ s ∈ t, Stable U s) (act : ∃ s ∈ t, i ∈ s) :
    Stable U (cell t i) := block (affine_interval h) t i ht act

#print axioms affine_interval
#print axioms block
#print axioms affine_block
end AffineBlocks
