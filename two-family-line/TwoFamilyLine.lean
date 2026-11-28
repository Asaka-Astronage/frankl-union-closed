import Mathlib

open Finset

namespace TwoFamilyLine

universe u
variable {X : Type u} [DecidableEq X]

abbrev Family (X : Type u) := Finset (Finset X)

/-- The set of possible unions of one member of each family. -/
def crossUnion (A B : Family X) : Family X :=
  (A.product B).image fun s => s.1 ∪ s.2

def Closed (A : Family X) : Prop :=
  ∀ ⦃S T⦄, S ∈ A → T ∈ A → S ∪ T ∈ A

/-- Proportion of the members of a family that contain a given point. -/
noncomputable def frequency (A : Family X) (x : X) : ℝ :=
  ((A.filter fun S => x ∈ S).card : ℝ) / A.card

noncomputable def growth (A B : Family X) : ℝ :=
  2 * Real.log ((crossUnion A B).card : ℝ) /
    (Real.log (A.card : ℝ) + Real.log (B.card : ℝ))

/-- The maximum form of the line inequality is written using a witnessing point. -/
def LineConjecture : Prop :=
  ∀ (X : Type u) [Fintype X] [DecidableEq X] (A B : Family X),
    Closed A → Closed B → 2 ≤ A.card → 2 ≤ B.card →
      ∃ x : X, 2 * (frequency A x + frequency B x) + growth A B ≥ 3

def FranklConjecture : Prop :=
  ∀ (X : Type u) [Fintype X] [DecidableEq X] (A : Family X),
    Closed A → (∃ S ∈ A, S.Nonempty) → ∃ x : X, 2 * frequency A x ≥ 1

theorem mem_crossUnion {A B : Family X} {S : Finset X} :
    S ∈ crossUnion A B ↔ ∃ U ∈ A, ∃ V ∈ B, U ∪ V = S := by
  constructor
  · intro h
    rcases mem_image.mp h with ⟨⟨U,V⟩, hUV, hS⟩
    exact ⟨U, (mem_product.mp hUV).1, V, (mem_product.mp hUV).2, hS⟩
  · rintro ⟨U,hU,V,hV,rfl⟩
    exact mem_image.mpr ⟨(U,V), mem_product.mpr ⟨hU,hV⟩, rfl⟩

theorem crossUnion_self {A : Family X} (hA : Closed A) : crossUnion A A = A := by
  ext S
  constructor
  · intro h
    rcases mem_crossUnion.mp h with ⟨U,hU,V,hV,rfl⟩
    exact hA hU hV
  · intro h
    exact mem_crossUnion.mpr ⟨S,h,S,h,union_self _⟩

theorem growth_self {A : Family X} (hA : Closed A) (ha : 2 ≤ A.card) :
    growth A A = 1 := by
  have hcard : (1 : ℝ) < A.card := by exact_mod_cast (show 1 < A.card by omega)
  have hp := Real.log_pos hcard
  unfold growth
  rw [crossUnion_self hA]
  apply (div_eq_iff (by positivity)).2
  ring

theorem frankl_of_line (h : LineConjecture.{u}) : FranklConjecture.{u} := by
  intro X _ _ A hA hNonempty
  obtain ⟨S,hS,hSn⟩ := hNonempty
  by_cases ha : 2 ≤ A.card
  · obtain ⟨x,hx⟩ := h X A A hA hA ha ha
    rw [growth_self hA ha] at hx
    exact ⟨x, by linarith⟩
  · have hcard : A.card = 1 := by
      have := card_pos.mpr ⟨S,hS⟩
      omega
    have hsingle : {S} = A := by
      apply eq_of_subset_of_card_le
      · exact singleton_subset_iff.mpr hS
      · simp [hcard]
    obtain ⟨x,hx⟩ := hSn
    refine ⟨x, ?_⟩
    rw [← hsingle]
    simp [frequency, hx, filter_singleton]

/-- A strict failure of the proposed line leaves an interval of usable
retained-role proportions in the small-cross-union branch. -/
theorem small_growth_parameters {r l : ℝ} (hr : r < 1)
    (hl : 0 ≤ l) (hbad : 4*l+r < 3) :
    ∃ z : ℚ, 0 < (z:ℝ) ∧ (z:ℝ) < 1 ∧
      2 < (z:ℝ)*(3-r) ∧ (z:ℝ)*l < 1/2 := by
  let x := 2/(3-r)
  have hd : 0 < 3-r := by linarith
  have hx0 : 0 < x := by dsimp [x]; positivity
  have hx1 : x < 1 := by dsimp [x]; exact (div_lt_iff₀ hd).2 (by linarith)
  by_cases hp : l = 0
  · obtain ⟨z,hzx,hz1⟩ := exists_rat_btwn hx1
    have hzlow : 2 < (z:ℝ)*(3-r) := (div_lt_iff₀ hd).mp hzx
    exact ⟨z,hx0.trans hzx,hz1,hzlow,by norm_num [hp]⟩
  have hp : 0 < l := lt_of_le_of_ne hl (Ne.symm hp)
  have hxy : x < 1/(2*l) := by
    apply (lt_div_iff₀ (by positivity : 0 < 2*l)).2
    dsimp [x]
    rw [div_mul_eq_mul_div]
    apply (div_lt_iff₀ hd).2
    linarith
  obtain ⟨z,hzx,hzmin⟩ := exists_rat_btwn (lt_min hx1 hxy)
  refine ⟨z,hx0.trans hzx,(lt_min_iff.mp hzmin).1,(div_lt_iff₀ hd).mp hzx,?_⟩
  have hzprod := (lt_div_iff₀ (by positivity : 0 < 2*l)).mp (lt_min_iff.mp hzmin).2
  nlinarith

/-- The large-cross-union branch admits a rational proportion for both the
    strict drop in log cardinality and the strict frequency margin. -/
theorem large_growth_parameters {r l : ℝ} (hr : 1 ≤ r)
    (hbad : 4*l+r < 3) :
    ∃ z : ℚ, 0 < (z:ℝ) ∧ (z:ℝ) < 1 ∧
      (z:ℝ)*(1+r) < 2 ∧ 1-(z:ℝ)+(z:ℝ)*l < 1/2 := by
  let x := 1/(2*(1-l))
  let y := 2/(1+r)
  have hl' : l < 1/2 := by linarith
  have hxden : 0 < 2*(1-l) := by linarith
  have hyden : 0 < 1+r := by linarith
  have hx0 : 0 < x := by dsimp [x]; positivity
  have hxy : x < y := by
    dsimp [x,y]
    apply (div_lt_div_iff₀ hxden hyden).2
    linarith
  have hy1 : y ≤ 1 := by dsimp [y]; exact (div_le_iff₀ hyden).2 (by linarith)
  obtain ⟨z,hxz,hzy⟩ := exists_rat_btwn hxy
  refine ⟨z,hx0.trans hxz,hzy.trans_le hy1,(lt_div_iff₀ hyden).mp hzy,?_⟩
  have h := (div_lt_iff₀ hxden).mp hxz
  nlinarith

#print axioms frankl_of_line
#print axioms small_growth_parameters
#print axioms large_growth_parameters

end TwoFamilyLine
