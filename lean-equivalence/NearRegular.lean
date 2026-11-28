import ModeTemplate

namespace FranklCyclic
open Finset
variable {α U : Type*} [Fintype α] [Fintype U] [DecidableEq α] [DecidableEq U] {a b : ℕ}

private def mixedIndices (U : Type*) [Fintype U] [DecidableEq U] : Finset (Finset U) :=
  univ.filter fun s => 1 < s.card

def modeWords (T : ModeTemplate α U a b) (k : ℕ) :
    Finset (Fin k → Finset (α × Bool)) :=
  (univ.biUnion fun u => repeatRows (modeAlphabet T.base (T.masks u)) k) ∪
  ((mixedIndices U).biUnion fun s => repeatRows (modeAlphabet T.base (mixMask T.masks s)) k)

private theorem mem_modeWords (T : ModeTemplate α U a b) {k : ℕ} (w : Fin k → Finset (α × Bool)) :
    w ∈ modeWords T k ↔ ∃ s : Finset U, s.Nonempty ∧
      w ∈ repeatRows (modeAlphabet T.base (mixMask T.masks s)) k := by
  classical
  constructor
  · intro h
    rcases mem_union.mp h with h | h
    · obtain ⟨u, _, hw⟩ := mem_biUnion.mp h
      exact ⟨{u}, singleton_nonempty u, by simpa [mixMask] using hw⟩
    · obtain ⟨s, hs, hw⟩ := mem_biUnion.mp h
      have hk := (mem_filter.mp hs).2
      exact ⟨s, card_pos.mp (by omega), hw⟩
  · rintro ⟨s, hs, hw⟩
    by_cases one : s.card = 1
    · obtain ⟨u, rfl⟩ := card_eq_one.mp one
      exact mem_union_left _ (mem_biUnion.mpr ⟨u, mem_univ _, by simpa [mixMask] using hw⟩)
    · exact mem_union_right _ (mem_biUnion.mpr ⟨s, mem_filter.mpr
        ⟨mem_univ _, by have := card_pos.mpr hs; omega⟩, hw⟩)

private theorem modeWords_closed (T : ModeTemplate α U a b) (k : ℕ) :
    Closed ((modeWords T k).image flattenRow) := by
  apply flatten_closed
  intro v hv w hw
  obtain ⟨s, hs, hv⟩ := (mem_modeWords T v).mp hv
  obtain ⟨t, ht, hw⟩ := (mem_modeWords T w).mp hw
  apply (mem_modeWords T _).mpr
  refine ⟨s ∪ t, hs.mono subset_union_left, Fintype.mem_piFinset.mpr fun j => ?_⟩
  obtain ⟨A, ha, hAj⟩ := mem_image.mp (Fintype.mem_piFinset.mp hv j)
  obtain ⟨B, hb, hBj⟩ := mem_image.mp (Fintype.mem_piFinset.mp hw j)
  apply mem_image.mpr
  refine ⟨A ∪ B, T.closed _ ha _ hb, ?_⟩
  rw [← hAj, ← hBj]
  ext ⟨x,side⟩
  simp [forceTwins, mixMask, union_biUnion]
  simp only [or_assoc, or_left_comm, or_comm]

private theorem modeWords_bounds (T : ModeTemplate α U a b) (z : ℕ) :
    ∅ ∉ (modeWords T (z+1)).image flattenRow ∧ univ ∈ (modeWords T (z+1)).image flattenRow := by
  classical
  have hu : 1 < Fintype.card U := T.twoModes
  let _ : Nontrivial U := Fintype.one_lt_card_iff_nontrivial.mp hu
  constructor
  · intro hz
    obtain ⟨w, hw, he⟩ := mem_image.mp hz
    obtain ⟨s, hs, hw'⟩ := (mem_modeWords T w).mp hw
    obtain ⟨u, hu⟩ := hs
    obtain ⟨v, hv⟩ := exists_ne u
    obtain ⟨x, hx, _⟩ := T.conflict u v hv.symm
    obtain ⟨A, _, hA⟩ := mem_image.mp (Fintype.mem_piFinset.mp hw' (0 : Fin (z+1)))
    have hx' : (x,false) ∈ w 0 := hA ▸ (mem_union_right _ (mem_biUnion.mpr ⟨u,hu,hx⟩) :
      (x,false) ∈ forceTwins (mixMask T.masks s) A)
    have hx'' : ((0 : Fin (z+1)), (x,false)) ∈ flattenRow w := by simpa [flattenRow] using hx'
    rw [he] at hx''
    simp at hx''
  · let u : U := Classical.choice inferInstance
    apply mem_image.mpr
    refine ⟨fun _ => univ, (mem_modeWords T _).mpr ⟨{u}, singleton_nonempty _, ?_⟩,
      by ext x; simp [flattenRow]⟩
    apply Fintype.mem_piFinset.mpr
    intro _
    exact mem_image.mpr ⟨univ, T.full, by ext p; simp [forceTwins]⟩

