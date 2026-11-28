import ExactOmissions

namespace FranklCyclic
open Finset
variable {Y V : Type*} [Fintype Y] [Fintype V] [DecidableEq Y] [DecidableEq V]

private def within (y : Y) (S : Finset V) : Finset (Y × V) := S.image (Prod.mk y)

private theorem within_mem (x y : Y) (v : V) (S : Finset V) :
    (x,v) ∈ within y S ↔ x = y ∧ v ∈ S := by
  constructor
  · intro h
    obtain ⟨w, hw, he⟩ := mem_image.mp h
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    exact ⟨rfl,hw⟩
  · rintro ⟨rfl,hv⟩
    exact mem_image.mpr ⟨v,hv,rfl⟩

private theorem within_inj (y : Y) : Function.Injective (within (V := V) y) := by
  intro A B he
  ext v
  have h : (y,v) ∈ within y A ↔ (y,v) ∈ within y B := by rw [he]
  simpa [within_mem] using h

private def drops (D : Y → Finset (Finset V)) : Finset (Finset (Y × V)) :=
  univ.biUnion fun y => ((D y).erase ∅).image (within y)

private theorem mem_drops (D : Y → Finset (Finset V)) (M : Finset (Y × V)) :
    M ∈ drops D ↔ ∃ y S, S ∈ D y ∧ S ≠ ∅ ∧ within y S = M := by
  constructor
  · intro h
    obtain ⟨y, _, hy⟩ := mem_biUnion.mp h
    obtain ⟨S, hs, he⟩ := mem_image.mp hy
    exact ⟨y,S,(mem_erase.mp hs).2,(mem_erase.mp hs).1,he⟩
  · rintro ⟨y,S,hs,hne,he⟩
    exact mem_biUnion.mpr ⟨y,mem_univ _,mem_image.mpr ⟨S,mem_erase.mpr ⟨hne,hs⟩,he⟩⟩

private theorem drops_down (D : Y → Finset (Finset V)) (hd : ∀ y, Down (D y))
    {M B : Finset (Y × V)} (hm : M ∈ drops D) (hb : B ⊆ M) (hne : B ≠ ∅) : B ∈ drops D := by
  obtain ⟨y,S,hs,_,rfl⟩ := (mem_drops D _).mp hm
  obtain ⟨T,ht,he⟩ := subset_image_iff.mp hb
  apply (mem_drops D _).mpr
  refine ⟨y,T,hd _ _ hs _ ht,?_,he⟩
  rintro rfl
  simp at he
  exact hne he.symm

private theorem drops_freq (D : Y → Finset (Finset V)) (y : Y) (v : V) :
    freq (drops D) (y,v) = freq (D y) v := by
  have he : ((drops D).filter fun S => (y,v) ∈ S) =
      ((D y).filter fun T => v ∈ T).image (within y) := by
    ext M
    constructor
    · intro h
      obtain ⟨hm,hv⟩ := mem_filter.mp h
      obtain ⟨x,S,hs,_,rfl⟩ := (mem_drops _ _).mp hm
      obtain ⟨hxy, hv'⟩ := (within_mem _ _ _ _).mp hv
      subst x
      exact mem_image.mpr ⟨S,mem_filter.mpr ⟨hs,hv'⟩,rfl⟩
    · intro h
      obtain ⟨S,hs,rfl⟩ := mem_image.mp h
      obtain ⟨hs,hv⟩ := mem_filter.mp hs
      exact mem_filter.mpr ⟨(mem_drops _ _).mpr ⟨y,S,hs,ne_empty_of_mem hv,rfl⟩,
        (within_mem _ _ _ _).mpr ⟨rfl,hv⟩⟩
  rw [freq, he, card_image_of_injective _ (within_inj y)]
  rfl

private theorem nonempty_rows_le_incidence (F : Finset (Finset V)) :
    (F.erase ∅).card ≤ ∑ v, freq F v := by
  have hs : F.erase ∅ ⊆ univ.biUnion (fun v : V => F.filter fun S => v ∈ S) := by
    intro A ha
    obtain ⟨hne,hA⟩ := mem_erase.mp ha
    obtain ⟨v,hv⟩ := ne_empty_iff_nonempty.mp hne
    exact mem_biUnion.mpr ⟨v,mem_univ _,mem_filter.mpr ⟨hA,hv⟩⟩
  exact (card_le_card hs).trans card_biUnion_le

