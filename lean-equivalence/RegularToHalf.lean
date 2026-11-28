import CyclicReduction

namespace FranklCyclic
open Finset
universe u
variable {α β : Type u} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]

def liftRow (π : β → α) (A : Finset α) : Finset β := univ.filter fun b => π b ∈ A

private theorem lift_inj (π : β → α) (hs : Function.Surjective π) :
    Function.Injective (liftRow π) := by
  intro A B he
  ext a
  obtain ⟨b, rfl⟩ := hs a
  have hm : b ∈ liftRow π A ↔ b ∈ liftRow π B := by rw [he]
  simpa [liftRow] using hm

private theorem lift_count (F : Finset (Finset α)) (π : β → α) (hs : Function.Surjective π)
    (b : β) : freq (F.image (liftRow π)) b = freq F (π b) := by
  have he : ((F.image (liftRow π)).filter fun A => b ∈ A) =
      (F.filter fun A => π b ∈ A).image (liftRow π) := by
    ext A
    simp only [mem_filter, mem_image]
    constructor
    · rintro ⟨⟨S, hS, rfl⟩, hb⟩
      exact ⟨S, ⟨hS, (mem_filter.mp hb).2⟩, rfl⟩
    · rintro ⟨S, ⟨hS, hb⟩, rfl⟩
      exact ⟨⟨S, hS, rfl⟩, mem_filter.mpr ⟨mem_univ _, hb⟩⟩
  rw [freq, he, card_image_of_injective _ (lift_inj π hs)]
  rfl

private theorem lift_closed (F : Finset (Finset α)) (hF : Closed F) (π : β → α) :
    Closed (F.image (liftRow π)) := by
  intro A hA B hB
  obtain ⟨S, hS, rfl⟩ := mem_image.mp hA
  obtain ⟨T, hT, rfl⟩ := mem_image.mp hB
  apply mem_image.mpr
  refine ⟨S ∪ T, hF _ hS _ hT, ?_⟩
  ext b
  simp [liftRow]

private theorem lift_disjoint_coatoms (F : Finset (Finset α)) (π : β → α)
    (htwin : ∀ b, ∃ c, c ≠ b ∧ π c = π b) : Disjoint (F.image (liftRow π)) (coatoms β) := by
  rw [disjoint_left]
  intro S hS hc
  obtain ⟨A, _, rfl⟩ := mem_image.mp hS
  obtain ⟨b, _, he⟩ := mem_image.mp hc
  obtain ⟨c, hcb, hp⟩ := htwin b
  have hc' : c ∈ coatom b := by simp [coatom, hcb]
  rw [he] at hc'
  have hb' : b ∈ liftRow π A := by simpa [liftRow, hp] using hc'
  rw [← he] at hb'
  simp [coatom] at hb'

private def blockPair (p : Finset α × Finset β) : Finset (α ⊕ β) := p.1.disjSum p.2

private theorem block_inj : Function.Injective (blockPair (α := α) (β := β)) := by
  rintro ⟨A, B⟩ ⟨C, D⟩ h
  simpa [blockPair] using h

private def box (F : Finset (Finset α)) (G : Finset (Finset β)) :
    Finset (Finset (α ⊕ β)) := (F ×ˢ G).image blockPair

private theorem box_card (F : Finset (Finset α)) (G : Finset (Finset β)) :
    (box F G).card = F.card * G.card := by
  simp [box, card_image_of_injective _ block_inj]

private theorem box_freq_left (F : Finset (Finset α)) (G : Finset (Finset β)) (x : α) :
    freq (box F G) (Sum.inl x) = freq F x * G.card := by
  have he : ((box F G).filter fun A => Sum.inl x ∈ A) =
      ((F.filter fun A => x ∈ A) ×ˢ G).image blockPair := by
    ext A
    constructor
    · rintro h
      obtain ⟨ha, hx⟩ := mem_filter.mp h
      obtain ⟨⟨S, T⟩, hST, rfl⟩ := mem_image.mp ha
      obtain ⟨hs, ht⟩ := mem_product.mp hST
      exact mem_image.mpr ⟨(S,T), mem_product.mpr
        ⟨mem_filter.mpr ⟨hs, inl_mem_disjSum.mp hx⟩, ht⟩, rfl⟩
    · rintro h
      obtain ⟨⟨S, T⟩, hST, rfl⟩ := mem_image.mp h
      obtain ⟨hs, ht⟩ := mem_product.mp hST
      obtain ⟨hs', hx⟩ := mem_filter.mp hs
      exact mem_filter.mpr ⟨mem_image.mpr ⟨(S,T), mem_product.mpr ⟨hs', ht⟩, rfl⟩,
        inl_mem_disjSum.mpr hx⟩
  rw [freq, he, card_image_of_injective _ block_inj, card_product]
  rfl

