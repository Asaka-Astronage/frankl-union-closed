import MixedPower

namespace ProductTemplate
open Finset FranklCyclic
variable {X L I : Type*} [Fintype X] [DecidableEq X] [Fintype L] [DecidableEq L]
  [Fintype I] [DecidableEq I]

/-- One physical ground set for each slot. Its rows are chosen independently. -/
def box (B : L → Finset (Finset X)) : Finset (Finset (L × X)) :=
  (Fintype.piFinset B).image flattenRow

theorem box_card (B : L → Finset (Finset X)) : (box B).card = ∏ j, (B j).card := by
  simp [box,card_image_of_injective _ flattenRow_injective]

theorem box_event (B : L → Finset (Finset X)) (j : L) (x : X) :
    freq (box B) (j,x) = freq (B j) x * ∏ l ∈ univ.erase j, (B l).card := by
  classical
  let T := (B j).filter fun A => x ∈ A
  have sub : T ⊆ B j := filter_subset _ _
  have he : ((Fintype.piFinset B).filter fun w => x ∈ w j) =
      Fintype.piFinset (Function.update B j T) := by
    ext w
    simp only [mem_filter,Fintype.mem_piFinset]
    constructor
    · rintro ⟨hw,hx⟩ l
      by_cases h : l = j
      · subst l; simpa [T] using And.intro (hw j) hx
      · simpa [Function.update_of_ne h] using hw l
    · intro hw
      have hj : w j ∈ T := by simpa using hw j
      refine ⟨fun l => ?_,(mem_filter.mp hj).2⟩
      by_cases h : l=j
      · subst l; exact sub hj
      · simpa [Function.update_of_ne h] using hw l
  rw [box,flatten_freq,he,Fintype.card_piFinset,← mul_prod_erase _ _ (mem_univ j)]
  simp only [Function.update_self]
  change T.card * _ = T.card * _
  congr 1
  exact prod_congr rfl fun l hl => by rw [Function.update_of_ne (mem_erase.mp hl).1]

theorem box_join {A B D : L → Finset (Finset X)}
    (h : ∀ j, ∀ U ∈ A j, ∀ V ∈ B j, U ∪ V ∈ D j)
    {U V : Finset (L × X)} (hu : U ∈ box A) (hv : V ∈ box B) : U ∪ V ∈ box D := by
  obtain ⟨w,hw,rfl⟩ := mem_image.mp hu
  obtain ⟨v,hv',rfl⟩ := mem_image.mp hv
  refine mem_image.mpr ⟨fun j => w j ∪ v j,Fintype.mem_piFinset.mpr fun j =>
    h j _ (Fintype.mem_piFinset.mp hw j) _ (Fintype.mem_piFinset.mp hv' j),?_⟩
  ext ⟨j,x⟩
  simp [flattenRow]

/-- A finite test based solely on slot sizes, slot frequencies and set inclusion
certifies a genuine finite union-closed witness, including a nonempty row. -/
theorem exists_witness [Nonempty I] (B : Finset I → L → Finset (Finset X))
    (q a b : ℕ) (hq : 0 < q)
    (single : ∀ i : I, (∏ j, (B {i} j).card) = q+1)
    (mixed : ∀ S : Finset I, 1 < S.card → (∏ j, (B S j).card) ≤ q)
    (join : ∀ S T : Finset I, S.Nonempty → T.Nonempty →
      ∀ l, ∀ U ∈ B S l, ∀ V ∈ B T l, U ∪ V ∈ B (S ∪ T) l)
    (rate : ∀ l x, b*(∑ i : I, freq (B {i} l) x *
      ∏ j ∈ univ.erase l, (B {i} j).card) < a*(Fintype.card I*(q+1))) :
    ∃ k : ℕ, ∃ F : Finset (Finset (Fin (k+1) × (L × X))),
      Closed F ∧ (∃ R ∈ F, R.Nonempty) ∧ ∀ y, b*freq F y < a*F.card := by
  classical
  let U : Finset (Finset I) := univ.image singleton
  let V : Finset (Finset I) := univ.filter fun S => 1 < S.card
  have char (S : Finset I) : S ∈ U ∪ V ↔ S.Nonempty := by
    constructor
    · intro hs
      rcases mem_union.mp hs with hu | hv
      · obtain ⟨i,_,rfl⟩ := mem_image.mp hu
        exact singleton_nonempty i
      · exact card_pos.mp (by have := (mem_filter.mp hv).2; omega)
    · intro hs
      by_cases one : S.card=1
      · obtain ⟨i,rfl⟩ := card_eq_one.mp one
        exact mem_union_left _ (mem_image.mpr ⟨i,mem_univ _,rfl⟩)
      · exact mem_union_right _ (mem_filter.mpr ⟨mem_univ _,by have := card_pos.mpr hs; omega⟩)
  have inj : Function.Injective (singleton : I → Finset I) := fun _ _ h => singleton_inj.mp h
  have szU : U.card = Fintype.card I := by simp [U,card_image_of_injective _ inj]
  let i₀ : I := Classical.choice inferInstance
  apply MixedPower.exists_below_of_mixed U V (fun S => box (B S)) q a b hq
    ⟨{i₀},mem_image.mpr ⟨i₀,mem_univ _,rfl⟩⟩
  · rintro S hS
    obtain ⟨i,_,rfl⟩ := mem_image.mp hS
    exact (box_card _).trans (single i)
  · rintro S hS T hT hne
    obtain ⟨i,_,rfl⟩ := mem_image.mp hS
    obtain ⟨j,_,rfl⟩ := mem_image.mp hT
    have neq : i ≠ j := fun he => hne (he ▸ rfl)
    have more : 1 < (({i} : Finset I) ∪ {j}).card := by simp [neq]
    have subset : box (B {i}) ∩ box (B {j}) ⊆ box (B ({i} ∪ {j})) := by
      intro R hR
      have h := box_join (join {i} {j} (singleton_nonempty i) (singleton_nonempty j))
        (mem_inter.mp hR).1 (mem_inter.mp hR).2
      simpa using h
    exact (card_le_card subset).trans ((box_card _).le.trans (mixed _ more))
  · intro S hS
    exact (box_card _).le.trans (mixed S (mem_filter.mp hS).2)
  · intro S hs T ht
    have ns := (char S).mp hs
    have nt := (char T).mp ht
    exact ⟨S∪T,(char _).mpr (ns.mono subset_union_left),fun _ ha _ hb =>
      box_join (join _ _ ns nt) ha hb⟩
  · rintro ⟨l,x⟩
    rw [szU]
    simpa [U,sum_image (fun _ _ _ _ he => inj he),box_event] using rate l x

#print axioms exists_witness
end ProductTemplate
