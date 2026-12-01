import FranklCMon

open scoped BigOperators
namespace FranklMon

variable {X : Type*} [Fintype X] [DecidableEq X] {F : Finset (Finset X)}

omit [Fintype X] in
private theorem ground_erase_empty (F : Finset (Finset X)) : ground (F.erase ∅) = ground F := by
  ext x
  simp only [mem_ground, Finset.mem_erase]
  exact ⟨fun ⟨A, h, hx⟩ => ⟨A, h.2, hx⟩, fun ⟨A, h, hx⟩ =>
    ⟨A, ⟨Finset.ne_empty_iff_nonempty.mpr ⟨x, hx⟩, h⟩, hx⟩⟩

omit [Fintype X] in
private theorem admissible_erase (h : Admissible true F) : Admissible false (F.erase ∅) := by
  refine ⟨?_, ground_erase_empty F ▸ h.active, by simp⟩
  intro A hA B hB
  obtain ⟨ha, hA⟩ := Finset.mem_erase.mp hA
  exact Finset.mem_erase.mpr ⟨fun hu => ha (Finset.union_eq_empty.mp hu).1,
    h.closed _ hA _ (Finset.mem_erase.mp hB).2⟩

/-- All tagged tuples, before deleting the empty member. -/
def fullPower (F : Finset (Finset X)) (m : ℕ) : Finset (Finset (Fin m × X)) :=
  Finset.univ.map (encode F m)

private theorem full_eq_level (F : Finset (Finset X)) (m : ℕ) :
    fullPower F m = encodedLayer (fun _ : F => 1) m 1 := by
  simp [fullPower, encodedLayer, upperLevel, productMass]

private theorem full_count (F : Finset (Finset X)) (k : ℕ) (i : Fin (k+1)) (x : X) :
    (((fullPower F (k+1)).filter ((i,x) ∈ ·)).card : ℝ) =
      ((F.filter (x ∈ ·)).card : ℝ) * (F.card : ℝ)^k := by
  classical
  let e := Fin.consEquiv (n := k) (fun _ => ↥F)
  calc
    _ = ∑ a : Fin (k+1) → F, bit x (a i) := by
      rw [fullPower, Finset.filter_map, Finset.card_map]
      simp [bit, ← Finset.sum_boole]
    _ = ∑ a : Fin (k+1) → F, bit x (a 0) := by
      simpa [upperLevel, productMass] using copy_sum_eq (fun _ : F => 1) (bit x) 1 i 0
    _ = ∑ v : F × (Fin k → F), bit x (e v 0) := (e.sum_comp _).symm
    _ = _ := by
      rw [Fintype.sum_prod_type]
      simp only [e, Fin.consEquiv, Equiv.coe_fn_mk, Fin.cons_zero, Finset.sum_const,
        Finset.card_univ, nsmul_eq_mul, Fintype.card_fun, Fintype.card_fin, Fintype.card_coe,
        Nat.cast_pow, ← Finset.mul_sum]
      rw [mul_comm]
      congr 1
      unfold bit
      rw [Finset.sum_coe_sort F (fun A => if x ∈ A then (1 : ℝ) else 0)]
      simp

/-- Deleting the empty row in a full product preserves the point counts and
reduces the denominator by exactly one. -/
theorem freq_erase_power (h₀ : ∅ ∈ F) (k : ℕ) (i : Fin (k+1)) (x : X) :
    freq ((fullPower F (k+1)).erase ∅) (i,x) =
      ((F.filter (x ∈ ·)).card : ℝ) * (F.card : ℝ)^k / ((F.card : ℝ)^(k+1) - 1) := by
  classical
  let a : Fin (k+1) → F := fun _ => ⟨∅, h₀⟩
  have hmem : ∅ ∈ fullPower F (k+1) := by
    refine Finset.mem_map.mpr ⟨a, Finset.mem_univ _, ?_⟩
    ext ⟨j,y⟩
    simp [a]
  have hc : 1 ≤ (fullPower F (k+1)).card := Finset.card_pos.mpr ⟨_, hmem⟩
  unfold freq
  rw [Finset.filter_erase, Finset.erase_eq_of_notMem (by simp), full_count,
    Finset.card_erase_of_mem hmem, Nat.cast_sub hc]
  simp [fullPower]