private theorem box_freq_right (F : Finset (Finset α)) (G : Finset (Finset β)) (y : β) :
    freq (box F G) (Sum.inr y) = F.card * freq G y := by
  have he : ((box F G).filter fun A => Sum.inr y ∈ A) =
      (F ×ˢ (G.filter fun B => y ∈ B)).image blockPair := by
    ext A
    constructor
    · rintro h
      obtain ⟨ha, hy⟩ := mem_filter.mp h
      obtain ⟨⟨S, T⟩, hST, rfl⟩ := mem_image.mp ha
      obtain ⟨hs, ht⟩ := mem_product.mp hST
      exact mem_image.mpr ⟨(S,T), mem_product.mpr
        ⟨hs, mem_filter.mpr ⟨ht, inr_mem_disjSum.mp hy⟩⟩, rfl⟩
    · rintro h
      obtain ⟨⟨S, T⟩, hST, rfl⟩ := mem_image.mp h
      obtain ⟨hs, ht⟩ := mem_product.mp hST
      obtain ⟨ht', hy⟩ := mem_filter.mp ht
      exact mem_filter.mpr ⟨mem_image.mpr ⟨(S,T), mem_product.mpr ⟨hs, ht'⟩, rfl⟩,
        inr_mem_disjSum.mpr hy⟩
  rw [freq, he, card_image_of_injective _ block_inj, card_product]
  rfl

private theorem box_closed (F : Finset (Finset α)) (G : Finset (Finset β))
    (hF : Closed F) (hG : Closed G) : Closed (box F G) := by
  intro A hA B hB
  obtain ⟨⟨S, T⟩, hST, rfl⟩ := mem_image.mp hA
  obtain ⟨⟨U, V⟩, hUV, rfl⟩ := mem_image.mp hB
  obtain ⟨hs, ht⟩ := mem_product.mp hST
  obtain ⟨hu, hv⟩ := mem_product.mp hUV
  apply mem_image.mpr
  refine ⟨(S ∪ U, T ∪ V), mem_product.mpr ⟨hF _ hs _ hu, hG _ ht _ hv⟩, ?_⟩
  ext x
  cases x <;> simp [blockPair]

/-- The family properties required by the exact-half padding step. -/
structure FamilyData (α : Type u) [Fintype α] [DecidableEq α] (F : Finset (Finset α))
    (M f : ℕ) : Prop where
  closed : Closed F
  full : univ ∈ F
  noEmpty : ∅ ∉ F
  size_eq : F.card = M
  regular : ∀ x, freq F x = f

private theorem data_box {F : Finset (Finset α)} {G : Finset (Finset β)} {M m f g : ℕ}
    (hF : FamilyData α F M f) (hG : FamilyData β G m g) (hfg : f*m = M*g) :
    FamilyData (α ⊕ β) (box F G) (M*m) (f*m) := by
  refine ⟨box_closed _ _ hF.closed hG.closed, ?_, ?_, ?_, ?_⟩
  · apply mem_image.mpr
    refine ⟨(univ, univ), mem_product.mpr ⟨hF.full, hG.full⟩, ?_⟩
    ext x
    cases x <;> simp [blockPair]
  · intro h
    obtain ⟨⟨A, B⟩, hAB, he⟩ := mem_image.mp h
    apply hF.noEmpty
    have ha : A = ∅ := by
      ext a
      have hm : Sum.inl a ∉ blockPair (A, B) := by rw [he]; simp
      simpa [blockPair] using hm
    simpa [ha] using (mem_product.mp hAB).1
  · rw [box_card, hF.size_eq, hG.size_eq]
  · intro x
    cases x with
    | inl a => rw [box_freq_left, hF.regular, hG.size_eq]
    | inr b => rw [box_freq_right, hF.size_eq, hG.regular, ← hfg]

private theorem powers_exist {F : Finset (Finset α)} {M f : ℕ} (hF : FamilyData α F M f)
    (k : ℕ) : ∃ (β : Type u) (_ : Fintype β) (_ : DecidableEq β) (G : Finset (Finset β)),
      Fintype.card β = (k+1)*Fintype.card α ∧ FamilyData β G (M^(k+1)) (f*M^k) := by
  induction k with
  | zero => exact ⟨α, inferInstance, inferInstance, F, by simp, by simpa using hF⟩
  | succ k ih =>
    obtain ⟨β, hb, db, G, hcard, hG⟩ := ih
    letI := hb
    letI := db
    refine ⟨α ⊕ β, inferInstance, inferInstance, box F G, ?_, ?_⟩
    · rw [Fintype.card_sum, hcard]
      ring
    · have hfg : f * M^(k+1) = M * (f*M^k) := by rw [pow_succ]; ring
      have ht := data_box hF hG hfg
      convert ht using 1
      ring

private def owner (a₀ : α) (e : ℕ) : ((α × Bool) ⊕ Fin e) → α :=
  Sum.elim Prod.fst (fun _ => a₀)

private theorem owner_surjective (a₀ : α) (e : ℕ) : Function.Surjective (owner a₀ e) :=
  fun x => ⟨Sum.inl (x, false), rfl⟩

