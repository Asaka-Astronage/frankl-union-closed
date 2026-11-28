import LayerCounts

namespace FranklCyclic
open Finset
universe u
variable {ι α : Type*} [Fintype ι] [Fintype α] [DecidableEq α]

def flattenRow (w : ι → Finset α) : Finset (ι × α) := univ.filter fun p => p.2 ∈ w p.1

theorem flattenRow_injective : Function.Injective (flattenRow (ι := ι) (α := α)) := by
  intro v w he
  funext i
  ext x
  have hm : (i,x) ∈ flattenRow v ↔ (i,x) ∈ flattenRow w := by rw [he]
  simpa [flattenRow] using hm

variable [DecidableEq ι]

theorem flatten_freq (S : Finset (ι → Finset α)) (i : ι) (x : α) :
    freq (S.image flattenRow) (i,x) = (S.filter fun w => x ∈ w i).card := by
  classical
  rw [freq, filter_image, card_image_of_injective _ flattenRow_injective]
  simp [flattenRow]

theorem flatten_closed (S : Finset (ι → Finset α))
    (hS : ∀ v ∈ S, ∀ w ∈ S, (fun i => v i ∪ w i) ∈ S) : Closed (S.image flattenRow) := by
  intro A hA B hB
  obtain ⟨v, hv, rfl⟩ := mem_image.mp hA
  obtain ⟨w, hw, rfl⟩ := mem_image.mp hB
  apply mem_image.mpr
  refine ⟨fun i => v i ∪ w i, hS _ hv _ hw, ?_⟩
  ext ⟨i, x⟩
  simp [flattenRow]

def powerFamily (F : Finset (Finset α)) (k : ℕ) : Finset (Finset (Fin k × α)) :=
  (repeatRows F k).image flattenRow

theorem powerFamily_card (F : Finset (Finset α)) (k : ℕ) : (powerFamily F k).card = F.card^k := by
  rw [powerFamily, card_image_of_injective _ flattenRow_injective, repeatRows_card]

theorem powerFamily_freq (F : Finset (Finset α)) (k : ℕ) (j : Fin (k+1)) (x : α) :
    freq (powerFamily F (k+1)) (j,x) = freq F x * F.card^k := by
  rw [powerFamily, flatten_freq]
  exact repeatRows_event F k j (fun A => x ∈ A)

theorem powerFamily_closed (F : Finset (Finset α)) (k : ℕ) (hF : Closed F) :
    Closed (powerFamily F k) := by
  apply flatten_closed
  intro v hv w hw
  exact Fintype.mem_piFinset.mpr fun j =>
    hF _ (Fintype.mem_piFinset.mp hv j) _ (Fintype.mem_piFinset.mp hw j)

theorem powerFamily_has_bounds (F : Finset (Finset α)) (k : ℕ) (h0 : ∅ ∈ F) (ht : univ ∈ F) :
    ∅ ∈ powerFamily F k ∧ univ ∈ powerFamily F k := by
  constructor
  · exact mem_image.mpr ⟨fun _ => ∅, Fintype.mem_piFinset.mpr fun _ => h0,
      by ext p; simp [flattenRow]⟩
  · exact mem_image.mpr ⟨fun _ => univ, Fintype.mem_piFinset.mpr fun _ => ht,
      by ext p; simp [flattenRow]⟩

/-- Preparation preserves any strict rational frequency bound, while providing the
empty set, the full set, and every coatom required for strict mixed-layer contraction. -/
theorem prepare_counterexample {U : Type u} [Fintype U] [DecidableEq U] [Nonempty U]
    (F : Finset (Finset U)) (a b : ℕ) (ha : 0 < a)
    (hF : Closed F) (htop : univ ∈ F) (hbound : ∀ x, b*freq F x < a*F.card) :
    ∃ (V : Type u) (_ : Fintype V) (_ : DecidableEq V) (_ : Nonempty V) (K : Finset (Finset V)),
      Closed K ∧ ∅ ∈ K ∧ univ ∈ K ∧ coatoms V ⊆ K ∧ ∀ x, b*freq K x < a*K.card := by
  classical
  let G := insert ∅ F
  have hGt : univ ∈ G := mem_insert_of_mem htop
  have hG0 : ∅ ∈ G := mem_insert_self _ _
  have hG : Closed G := closed_insert_empty _ hF
  have hGcard : F.card ≤ G.card := card_le_card (subset_insert _ _)
  have hGbound (x : U) : b*freq G x < a*G.card := by
    have hf : freq G x = freq F x := by simp [G, freq, filter_insert]
    rw [hf]
    exact (hbound x).trans_le (Nat.mul_le_mul_left _ hGcard)
  have hN : 2 ≤ G.card := by
    have hsub : ({∅, univ} : Finset (Finset U)) ⊆ G := by
      intro A hA
      simp only [mem_insert, mem_singleton] at hA
      rcases hA with rfl | rfl
      · exact hG0
      · exact hGt
    simpa [Finset.univ_nonempty.ne_empty.symm] using card_le_card hsub
  let t := b * Fintype.card U
  let k := 2*(2*t+1)
  let V := Fin (k+1) × U
  let P := powerFamily G (k+1)
  let K := P ∪ coatoms V
  have hn : Fintype.card V = (k+1) * Fintype.card U := by simp [V, Fintype.card_prod]
  have hP : Closed P := powerFamily_closed _ _ hG
  obtain ⟨hP0, hPt⟩ := powerFamily_has_bounds G (k+1) hG0 hGt
  have hgrow : b * Fintype.card V < G.card^k := by
    calc
      b * Fintype.card V = (k+1)*t := by rw [hn]; dsimp [t]; ring
      _ < 2*(2*t+1)^2+1 := by dsimp [k]; nlinarith
      _ ≤ 2^k := Nat.two_mul_sq_add_one_le_two_pow_two_mul _
      _ ≤ G.card^k := Nat.pow_le_pow_left hN _
  refine ⟨V, inferInstance, inferInstance, inferInstance, K, closed_adjoin_coatoms _ hP hPt,
    mem_union_left _ hP0, mem_union_left _ hPt, subset_union_right, ?_⟩
  rintro ⟨j,x⟩
  have hfreq : freq K (j,x) ≤ freq P (j,x) + Fintype.card V := by
    unfold freq
    dsimp only [K]
    rw [filter_union]
    exact (card_union_le _ _).trans (Nat.add_le_add_left ((card_le_card (filter_subset _ _)).trans
      (card_coatoms (α := V)).le) _)
  have hcard : G.card^(k+1) ≤ K.card := by
    rw [← powerFamily_card]
    exact card_le_card subset_union_left
  have hfP : freq P (j,x) = freq G x * G.card^k := powerFamily_freq _ _ _ _
  calc
    b*freq K (j,x) ≤ b*(freq P (j,x) + Fintype.card V) := Nat.mul_le_mul_left _ hfreq
    _ < (b*freq G x + 1)*G.card^k := by rw [hfP]; nlinarith
    _ ≤ (a*G.card)*G.card^k := Nat.mul_le_mul_right _ (hGbound x)
    _ = a*G.card^(k+1) := by ring
    _ ≤ a*K.card := Nat.mul_le_mul_left _ hcard

#print axioms prepare_counterexample
end FranklCyclic
