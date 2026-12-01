import CMonGeometry

open scoped BigOperators
namespace FranklMon

variable {X : Type*} [Fintype X] [DecidableEq X] {F : Finset (Finset X)}

noncomputable def law (w : F → ℝ) (A : F) : ℝ := w A / ∑ B, w B

omit [Fintype X] [DecidableEq X] in
theorem law_normalized {w : F → ℝ} (hw : ValidWeight F w) : ∑ A, law w A = 1 := by
  simp only [law, ← Finset.sum_div, div_self hw.total_pos.ne']

omit [Fintype X] in
theorem law_bit (w : F → ℝ) (x : X) :
    (∑ A, law w A * bit x A) = weightedFreq w x := by
  unfold weightedFreq
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro A _
  by_cases h : x ∈ A.val <;> simp [law, bit, h]

/-- The conclusions of the simultaneous approximation theorem for one specified
positive superlevel of the normalized product weight. -/
structure LayerApprox {e : Bool} (F : Finset (Finset X)) (w : F → ℝ)
    (k : ℕ) (t : ℝ) (q : X → ℝ) : Prop where
  positive : 0 < t
  attained : ∃ a : Fin k → F, productMass (law w) a = t
  upper : ∀ a b : Fin k → F, a ∈ upperLevel (productMass (law w)) t →
    (∀ i, (a i).val ⊆ (b i).val) → b ∈ upperLevel (productMass (law w)) t
  symmetric : ∀ (σ : Equiv.Perm (Fin k)) (a : Fin k → F),
    a ∘ σ ∈ upperLevel (productMass (law w)) t ↔ a ∈ upperLevel (productMass (law w)) t
  admissible : Admissible e (encodedLayer (law w) k t)
  carrier : ground (encodedLayer (law w) k t) = Finset.univ ×ˢ ground F
  top_mem : Finset.univ ×ˢ ground F ∈ encodedLayer (law w) k t
  copy_freq : ∀ i x, freq (encodedLayer (law w) k t) (i, x) = q x
  error_le : (∑ x ∈ ground F, (q x - weightedFreq w x)^2) ≤
    (∑ x ∈ ground F, weightedFreq w x * (1 - weightedFreq w x)) / k
  variance_le : (∑ x ∈ ground F, weightedFreq w x * (1 - weightedFreq w x)) / k ≤
    (ground F).card / (4 * (k : ℝ))

/-- Theorem 1. One symmetric upper level approximates every point at once,
with the sum of the Bernoulli variances as the numerator of the error bound. -/
theorem single_layer {e : Bool} (hF : Admissible e F) (w : F → ℝ)
    (hw : ValidWeight F w) {k : ℕ} (hk : 0 < k) :
    ∃ t q, LayerApprox (e := e) F w k t q := by
  classical
  let P := law w
  let p := weightedFreq w
  let D (x : X) (a : Fin k → F) := (∑ i, (bit x (a i) - p x)) / k
  let V := (∑ x ∈ ground F, p x * (1 - p x)) / k
  let g (a : Fin k → F) := ∑ x ∈ ground F, D x a ^ 2
  have hn : ∑ A, P A = 1 := law_normalized hw
  have hnon (A : F) : 0 ≤ P A := div_nonneg (hw.nonneg _) hw.total_pos.le
  have hm (x : X) : (∑ a : Fin k → F, productMass P a * D x a ^ 2) =
      p x * (1 - p x) / k := by
    have hbit (A : F) : bit x A ^ 2 = bit x A := by
      by_cases h : x ∈ A.val <;> simp [bit, h]
    obtain ⟨hzero, hvar⟩ := indicator_moments P (bit x) hn hbit (p x) (law_bit w x)
    exact (centered_mean_square P _ hn hzero hk).trans (congrArg (· / (k : ℝ)) hvar)
  have hg : (∑ a : Fin k → F, productMass P a * g a) = V := by
    simp only [g, Finset.mul_sum]
    rw [Finset.sum_comm]
    simp only [hm, V, Finset.sum_div]
  obtain ⟨t, ht, hatt, hL, hscore⟩ := exists_good_level (productMass P (k := k)) g
    (fun a => Finset.prod_nonneg (fun i _ => hnon (a i))) (product_normalized P hn k) V hg.le
  let L := upperLevel (productMass P (k := k)) t
  let i₀ : Fin k := ⟨0, hk⟩
  let q (x : X) := (∑ a ∈ L, bit x (a i₀)) / L.card
  have hcard : (0 : ℝ) < L.card := by exact_mod_cast Finset.card_pos.mpr hL
  have hcopy (i : Fin k) (x : X) : (∑ a ∈ L, bit x (a i)) = L.card * q x := by
    rw [copy_sum_eq P (bit x) t i i₀]
    dsimp [q]
    field_simp
    rfl
  have hmean (x : X) : (∑ a ∈ L, D x a) = L.card * (q x - p x) := by
    simp only [D, ← Finset.sum_div]
    rw [Finset.sum_comm]
    simp only [Finset.sum_sub_distrib, hcopy, Finset.sum_const, nsmul_eq_mul,
      Finset.card_univ, Fintype.card_fin]
    field_simp
  have hjensen : L.card * (∑ x ∈ ground F, (q x - p x)^2) ≤
      ∑ a ∈ L, g a := by
    rw [Finset.mul_sum]
    unfold g
    rw [Finset.sum_comm (s := L)]
    exact Finset.sum_le_sum fun x _ => square_mean_le _ _ (hmean x)
  have hmono (A B : F) (h : A.val ⊆ B.val) : P A ≤ P B :=
    div_le_div_of_nonneg_right (hw.mono A B h) hw.total_pos.le
  obtain ⟨hadm, hcarrier, htop⟩ := layer_geometry hF P hnon hmono hk t hL
  refine ⟨t, q, ht, hatt, fun _ _ => layer_upper P hnon hmono t,
    perm_mem_level P t, hadm, hcarrier, htop, ?_,
    (le_of_mul_le_mul_left (hjensen.trans hscore) hcard), ?_⟩
  · intro i x
    exact (freq_encoded P t i x).trans (congrArg (· / (L.card : ℝ)) (copy_sum_eq P (bit x) t i i₀))
  · have hp (x : X) : p x * (1 - p x) ≤ 1 / 4 := by nlinarith [sq_nonneg (p x - 1/2)]
    have hsum := Finset.sum_le_sum (s := ground F) (fun x _ => hp x)
    simp only [Finset.sum_const, nsmul_eq_mul] at hsum
    calc
      _ ≤ (((ground F).card : ℝ) * (1 / 4)) / k := div_le_div_of_nonneg_right hsum (by positivity)
      _ = _ := by ring

end FranklMon