private theorem event_bounds (T : ModeTemplate α U a b) (k : ℕ)
    (P : (Fin k → Finset (α × Bool)) → Prop) [DecidablePred P] :
    let C := (Fintype.card U)^2 + (mixedIndices U).card
    let B := T.base.card
    let S := ∑ u, ((repeatRows (modeAlphabet T.base (T.masks u)) k).filter P).card
    let H := ((modeWords T k).filter P).card
    S ≤ H + C*(B-1)^k ∧ H ≤ S + C*(B-1)^k := by
  classical
  let I := (univ : Finset U)
  let J := mixedIndices U
  let A := fun u => (repeatRows (modeAlphabet T.base (T.masks u)) k).filter P
  let D := fun s => (repeatRows (modeAlphabet T.base (mixMask T.masks s)) k).filter P
  let K := (T.base.card-1)^k
  have hcap : ∀ i ∈ I, ∀ j ∈ I, i ≠ j → (A i ∩ A j).card ≤ K := by
    intro i _ j _ hij
    calc
      _ ≤ (repeatRows (modeAlphabet T.base (T.masks i)) k ∩
        repeatRows (modeAlphabet T.base (T.masks j)) k).card :=
          card_le_card (inter_subset_inter (filter_subset _ _) (filter_subset _ _))
      _ = _ := by rw [repeatRows_inter, repeatRows_card]
      _ ≤ K := Nat.pow_le_pow_left (Nat.le_pred_of_lt (single_alphabet_inter_lt _ T.empty
          _ _ (T.single i) (T.conflict i j hij))) _
  have hm (s : Finset U) (hs : s ∈ J) : (D s).card ≤ K := by
    calc
      _ ≤ (repeatRows (modeAlphabet T.base (mixMask T.masks s)) k).card :=
        card_le_card (filter_subset _ _)
      _ = _ := repeatRows_card _ _
      _ ≤ K := Nat.pow_le_pow_left (Nat.le_pred_of_lt (mixed_alphabet_card_lt _ T.full
        T.hasCoatoms _ T.conflict _ (mem_filter.mp hs).2)) _
  have he : (modeWords T k).filter P = I.biUnion A ∪ J.biUnion D := by
    simp [modeWords, I, J, A, D, filter_union, filter_biUnion]
  have hmain := sum_card_le_union_add_overlap I A K hcap
  have hextra : (J.biUnion D).card ≤ J.card*K := card_biUnion_le.trans
    (by simpa using sum_le_sum hm)
  have hI : I.card = Fintype.card U := card_univ
  change (∑ u ∈ I, (A u).card) ≤ ((modeWords T k).filter P).card + ((Fintype.card U)^2+J.card)*K ∧
    ((modeWords T k).filter P).card ≤ (∑ u ∈ I, (A u).card) + ((Fintype.card U)^2+J.card)*K
  rw [he]
  constructor
  · have hi : (I.biUnion A).card ≤ (I.biUnion A ∪ J.biUnion D).card := card_le_card subset_union_left
    rw [hI] at hmain
    nlinarith
  · have hsum : (I.biUnion A).card ≤ ∑ u ∈ I, (A u).card := card_biUnion_le
    have hu := card_union_le (I.biUnion A) (J.biUnion D)
    nlinarith

/-- Constructed finite empty-free families, with all member and incidence errors
bounded exponentially in the power and only linearly many ground points. -/
theorem nearly_regular_from_template (T : ModeTemplate α U a b) :
    ∃ C : ℕ, ∀ z : ℕ, ∃ G : Finset (Finset (Fin (z+1) × (α × Bool))),
      Closed G ∧ ∅ ∉ G ∧ univ ∈ G ∧
      (let model := Fintype.card U * T.base.card^(z+1)
       let err := C*(T.base.card-1)^(z+1)
       model ≤ G.card + err ∧ G.card ≤ model + err ∧
       ∀ x, a*model ≤ b*freq G x+b*err ∧ b*freq G x ≤ a*model+b*err) := by
  classical
  let C := (Fintype.card U)^2 + (mixedIndices U).card
  refine ⟨C, fun z => ?_⟩
  let G := (modeWords T (z+1)).image flattenRow
  obtain ⟨h0, ht⟩ := modeWords_bounds T z
  refine ⟨G, modeWords_closed T _, h0, ht, ?_⟩
  have hg : G.card = (modeWords T (z+1)).card := card_image_of_injective _ flattenRow_injective
  have hc (u : U) : (modeAlphabet T.base (T.masks u)).card = T.base.card :=
    single_mask_card _ _ (T.single u)
  have ha := event_bounds T (z+1) (fun _ => True)
  simp only [filter_true, repeatRows_card, hc, sum_const, card_univ, nsmul_eq_mul, Nat.cast_id] at ha
  dsimp only
  refine ⟨by simpa [hg,C] using ha.1, by simpa [hg,C] using ha.2, ?_⟩
  rintro ⟨j,y⟩
  have he := event_bounds T (z+1) (fun w => y ∈ w j)
  have model := dominant_word_freq _ T.masks T.single a b T.model z j y
  have hf : freq G (j,y) = ((modeWords T (z+1)).filter fun w => y ∈ w j).card :=
    flatten_freq _ j y
  rw [hf]
  constructor
  · have h := Nat.mul_le_mul_left b he.1
    rw [model, Nat.mul_add] at h
    simpa [C, Nat.mul_assoc] using h
  · have h := Nat.mul_le_mul_left b he.2
    rw [Nat.mul_add, model] at h
    simpa [C, Nat.mul_assoc] using h