private theorem drops_count (D : Y → Finset (Finset V)) (K : ℕ)
    (hk : ∀ y v, freq (D y) v ≤ K) :
    (drops D).card ≤ Fintype.card Y * (Fintype.card V * K) := by
  calc
    _ ≤ ∑ y, (((D y).erase ∅).image (within y)).card := card_biUnion_le
    _ ≤ ∑ _y : Y, Fintype.card V * K := by
      apply sum_le_sum
      intro y _
      calc
        _ ≤ ((D y).erase ∅).card := card_image_le
        _ ≤ ∑ v, freq (D y) v := nonempty_rows_le_incidence _
        _ ≤ Fintype.card V*K := by simpa using sum_le_sum (s := univ) (fun v _ => hk y v)
    _ = _ := by simp

private def oldRows (F : Finset (Finset Y)) (V : Type*) [Fintype V] [DecidableEq V] :
    Finset (Finset (Y × V)) := F.image fun S => S ×ˢ (univ : Finset V)

private theorem old_injective [Nonempty V] :
    Function.Injective (fun S : Finset Y => S ×ˢ (univ : Finset V)) := by
  intro A B he
  change A ×ˢ (univ : Finset V) = B ×ˢ (univ : Finset V) at he
  ext y
  let v : V := Classical.choice inferInstance
  have hm : (y,v) ∈ A ×ˢ (univ : Finset V) ↔ (y,v) ∈ B ×ˢ (univ : Finset V) := by rw [he]
  simpa using hm

private theorem old_freq [Nonempty V] (F : Finset (Finset Y)) (y : Y) (v : V) :
    freq (oldRows F V) (y,v) = freq F y := by
  rw [freq, oldRows, filter_image, card_image_of_injective _ old_injective]
  simp [freq]

private def repairRows (D : Y → Finset (Finset V)) : Finset (Finset (Y × V)) :=
  (drops D).image (fun S => Sᶜ)

private theorem repair_freq (D : Y → Finset (Finset V)) (y : Y) (v : V) :
    freq (repairRows D) (y,v) + freq (D y) v = (drops D).card := by
  rw [← drops_freq D y v, freq, repairRows, filter_image, card_image_of_injective _ compl_injective]
  simp only [mem_compl]
  exact (Nat.add_comm _ _).trans (card_filter_add_card_filter_not (s := drops D) (fun S => (y,v) ∈ S))

private theorem repair_disjoint (F : Finset (Finset Y)) (D : Y → Finset (Finset V))
    (ht : ∀ y, univ ∉ D y) : Disjoint (oldRows F V) (repairRows D) := by
  rw [disjoint_left]
  intro A ho hm
  obtain ⟨T,_,rfl⟩ := mem_image.mp ho
  obtain ⟨M,hM,he⟩ := mem_image.mp hm
  obtain ⟨y,S,hS,hne,rfl⟩ := (mem_drops _ _).mp hM
  obtain ⟨v,hv⟩ := ne_empty_iff_nonempty.mp hne
  have hn : S ≠ univ := fun he => ht y (he ▸ hS)
  obtain ⟨w,hw⟩ : ∃ w, w ∉ S := by
    by_contra! h
    exact hn (eq_univ_iff_forall.mpr h)
  have hy : y ∈ T := by
    have hh : (y,w) ∈ (within y S)ᶜ := by simp [within_mem, hw]
    rw [he] at hh
    exact (mem_product.mp hh).1
  have hh : (y,v) ∈ T ×ˢ (univ : Finset V) := mem_product.mpr ⟨hy,mem_univ _⟩
  rw [← he] at hh
  exact (mem_compl.mp hh) ((within_mem _ _ _ _).mpr ⟨rfl,hv⟩)

