import RealWeightedFrankl
namespace WeightedPower
open Finset FranklCyclic
variable {X Y : Type*} [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y]

def slotEmbed {k : ℕ} (j : Fin k) (f : X ↪ Y) : X ↪ Fin k × Y where
  toFun x := (j,f x)
  inj' := fun _ _ h => f.injective (congrArg Prod.snd h)

@[simp] theorem slotEmbed_apply {k : ℕ} (j : Fin k) (f : X ↪ Y) (x : X) :
    slotEmbed j f x=(j,f x) := rfl

theorem pack_add {k : ℕ} (j : Fin k) (v : Fin k → Finset Y) (b : Finset X) (f : X ↪ Y) :
    flattenRow (fun i => if i=j then v i∪b.map f else v i) =
      flattenRow v∪b.map (slotEmbed j f) := by
  ext ⟨i,y⟩
  by_cases eq : i=j
  · subst i;simp [flattenRow,mem_map]
  · simp [flattenRow,mem_map,eq,Ne.symm eq]

/-- Add an isomorphic copy of any prescribed root family to an ordinary strict
counterexample stable under those roots. Taking a power pays for the added rows. -/
theorem amplify_and_adjoin [Nonempty Y] (F : Finset (Finset X)) (H : Finset (Finset Y))
    (f : X ↪ Y) (fc : Closed F) (hc : Closed H) (ht : univ∈H)
    (bad : ∀ y, 2*freq H y<H.card) (stable : ∀ a∈H, ∀ b∈F, a∪b.map f∈H) :
    ∃ (k : ℕ) (C : Finset (Finset (Fin (k+1) × Y))) (g : X ↪ Fin (k+1) × Y),
      Closed C ∧ (∀ b∈F, b.map g∈C) ∧ (∀ z, 2*freq C z<C.card) := by
  classical
  let k := 2*F.card+1
  let j : Fin (k+1) := 0
  let g := slotEmbed j f
  let B := F.image (fun b => b.map g)
  let P := powerFamily H (k+1)
  let C := P∪B
  have bc : Closed B := by
    intro a ha b hb
    obtain ⟨a0,ha0,rfl⟩ := mem_image.mp ha
    obtain ⟨b0,hb0,rfl⟩ := mem_image.mp hb
    exact mem_image.mpr ⟨a0∪b0,fc _ ha0 _ hb0,Finset.map_union _ _⟩
  have pc : Closed P := powerFamily_closed H _ hc
  have mix {a b} (ha : a∈P) (hb : b∈B) : a∪b∈P := by
    obtain ⟨v,hv,rfl⟩ := mem_image.mp ha
    obtain ⟨s,hs,rfl⟩ := mem_image.mp hb
    refine mem_image.mpr ⟨_,?_,pack_add j v s f⟩
    apply Fintype.mem_piFinset.mpr
    intro i;split
    · exact stable _ (Fintype.mem_piFinset.mp hv i) _ hs
    · exact Fintype.mem_piFinset.mp hv i
  refine ⟨k,C,g,?_,?_,?_⟩
  · intro a ha b hb
    rcases mem_union.mp ha with ha|ha <;> rcases mem_union.mp hb with hb|hb
    · exact mem_union_left _ (pc _ ha _ hb)
    · exact mem_union_left _ (mix ha hb)
    · exact mem_union_left _ (union_comm a b ▸ mix hb ha)
    · exact mem_union_right _ (bc _ ha _ hb)
  · intro b hb
    exact mem_union_right _ (mem_image.mpr ⟨_,hb,rfl⟩)
  · rintro ⟨i,y⟩
    have ht1 : 1≤freq H y := card_pos.mpr ⟨univ,mem_filter.mpr ⟨ht,mem_univ _⟩⟩
    have gt := bad y
    have two : 2≤H.card := by omega
    have large : 2*F.card < H.card^k := by
      have hh : k<2^k := Nat.lt_two_pow_self
      have h2 := Nat.pow_le_pow_left two k
      dsimp [k] at *;omega
    have HB : B.card≤F.card := card_image_le
    have sz : P.card≤C.card := card_le_card subset_union_left
    have fbound : freq C (i,y) ≤ freq P (i,y)+B.card := by
      change ((P∪B).filter _).card≤(P.filter _).card+B.card
      rw [filter_union]
      exact (card_union_le _ _).trans (Nat.add_le_add_left (card_le_card (filter_subset _ _)) _)
    change (powerFamily H (k+1)).card≤C.card at sz
    rw [powerFamily_card,pow_succ] at sz
    change freq C (i,y)≤freq (powerFamily H (k+1)) (i,y)+B.card at fbound
    rw [powerFamily_freq] at fbound
    have h := Nat.mul_le_mul_right (H.card^k) (show 2*freq H y+1≤H.card by omega)
    rw [Nat.add_mul,one_mul,Nat.mul_assoc,Nat.mul_comm H.card (H.card^k)] at h
    omega

/-- Any strict real monotone weighted counterexample can be embedded,
member-size preservingly, into an ordinary strict counterexample. Thus every
dimension-free forbidden subconfiguration also rules out weighted failure. -/
theorem real_counter_contains [Nonempty X] (F : Finset (Finset X)) (hF : Closed F)
    (hTop : univ∈F) (w : F → ℝ) (mono : Monotone w) (nn : ∀ r, 0≤w r)
    (mass : 0<∑ r, w r)
    (strict : ∀ x : X, 2*(∑ r : F, if x∈(r : Finset X) then w r else 0)<∑ r, w r) :
    ∃ (k t : ℕ) (C : Finset (Finset (Fin (t+1) × (Fin k × X))))
      (g : X ↪ Fin (t+1) × (Fin k × X)), 0<k ∧ Closed C ∧
         (∀ b∈F, b.map g∈C) ∧ (∀ z, 2*freq C z<C.card) := by
  classical
  obtain ⟨k,H,hk,hc,ht,hs,hu,rep⟩ := real_counter_presented F hF hTop w mono nn mass strict
  let j : Fin k := ⟨0,hk⟩
  letI : Nonempty (Fin k) := ⟨j⟩
  let f := slotEmbed j (Function.Embedding.refl X)
  have stable (a : Finset (Fin k × X)) (ha : a∈H) (b : Finset X) (hb : b∈F) : a∪b.map f∈H := by
    obtain ⟨v,he⟩ := rep a ha
    let v' := fun (i : Fin k) => if i=j then
      (⟨(v i : Finset X)∪b,hF _ (v i).2 _ hb⟩ : F) else v i
    have hrepr : flattenRow (fun i => (v' i : Finset X))=a∪b.map f := by
      rw [he]
      have h := pack_add j (fun i => (v i : Finset X)) b (Function.Embedding.refl X)
      change _=flattenRow (fun i => (v i : Finset X))∪b.map (slotEmbed j (Function.Embedding.refl X))
      rw [←h]
      congr 1
      funext i
      by_cases hi : i=j <;> simp [v',hi]
    rw [←hrepr]
    exact hu a ha v' (by rw [hrepr];exact subset_union_left)
  obtain ⟨t,C,g,cclosed,embed,bad⟩ := amplify_and_adjoin F H f hF hc ht hs stable
  exact ⟨k,t,C,g,hk,cclosed,embed,bad⟩

#print axioms real_counter_contains
#print axioms amplify_and_adjoin
end WeightedPower