#print axioms nearly_regular_from_template

structure NearData (Y : Type*) [Fintype Y] [DecidableEq Y] (F : Finset (Finset Y))
    (a b N t C k : ℕ) : Prop where
  closed : Closed F
  emptyFree : ∅ ∉ F
  full : univ ∈ F
  sizeLow : t*N^k ≤ F.card + C*(N-1)^k
  sizeHigh : F.card ≤ t*N^k + C*(N-1)^k
  degreeLow : ∀ x, a*(t*N^k) ≤ b*freq F x + b*(C*(N-1)^k)
  degreeHigh : ∀ x, b*freq F x ≤ a*(t*N^k) + b*(C*(N-1)^k)

universe u
/-- The complete implication from a general counterexample to genuine empty-free
families whose degrees all approximate a fixed rational strictly below one half. -/
theorem counterexample_to_nearly_regular {X : Type u} [Fintype X] [DecidableEq X] [Nonempty X]
    (F : Finset (Finset X)) (hF : Closed F) (htop : univ ∈ F)
    (hbad : ∀ x, 2*freq F x < F.card) :
    ∃ a b N t C m : ℕ, 0 < a ∧ 2*a < b ∧ 2 ≤ N ∧ 0 < t ∧
      ∀ z : ℕ, ∃ (Y : Type u) (_ : Fintype Y) (_ : DecidableEq Y) (_ : Nonempty Y)
        (G : Finset (Finset Y)), Fintype.card Y = (z+1)*m ∧ NearData Y G a b N t C (z+1) := by
  classical
  let a := 2*F.card-1
  let b := 4*F.card
  have hn : 0 < F.card := card_pos.mpr ⟨univ, htop⟩
  have ha : 0 < a := by dsimp [a]; omega
  have hb : 0 < b := by dsimp [b]; omega
  have hab : 2*a < b := by dsimp [a,b]; omega
  have hlow (x : X) : b*freq F x < a*F.card := by
    have h := hbad x
    have h1 : 4 * freq F x < a := by dsimp [a]; omega
    dsimp [b]
    nlinarith [Nat.mul_lt_mul_of_pos_right h1 hn]
  obtain ⟨V, fV, dV, nV, K, hk, hk0, hkt, hkc, hkb⟩ :=
    prepare_counterexample F a b ha hF htop hlow
  let _ : Fintype V := fV
  let _ : DecidableEq V := dV
  let _ : Nonempty V := nV
  obtain ⟨A, fA, dA, nA, t, ⟨T⟩⟩ := make_mode_template K a b hb hab.le hk hk0 hkt hkc hkb
  let _ : Fintype A := fA
  let _ : DecidableEq A := dA
  let _ : Nonempty A := nA
  obtain ⟨C, hC⟩ := nearly_regular_from_template T
  have hsize : 2 ≤ T.base.card := by
    have hs : ({∅, univ} : Finset (Finset A)) ⊆ T.base := by
      intro S hS
      simp only [mem_insert, mem_singleton] at hS
      rcases hS with rfl | rfl
      · exact T.empty
      · exact T.full
    simpa [Finset.univ_nonempty.ne_empty.symm] using card_le_card hs
  have htwo : 2 ≤ t := by simpa using T.twoModes
  refine ⟨a,b,T.base.card,t,C,Fintype.card (A × Bool),ha,hab,hsize,by omega, fun z => ?_⟩
  obtain ⟨G, hG, hG0, hGt, hLo, hHi, hD⟩ := hC z
  exact ⟨Fin (z+1) × (A × Bool), inferInstance, inferInstance, inferInstance, G,
    by simp [Fintype.card_prod], ⟨hG, hG0, hGt, by simpa using hLo, by simpa using hHi,
      fun x => by simpa using (hD x).1, fun x => by simpa using (hD x).2⟩⟩

#print axioms counterexample_to_nearly_regular
end FranklCyclic