private theorem repaired_closed (F : Finset (Finset Y)) (D : Y → Finset (Finset V))
    (hF : Closed F) (ht : univ ∈ F) (hd : ∀ y, Down (D y)) :
    Closed (oldRows F V ∪ repairRows D) := by
  have hfull : (univ : Finset (Y × V)) ∈ oldRows F V :=
    mem_image.mpr ⟨univ,ht,by ext p; simp⟩
  have hnew (A : Finset (Y × V)) {B : Finset (Y × V)} (hb : B ∈ repairRows D) :
      A ∪ B ∈ oldRows F V ∪ repairRows D := by
    obtain ⟨M,hm,rfl⟩ := mem_image.mp hb
    have he : A ∪ Mᶜ = (M \ A)ᶜ := by
      ext x
      simp only [mem_union,mem_sdiff,mem_compl]
      tauto
    rw [he]
    by_cases hz : M \ A = ∅
    · simpa [hz] using mem_union_left (repairRows D) hfull
    · exact mem_union_right _ (mem_image.mpr ⟨_, drops_down D hd hm sdiff_subset hz, rfl⟩)
  intro A hA B hB
  rcases mem_union.mp hB with ho | hn
  · rcases mem_union.mp hA with ho' | hn'
    · obtain ⟨S,hs,rfl⟩ := mem_image.mp ho'
      obtain ⟨T,ht,rfl⟩ := mem_image.mp ho
      exact mem_union_left _ (mem_image.mpr ⟨S ∪ T,hF _ hs _ ht,by ext p; simp⟩)
    · rw [union_comm A B]
      exact hnew B hn'
  · exact hnew A hn

/-- Fibrewise omission complexes repair all degree differences at their stated finite
cost. Both the lifted family and the resulting family remain ordinary sets of rows. -/
theorem apply_fibre_repair [Nonempty V] (F : Finset (Finset Y)) (hF : Closed F)
    (h0 : ∅ ∉ F) (ht : univ ∈ F) (D : Y → Finset (Finset V))
    (hd : ∀ y, Down (D y)) (hproper : ∀ y, univ ∉ D y)
    (μ K : ℕ) (hmin : ∀ y, μ ≤ freq F y)
    (hdeg : ∀ y v, freq (D y) v = freq F y - μ + 1)
    (hK : ∀ y v, freq (D y) v ≤ K) :
    ∃ (H : Finset (Finset (Y × V))) (C : ℕ), Closed H ∧ ∅ ∉ H ∧ univ ∈ H ∧
      H.card = F.card + C ∧ C ≤ Fintype.card Y * (Fintype.card V*K) ∧
      ∀ w, freq H w + 1 = μ + C := by
  classical
  let H := oldRows F V ∪ repairRows D
  let C := (drops D).card
  have hdis := repair_disjoint F D hproper
  have hNo : ∅ ∉ H := by
    intro h
    rcases mem_union.mp h with ho | hn
    · obtain ⟨S,hS,he⟩ := mem_image.mp ho
      have hz : S = ∅ := old_injective (V := V) (by simpa using he)
      exact h0 (hz ▸ hS)
    · obtain ⟨M,hM,he⟩ := mem_image.mp hn
      obtain ⟨y,S,hS,_,rfl⟩ := (mem_drops D _).mp hM
      have he' : within y S = univ := by simpa using congrArg (fun T : Finset (Y × V) => Tᶜ) he
      apply hproper y
      have hs' : S = univ := eq_univ_iff_forall.mpr fun v => by
        have hm : (y,v) ∈ within y S := he'.symm ▸ mem_univ _
        exact ((within_mem _ _ _ _).mp hm).2
      exact hs' ▸ hS
  refine ⟨H,C,repaired_closed _ _ hF ht hd,hNo,
    mem_union_left _ (mem_image.mpr ⟨univ,ht,by ext p; simp⟩),?_,drops_count _ K hK,?_⟩
  · rw [show H = oldRows F V ∪ repairRows D from rfl, card_union_of_disjoint hdis,
      oldRows, card_image_of_injective _ old_injective, repairRows, card_image_of_injective _ compl_injective]
  · rintro ⟨y,v⟩
    change freq (oldRows F V ∪ repairRows D) (y,v) + 1 = _
    rw [freq_disjoint_union _ _ hdis, old_freq]
    have h := repair_freq D y v
    rw [hdeg] at h
    have hm := hmin y
    dsimp [C]
    omega

#print axioms apply_fibre_repair
end FranklCyclic
