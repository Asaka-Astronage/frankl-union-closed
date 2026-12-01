import CMonApprox

open scoped BigOperators
namespace FranklMon

/-- Transfer a strict weighted violation to an actual ordinary family
on a finite tagged product of the original ground type. -/
theorem strict_transfer {X : Type*} [Fintype X] [DecidableEq X]
    {F : Finset (Finset X)} {e : Bool} (hF : Admissible e F)
    (w : F → ℝ) (hw : ValidWeight F w) (c : ℝ)
    (hbad : ∀ x ∈ ground F, weightedFreq w x < c) :
    ∃ (k : ℕ) (H : Finset (Finset (Fin k × X))), 0 < k ∧ Admissible e H ∧
      ∀ y ∈ ground H, freq H y < c := by
  classical
  obtain ⟨x₀, hx₀, hmax⟩ := (ground F).exists_max_image (weightedFreq w) hF.active
  let Δ := c - weightedFreq w x₀
  have hΔ : 0 < Δ := sub_pos.mpr (hbad _ hx₀)
  obtain ⟨k, hk₀⟩ := exists_nat_gt (max ((ground F).card / (4 * Δ^2) : ℝ) 0)
  have hkR : (0 : ℝ) < k := (le_max_right _ _).trans_lt hk₀
  have hk : 0 < k := by exact_mod_cast hkR
  have hnum := (div_lt_iff₀ (show 0 < 4 * Δ^2 by positivity)).mp
    ((le_max_left _ _).trans_lt hk₀)
  have herr : ((ground F).card : ℝ) / (4 * k) < Δ^2 := by
    apply (div_lt_iff₀ (by positivity)).mpr
    linarith only [hnum]
  obtain ⟨t, q, h⟩ := single_layer hF w hw hk
  refine ⟨k, _, hk, h.admissible, ?_⟩
  intro ⟨i, x⟩ hx
  rw [h.carrier] at hx
  have hxF := (Finset.mem_product.mp hx).2
  rw [h.copy_freq]
  have hterm := Finset.single_le_sum
    (f := fun x => (q x - weightedFreq w x)^2) (fun _ _ => sq_nonneg _) hxF
  have hs := (hterm.trans (h.error_le.trans h.variance_le)).trans_lt herr
  by_contra! hc
  have hd : Δ ≤ q x - weightedFreq w x := sub_le_sub hc (hmax x hxF)
  exact (not_le.mpr hs) (sq_le_sq' (by linarith) hd)

theorem freq_one {X : Type*} [DecidableEq X] (F : Finset (Finset X)) (x : X) :
    weightedFreq (F := F) (fun _ => 1) x = freq F x := by
  unfold weightedFreq freq
  rw [Finset.sum_coe_sort F (fun A => if x ∈ A then (1 : ℝ) else 0)]
  simp

theorem valid_one {X : Type*} [DecidableEq X] {F : Finset (Finset X)}
    {e : Bool} (hF : Admissible e F) : ValidWeight F (fun _ => 1) := by
  refine ⟨fun _ => zero_le_one, fun _ _ _ => le_rfl, ?_⟩
  have hn : F.Nonempty := ⟨_, ground_mem hF⟩
  simpa using (show (0 : ℝ) < F.card by exact_mod_cast Finset.card_pos.mpr hn)

/-- Theorem 2, for every real threshold and both empty-member conventions. -/
theorem unweighted_iff_weighted (allowEmpty : Bool) (c : ℝ) :
    Unweighted allowEmpty c ↔ Weighted allowEmpty c := by
  classical
  constructor
  · intro hU X _ _ F hF w hw
    by_contra! hbad
    obtain ⟨k, H, _, hH, hlt⟩ := strict_transfer hF w hw c hbad
    obtain ⟨y, hy, hfreq⟩ := hU (Fin k × X) H hH
    exact (hlt y hy).not_ge hfreq
  · intro hW X _ _ F hF
    obtain ⟨x, hx, h⟩ := hW X F hF _ (valid_one hF)
    exact ⟨x, hx, (freq_one F x) ▸ h⟩

theorem c_mon_eq_c_UC (allowEmpty : Bool) : c_mon allowEmpty = c_UC allowEmpty := by
  unfold c_mon c_UC
  exact congrArg sSup (Set.ext fun c => (unweighted_iff_weighted allowEmpty c).symm)

/-- All values of the maximum point frequency of a single ordinary family. -/
def ordinaryMaxima (e : Bool) : Set ℝ :=
  {r | ∃ (X : Type) (_fin : Fintype X) (_dec : DecidableEq X)
         (F : Finset (Finset X)), Admissible e F ∧
         IsGreatest ((freq F) '' (ground F : Set X)) r}

/-- All values of the maximum point frequency of a single weighted family. -/
def weightedMaxima (e : Bool) : Set ℝ :=
  {r | ∃ (X : Type) (_fin : Fintype X) (_dec : DecidableEq X)
         (F : Finset (Finset X)), Admissible e F ∧ ∃ w : F → ℝ, ValidWeight F w ∧
         IsGreatest ((weightedFreq w) '' (ground F : Set X)) r}

private theorem exists_greatest {X : Type*} {s : Finset X} (hs : s.Nonempty) (f : X → ℝ) :
    ∃ r, IsGreatest (f '' (s : Set X)) r := by
  obtain ⟨x, hx, hmax⟩ := s.exists_max_image f hs
  exact ⟨f x, ⟨x, hx, rfl⟩, fun _ ⟨y, hy, he⟩ => he ▸ hmax y hy⟩

private theorem le_greatest_iff {X : Type*} {s : Finset X} {f : X → ℝ} {r c : ℝ}
    (h : IsGreatest (f '' (s : Set X)) r) : c ≤ r ↔ ∃ x ∈ s, c ≤ f x := by
  obtain ⟨x, hx, he⟩ := h.1
  exact ⟨fun hc => ⟨x, hx, he ▸ hc⟩, fun ⟨y, hy, hc⟩ => hc.trans (h.2 ⟨y, hy, rfl⟩)⟩

private theorem ordinary_bounds (e : Bool) :
    {c | Unweighted e c} = lowerBounds (ordinaryMaxima e) := by
  ext c
  constructor
  · intro h r ⟨X, _, _, F, hF, hr⟩
    exact (le_greatest_iff hr).mpr (h X F hF)
  · intro h X _ _ F hF
    obtain ⟨r, hr⟩ := exists_greatest hF.active (freq F)
    exact (le_greatest_iff hr).mp (h (show r ∈ ordinaryMaxima e from ⟨X, inferInstance, inferInstance, F, hF, hr⟩))

private theorem weighted_bounds (e : Bool) :
    {c | Weighted e c} = lowerBounds (weightedMaxima e) := by
  ext c
  constructor
  · intro h r ⟨X, _, _, F, hF, w, hw, hr⟩
    exact (le_greatest_iff hr).mpr (h X F hF w hw)
  · intro h X _ _ F hF w hw
    obtain ⟨r, hr⟩ := exists_greatest hF.active (weightedFreq w)
    exact (le_greatest_iff hr).mp
      (h (show r ∈ weightedMaxima e from ⟨X, inferInstance, inferInstance, F, hF, w, hw, hr⟩))

private theorem one_family (e : Bool) : Admissible e ({{()}} : Finset (Finset Unit)) := by
  constructor
  · simp [UnionClosed]
  · simp [ground]
  · simp

private theorem zero_unweighted (e : Bool) : Unweighted e 0 := by
  intro X _ _ F hF
  obtain ⟨x, hx⟩ := hF.active
  exact ⟨x, hx, by unfold freq; positivity⟩

theorem c_UC_eq_sInf (e : Bool) : c_UC e = sInf (ordinaryMaxima e) := by
  rw [c_UC, ordinary_bounds]
  apply csSup_lowerBounds_eq_csInf
  · refine ⟨0, ?_⟩
    rw [← ordinary_bounds]
    exact zero_unweighted e
  · obtain ⟨r, hr⟩ := exists_greatest (one_family e).active (freq _)
    exact ⟨r, Unit, inferInstance, inferInstance, _, one_family e, hr⟩

theorem c_mon_eq_sInf (e : Bool) : c_mon e = sInf (weightedMaxima e) := by
  rw [c_mon, weighted_bounds]
  apply csSup_lowerBounds_eq_csInf
  · refine ⟨0, ?_⟩
    rw [← weighted_bounds]
    exact (unweighted_iff_weighted e 0).mp (zero_unweighted e)
  · let w : ({{()}} : Finset (Finset Unit)) → ℝ := fun _ => 1
    obtain ⟨r, hr⟩ := exists_greatest (one_family e).active (weightedFreq w)
    exact ⟨r, Unit, inferInstance, inferInstance, _, one_family e, w, valid_one (one_family e), hr⟩

theorem infimum_eq (e : Bool) : sInf (weightedMaxima e) = sInf (ordinaryMaxima e) := by
  rw [← c_mon_eq_sInf, ← c_UC_eq_sInf, c_mon_eq_c_UC]

end FranklMon
