import CMonDefs
import CMonLayers
import CMonMoments

open scoped BigOperators
namespace FranklMon

variable {X : Type*} [Fintype X] [DecidableEq X] {F : Finset (Finset X)} {k : ℕ}

omit [Fintype X] in
theorem mem_ground {x : X} : x ∈ ground F ↔ ∃ A ∈ F, x ∈ A := by
  simp [ground]

omit [Fintype X] in
theorem ground_mem {e : Bool} (hF : Admissible e F) : ground F ∈ F := by
  obtain ⟨x, hx⟩ := hF.active
  obtain ⟨A, hA, _⟩ := mem_ground.mp hx
  have hn : F.Nonempty := ⟨A, hA⟩
  rw [ground, ← Finset.sup_eq_biUnion, ← Finset.sup'_eq_sup hn]
  exact Finset.sup'_induction hn id hF.closed (fun _ h => h)

/-- The disjoint union of the k tagged rows. Each tuple can be read back
one fiber at a time, so mapping a finset through this encoding preserves counts. -/
def encode (F : Finset (Finset X)) (k : ℕ) : (Fin k → F) ↪ Finset (Fin k × X) where
  toFun a := Finset.univ.filter fun ix => ix.2 ∈ (a ix.1).val
  inj' := by
    intro a b h
    funext i
    apply Subtype.ext
    ext x
    simpa using Finset.ext_iff.mp h (i, x)

@[simp] theorem mem_encode (a : Fin k → F) (i : Fin k) (x : X) :
    (i, x) ∈ encode F k a ↔ x ∈ (a i).val := by
  change (i, x) ∈ Finset.univ.filter _ ↔ _
  simp

noncomputable def encodedLayer (P : F → ℝ) (k : ℕ) (t : ℝ) : Finset (Finset (Fin k × X)) :=
  (upperLevel (productMass P) t).map (encode F k)

omit [Fintype X] [DecidableEq X] in
theorem layer_upper (P : F → ℝ) (hP : ∀ A, 0 ≤ P A)
    (hmono : ∀ A B : F, A.val ⊆ B.val → P A ≤ P B)
    (t : ℝ) {a b : Fin k → F}
    (ha : a ∈ upperLevel (productMass P) t) (h : ∀ i, (a i).val ⊆ (b i).val) :
    b ∈ upperLevel (productMass P) t := by
  apply (mem_upperLevel ..).mpr
  exact ((mem_upperLevel ..).mp ha).trans
    (Finset.prod_le_prod₀ (fun i _ => hP (a i)) fun i _ => hmono _ _ (h i))

theorem layer_geometry {e : Bool} (hF : Admissible e F) (P : F → ℝ)
    (hP : ∀ A, 0 ≤ P A) (hmono : ∀ A B : F, A.val ⊆ B.val → P A ≤ P B)
    (hk : 0 < k) (t : ℝ) (hne : (upperLevel (productMass P (k := k)) t).Nonempty) :
    Admissible e (encodedLayer P k t) ∧
      ground (encodedLayer P k t) = Finset.univ ×ˢ ground F ∧
      Finset.univ ×ˢ ground F ∈ encodedLayer P k t := by
  classical
  let top : Fin k → F := fun _ => ⟨ground F, ground_mem hF⟩
  obtain ⟨a, ha⟩ := hne
  have htop := layer_upper P hP hmono t (b := top) ha (fun i x hx =>
    mem_ground.mpr ⟨_, (a i).property, hx⟩)
  have heq : encode F k top = Finset.univ ×ˢ ground F := by
    ext ⟨i, x⟩
    simp [top]
  have hmax : Finset.univ ×ˢ ground F ∈ encodedLayer P k t :=
    Finset.mem_map.mpr ⟨_, htop, heq⟩
  have hground : ground (encodedLayer P k t) = Finset.univ ×ˢ ground F := by
    ext ⟨i, x⟩
    constructor
    · intro h
      obtain ⟨B, hB, hx⟩ := mem_ground.mp h
      obtain ⟨b, _, rfl⟩ := Finset.mem_map.mp hB
      exact Finset.mem_product.mpr ⟨Finset.mem_univ _, mem_ground.mpr
        ⟨_, (b i).property, (mem_encode ..).mp hx⟩⟩
    · exact fun h => mem_ground.mpr ⟨_, hmax, h⟩
  refine ⟨⟨?_, ?_, ?_⟩, hground, hmax⟩
  · intro A hA B hB
    obtain ⟨a, ha, rfl⟩ := Finset.mem_map.mp hA
    obtain ⟨b, _, rfl⟩ := Finset.mem_map.mp hB
    let u : Fin k → F := fun i => ⟨(a i).val ∪ (b i).val,
      hF.closed _ (a i).property _ (b i).property⟩
    refine Finset.mem_map.mpr ⟨u, layer_upper P hP hmono t ha (fun _ => Finset.subset_union_left), ?_⟩
    ext ⟨i, x⟩
    simp [u]
  · obtain ⟨x, hx⟩ := hF.active
    rw [hground]
    exact ⟨(⟨0, hk⟩, x), Finset.mem_product.mpr ⟨Finset.mem_univ _, hx⟩⟩
  · intro he hempty
    obtain ⟨b, _, hb⟩ := Finset.mem_map.mp hempty
    let i : Fin k := ⟨0, hk⟩
    have hrow : (b i).val = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro x hx
      have hx' := (mem_encode b i x).mpr hx
      rw [hb] at hx'
      exact Finset.notMem_empty _ hx'
    exact hF.empty_rule he (hrow ▸ (b i).property)

variable {A : Type*} [Fintype A]

include A in
theorem perm_mem_level (P : A → ℝ) (t : ℝ) (σ : Equiv.Perm (Fin k)) (a : Fin k → A) :
    a ∘ σ ∈ upperLevel (productMass P) t ↔ a ∈ upperLevel (productMass P) t := by
  simp only [mem_upperLevel, productMass, Function.comp_apply]
  rw [Equiv.prod_comp σ (fun i => P (a i))]

/-- All coordinate sums of the same observable coincide in a symmetric level. -/
theorem copy_sum_eq (P b : A → ℝ) (t : ℝ) (i j : Fin k) :
    (∑ a ∈ upperLevel (productMass P) t, b (a i)) =
      ∑ a ∈ upperLevel (productMass P) t, b (a j) := by
  classical
  let σ := Equiv.swap i j
  let e : (Fin k → A) ≃ (Fin k → A) := σ.symm.arrowCongr (Equiv.refl A)
  apply Finset.sum_equiv e
  · intro a
    exact (perm_mem_level P t σ a).symm
  · intro a _
    change b (a i) = b (a (Equiv.swap i j j))
    simp

def bit (x : X) (A : F) : ℝ := if x ∈ A.val then 1 else 0

theorem freq_encoded (P : F → ℝ) (t : ℝ) (i : Fin k) (x : X) :
    freq (encodedLayer P k t) (i, x) =
      (∑ a ∈ upperLevel (productMass P) t, bit x (a i)) /
        (upperLevel (productMass P (k := k)) t).card := by
  classical
  unfold freq encodedLayer
  rw [Finset.filter_map, Finset.card_map, Finset.card_map]
  congr 1
  simp [bit, ← Finset.sum_boole]

end FranklMon