/-- The universal threshold is also independent of which empty-member
convention is used. No infimum is assumed to be attained. -/
theorem unweighted_conventions (c : ℝ) : Unweighted false c ↔ Unweighted true c := by
  classical
  constructor
  swap
  · exact fun h X _ _ F hF => h X F ⟨hF.closed, hF.active, by simp⟩
  intro h X _ _ F hF
  by_cases h₀ : ∅ ∈ F
  swap
  · exact h X F ⟨hF.closed, hF.active, fun _ => h₀⟩
  by_contra! hbad
  obtain ⟨x₀, hx₀, hmax⟩ := (ground F).exists_max_image (freq F) hF.active
  let Δ := c - freq F x₀
  have hΔ : 0 < Δ := sub_pos.mpr (hbad _ hx₀)
  obtain ⟨k, hk⟩ := exists_nat_gt (c / Δ)
  have hb : 2 ≤ F.card := Finset.one_lt_card.mpr
    ⟨_, ground_mem hF, ∅, h₀, hF.active.ne_empty⟩
  have hsize : k+1 < F.card ^ (k+1) :=
    Nat.lt_two_pow_self.trans_le (Nat.pow_le_pow_left hb _)
  have hposN : 1 < F.card ^ (k+1) := by omega
  have hden : (0 : ℝ) < (F.card : ℝ)^(k+1) - 1 := by
    apply sub_pos.mpr
    exact_mod_cast hposN
  have hlarge : c < (F.card : ℝ)^(k+1) * Δ := (div_lt_iff₀ hΔ).mp
    (hk.trans (by exact_mod_cast (show k < F.card^(k+1) by omega)))
  let H := fullPower F (k+1)
  have hlevel : (upperLevel (productMass (fun _ : F => 1) (k := k+1)) 1).Nonempty := by
    exact ⟨fun _ => ⟨∅, h₀⟩, by simp [productMass]⟩
  obtain ⟨hH, hg, _⟩ := layer_geometry hF (fun _ => 1) (fun _ => zero_le_one)
    (fun _ _ _ => le_rfl) (Nat.succ_pos k) 1 hlevel
  rw [← full_eq_level] at hH hg
  obtain ⟨⟨i,x⟩, hx, hfreq⟩ := h _ (H.erase ∅) (admissible_erase hH)
  rw [ground_erase_empty] at hx
  change (i,x) ∈ ground (fullPower F (k+1)) at hx
  rw [hg] at hx
  have hm := hmax x (Finset.mem_product.mp hx).2
  change c ≤ freq ((fullPower F (k+1)).erase ∅) (i,x) at hfreq
  rw [freq_erase_power h₀] at hfreq
  have h₁ := (le_div_iff₀ hden).mp hfreq
  have hcard : (0 : ℝ) < F.card := by exact_mod_cast (show 0 < F.card by omega)
  have h₂ := mul_le_mul_of_nonneg_right ((div_le_iff₀ hcard).mp hm)
    (pow_nonneg hcard.le k)
  dsimp [Δ] at hlarge
  rw [pow_succ] at h₁ hlarge
  linarith only [hlarge, h₁, h₂]

theorem weighted_conventions (c : ℝ) : Weighted false c ↔ Weighted true c := by
  rw [← unweighted_iff_weighted, ← unweighted_iff_weighted, unweighted_conventions]

theorem c_UC_conventions : c_UC false = c_UC true :=
  congrArg sSup (Set.ext fun c => unweighted_conventions c)

theorem c_mon_conventions : c_mon false = c_mon true :=
  congrArg sSup (Set.ext fun c => weighted_conventions c)

end FranklMon