private theorem owner_twin (a₀ : α) (e : ℕ) (b : (α × Bool) ⊕ Fin e) :
    ∃ c, c ≠ b ∧ owner a₀ e c = owner a₀ e b := by
  cases b with
  | inl p =>
    obtain ⟨a, bit⟩ := p
    refine ⟨Sum.inl (a, !bit), ?_, rfl⟩
    cases bit <;> simp
  | inr j => exact ⟨Sum.inl (a₀, false), by simp, rfl⟩

private theorem pad_to_half [Nonempty α] {F : Finset (Finset α)} {M f m : ℕ}
    (hF : FamilyData α F M f) (hm : 2 * Fintype.card α ≤ m)
    (hbal : M + 2 = m + 2 * f) :
    ∃ (V : Type u) (_ : Fintype V) (_ : DecidableEq V) (G : Finset (Finset V)),
       Closed G ∧ univ ∈ G ∧ ∅ ∉ G ∧ (∀ x, 2 * freq G x = G.card) ∧ coatoms V ⊆ G := by
  classical
  let e := m - 2 * Fintype.card α
  let V := (α × Bool) ⊕ Fin e
  let a₀ : α := Classical.choice inferInstance
  let π : V → α := owner a₀ e
  let G := F.image (liftRow π)
  have hs : Function.Surjective π := owner_surjective a₀ e
  have hsize : Fintype.card V = m := by
    simp [V, Fintype.card_sum, Fintype.card_prod, e]
    omega
  have hpos : 0 < Fintype.card α := Fintype.card_pos
  have hn : 2 ≤ Fintype.card V := by omega
  have hd : Disjoint G (coatoms V) := lift_disjoint_coatoms _ π (owner_twin a₀ e)
  have hfull : univ ∈ G := mem_image.mpr ⟨univ, hF.full, by ext x; simp [liftRow]⟩
  have he : ∅ ∉ G := by
    intro hz
    obtain ⟨A, hA, ha⟩ := mem_image.mp hz
    have : A = ∅ := (lift_inj π hs) (by simpa [liftRow] using ha)
    exact hF.noEmpty (this ▸ hA)
  have hc : ∅ ∉ coatoms V := by
    intro hz
    obtain ⟨b, _, hb⟩ := mem_image.mp hz
    have h := congrArg card hb
    rw [coatom, card_erase_of_mem (mem_univ b), card_univ, card_empty] at h
    omega
  have hG : G.card = M := by
    rw [show G = F.image (liftRow π) from rfl, card_image_of_injective _ (lift_inj π hs),
      hF.size_eq]
  refine ⟨V, inferInstance, inferInstance, G ∪ coatoms V,
    closed_adjoin_coatoms _ (lift_closed F hF.closed π) hfull, mem_union_left _ hfull,
    fun hz => (mem_union.mp hz).elim he hc, ?_, subset_union_right⟩
  apply exactly_half_after_padding _ f hd
  · intro x
    exact (lift_count F π hs x).trans (hF.regular _)
  · omega
  · omega

/-- From any strict, regular, empty-free counterexample on its support, construct an
empty-free exactly-half union-closed family containing every coatom. -/
theorem regular_empty_free_to_all_half [Nonempty α] {F : Finset (Finset α)} {M f : ℕ}
    (hF : FamilyData α F M f) (hstrict : 2*f < M) :
    ∃ (V : Type u) (_ : Fintype V) (_ : DecidableEq V) (G : Finset (Finset V)),
       Closed G ∧ univ ∈ G ∧ ∅ ∉ G ∧ (∀ x, 2 * freq G x = G.card) ∧ coatoms V ⊆ G := by
  classical
  let x : α := Classical.choice inferInstance
  have hfreq : 0 < freq F x := card_pos.mpr ⟨univ, mem_filter.mpr ⟨hF.full, mem_univ _⟩⟩
  rw [hF.regular] at hfreq
  have hM : 2 ≤ M := by omega
  let d := Fintype.card α
  let k := 2*(2*d+1)
  obtain ⟨V, vF, vD, G, hV, hG⟩ := powers_exist hF k
  let _ : Fintype V := vF
  let _ : DecidableEq V := vD
  have hVpos : 0 < Fintype.card V := by rw [hV]; positivity
  let _ : Nonempty V := Fintype.card_pos_iff.mp hVpos
  have hu : 2 * Fintype.card V ≤ 2^k := by
    calc
      2 * Fintype.card V = 2 * ((k+1)*d) := by rw [hV]
      _ ≤ 2*(2*d+1)^2+1 := by dsimp [k]; nlinarith
      _ ≤ 2^k := Nat.two_mul_sq_add_one_le_two_pow_two_mul _
  have hpow : 2^k ≤ M^k := Nat.pow_le_pow_left hM k
  have hr : 2*(f*M^k) + M^k ≤ M^(k+1) := by
    calc
      2*(f*M^k) + M^k = (2*f+1)*M^k := by ring
      _ ≤ M*M^k := Nat.mul_le_mul_right _ hstrict
      _ = M^(k+1) := by ring
  let m := M^(k+1) - 2*(f*M^k) + 2
  apply pad_to_half (m := m) hG
  · dsimp [m]
    omega
  · dsimp [m]
    omega

#print axioms regular_empty_free_to_all_half

end FranklCyclic
