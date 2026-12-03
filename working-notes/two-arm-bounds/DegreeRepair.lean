import Mathlib

/-! Exact degree and closure bookkeeping for the final equalisation in theorem 1. -/
namespace DegreeRepair
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def degree (F : Finset (Finset ι)) (i : ι) : ℕ :=
  (F.filter (fun x => i ∈ x)).card

def added (H : Finset (Finset ι)) : Finset (Finset ι) := H.image (fun x => xᶜ)

def unionClosed (F : Finset (Finset ι)) : Prop :=
  ∀ x ∈ F, ∀ y ∈ F, x ∪ y ∈ F

lemma new_card (H : Finset (Finset ι)) : (added H).card = H.card := by
  exact Finset.card_image_of_injective _ compl_injective

theorem augmented_union_closed (F H : Finset (Finset ι))
    (top : Finset.univ ∈ F) (uc : unionClosed F)
    (down : ∀ h ∈ H, ∀ s ⊆ h, s.Nonempty → s ∈ H) :
    unionClosed (F ∪ added H) := by
  have absorb (x : Finset ι) {h : Finset ι} (hh : h ∈ H) :
      x ∪ hᶜ ∈ F ∪ added H := by
    let s := h \ x
    have eqn : x ∪ hᶜ = sᶜ := by
      ext i
      by_cases hx : i ∈ x <;> by_cases hh : i ∈ h <;> simp [s,hx,hh]
    rw [eqn]
    by_cases ne : s.Nonempty
    · exact Finset.mem_union_right _ (Finset.mem_image.mpr
          ⟨s,down h hh s Finset.sdiff_subset ne,rfl⟩)
    · have hs : s = ∅ := Finset.not_nonempty_iff_eq_empty.mp ne
      simpa [hs] using (Finset.mem_union_left (added H) top)
  intro x hx y hy
  rcases Finset.mem_union.mp hx with fx | ax
  · rcases Finset.mem_union.mp hy with fy | ay
    · exact Finset.mem_union_left _ (uc x fx y fy)
    · obtain ⟨h,hh,rfl⟩ := Finset.mem_image.mp ay
      exact absorb x hh
  · obtain ⟨h,hh,rfl⟩ := Finset.mem_image.mp ax
    rw [Finset.union_comm (hᶜ) y]
    exact absorb y hh

lemma complement_incidence (H : Finset (Finset ι)) (i : ι) :
    degree (added H) i + degree H i = H.card := by
  have match_not : (added H).filter (fun x => i ∈ x) =
      (H.filter (fun h => i ∉ h)).image (fun h => hᶜ) := by
    ext x
    constructor
    · intro hx
      obtain ⟨hx,hi⟩ := Finset.mem_filter.mp hx
      obtain ⟨h,hh,rfl⟩ := Finset.mem_image.mp hx
      exact Finset.mem_image.mpr ⟨h, Finset.mem_filter.mpr ⟨hh,by simpa using hi⟩, rfl⟩
    · intro hx
      obtain ⟨h,hh,rfl⟩ := Finset.mem_image.mp hx
      obtain ⟨hh,hi⟩ := Finset.mem_filter.mp hh
      exact Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨h,hh,rfl⟩,by simpa using hi⟩
  rw [degree,degree,match_not,Finset.card_image_of_injective _ compl_injective,add_comm]
  exact Finset.card_filter_add_card_filter_not ..

omit [Fintype ι] in
lemma degree_of_disjoint {F B : Finset (Finset ι)} (hd : Disjoint F B) (i : ι) :
    degree (F ∪ B) i = degree F i + degree B i := by
  simp only [degree,Finset.filter_union]
  exact Finset.card_union_of_disjoint
    (hd.mono (Finset.filter_subset _ _) (Finset.filter_subset _ _))

theorem repaired_degrees (F H : Finset (Finset ι)) (target : ℕ)
    (apart : Disjoint F (added H))
    (holes : ∀ i, degree H i + target = degree F i + 1) :
    (F ∪ added H).card = F.card + H.card ∧
    ∀ i, degree (F ∪ added H) i + 1 = target + H.card := by
  constructor
  · rw [Finset.card_union_of_disjoint apart,new_card]
  · intro i
    rw [degree_of_disjoint apart]
    have sum := complement_incidence H i
    have gap := holes i
    omega

theorem strict_after_repair (F H : Finset (Finset ι)) (target : ℕ)
    (apart : Disjoint F (added H))
    (holes : ∀ i, degree H i + target = degree F i + 1)
    (reserve : 2*target + H.card < F.card + 2) :
    ∀ i, 2*degree (F ∪ added H) i < (F ∪ added H).card := by
  obtain ⟨n,f⟩ := repaired_degrees F H target apart holes
  intro i
  have := f i
  omega

end DegreeRepair
