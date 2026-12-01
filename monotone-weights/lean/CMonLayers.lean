import Mathlib

open scoped BigOperators
namespace FranklMon

/-- The positive increments between consecutive attained levels telescope. -/
private theorem level_increments (s : Finset ℝ) (hs : ∀ t ∈ s, 0 < t) :
    ∃ d : ℝ → ℝ, (∀ t ∈ s, 0 < d t) ∧
      ∀ r ∈ insert 0 s, (∑ t ∈ s, if t ≤ r then d t else 0) = r := by
  classical
  induction s using Finset.induction_on_max with
  | empty => exact ⟨fun _ => 0, by simp, by simp⟩
  | insert a s hlt ih =>
    have ha : a ∉ s := fun h => (lt_irrefl a) (hlt a h)
    have ha0 := hs a (Finset.mem_insert_self ..)
    obtain ⟨d, hd, hsum⟩ := ih (fun t ht => hs t (Finset.mem_insert_of_mem ht))
    let m := (insert 0 s).max' (Finset.insert_nonempty ..)
    have hm : m ∈ insert 0 s := Finset.max'_mem ..
    have hma : m < a := (Finset.mem_insert.mp hm).elim (fun h => h ▸ ha0) (hlt m)
    have htotal : ∑ t ∈ s, d t = m := by
      convert hsum m hm using 1
      apply Finset.sum_congr rfl
      intro t ht
      exact (ite_eq_left (Finset.le_max' _ t (Finset.mem_insert_of_mem ht))).symm
    let D (t : ℝ) := if t = a then a - m else d t
    have old (t : ℝ) (ht : t ∈ s) : D t = d t := ite_eq_right (hlt t ht).ne
    refine ⟨D, ?_, ?_⟩
    · intro t ht
      rcases Finset.mem_insert.mp ht with rfl | ht
      · simpa [D] using sub_pos.mpr hma
      · rw [old t ht]
        exact hd t ht
    · intro r hr
      rw [Finset.sum_insert ha]
      by_cases hr' : r = a
      · subst r
        have h : (∑ t ∈ s, if t ≤ a then D t else 0) = m := by
          calc
            _ = ∑ t ∈ s, d t := Finset.sum_congr rfl fun t ht => by
              rw [ite_eq_left (hlt t ht).le, old t ht]
            _ = m := htotal
        simp [D, h]
      · have hrmem : r ∈ insert 0 s := by
          simpa [Finset.mem_insert, hr'] using hr
        have hra : r < a :=
          (Finset.le_max' _ r hrmem).trans_lt hma
        rw [ite_eq_right (not_le.mpr hra), zero_add]
        apply Eq.trans _ (hsum r hrmem)
        exact Finset.sum_congr rfl fun t ht => by rw [old t ht]

variable {T : Type*} [Fintype T]

noncomputable def upperLevel (z : T → ℝ) (t : ℝ) : Finset T :=
  Finset.univ.filter fun a => t ≤ z a

@[simp] theorem mem_upperLevel (z : T → ℝ) (t : ℝ) (a : T) :
    a ∈ upperLevel z t ↔ t ≤ z a := by simp [upperLevel]

/-- For every test function, the product law (or any finite law) is the
sum of the unnormalized uniform layer measures times their level increments. -/
theorem layer_decomposition (z : T → ℝ) (hz : ∀ a, 0 ≤ z a) :
    ∃ (s : Finset ℝ) (d : ℝ → ℝ),
      (∀ t ∈ s, 0 < t ∧ 0 < d t ∧ (∃ a, z a = t) ∧ (upperLevel z t).Nonempty) ∧
      ∀ g : T → ℝ, (∑ a, z a * g a) = ∑ t ∈ s, d t * ∑ a ∈ upperLevel z t, g a := by
  classical
  let s := (Finset.univ.image z).filter (0 < ·)
  have hs (t : ℝ) (ht : t ∈ s) := (Finset.mem_filter.mp ht).2
  obtain ⟨d, hd, hsum⟩ := level_increments s hs
  refine ⟨s, d, ?_, ?_⟩
  · intro t ht
    obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp (Finset.mem_filter.mp ht).1
    exact ⟨hs _ ht, hd _ ht, ⟨a, rfl⟩, a, (mem_upperLevel ..).mpr le_rfl⟩
  · intro g
    have hzmem (a : T) : z a ∈ insert 0 s := by
      rcases (hz a).eq_or_lt with ha | ha
      · simp [← ha]
      · exact Finset.mem_insert_of_mem (Finset.mem_filter.mpr
          ⟨Finset.mem_image_of_mem _ (Finset.mem_univ a), ha⟩)
    calc
      _ = ∑ a, ∑ t ∈ s, (if t ≤ z a then d t else 0) * g a :=
        Finset.sum_congr rfl fun a _ => by rw [← Finset.sum_mul, hsum _ (hzmem a)]
      _ = _ := by
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro t _
        simp [upperLevel, Finset.sum_filter, Finset.mul_sum, ite_mul, mul_ite]

/-- For a probability distribution, the layer coefficients are positive and
sum to one, and each mixture component is uniform on its level. -/
theorem uniform_layer_mixture (z : T → ℝ) (hz : ∀ a, 0 ≤ z a) (hn : ∑ a, z a = 1) :
    ∃ (s : Finset ℝ) (mass : ℝ → ℝ),
      (∀ t ∈ s, 0 < t ∧ (∃ a, z a = t) ∧ (upperLevel z t).Nonempty ∧ 0 < mass t) ∧
      (∑ t ∈ s, mass t) = 1 ∧
      ∀ g : T → ℝ, (∑ a, z a * g a) =
        ∑ t ∈ s, mass t * ((∑ a ∈ upperLevel z t, g a) / (upperLevel z t).card) := by
  obtain ⟨s, d, hs, hsum⟩ := layer_decomposition z hz
  have hcard (t : ℝ) (ht : t ∈ s) : (0 : ℝ) < (upperLevel z t).card := by
    exact_mod_cast Finset.card_pos.mpr (hs t ht).2.2.2
  refine ⟨s, fun t => d t * (upperLevel z t).card, ?_, ?_, ?_⟩
  · intro t ht
    obtain ⟨ht₀, hd, ha, hne⟩ := hs t ht
    exact ⟨ht₀, ha, hne, mul_pos hd (hcard t ht)⟩
  · simpa [hn] using (hsum (fun _ => 1)).symm
  · intro g
    rw [hsum]
    apply Finset.sum_congr rfl
    intro t ht
    field_simp [(hcard t ht).ne']

/-- Select one attained positive level with mean score at most the
product-law mean. Centering the score avoids dividing the layer weights. -/
theorem exists_good_level (z g : T → ℝ) (hz : ∀ a, 0 ≤ z a)
    (hn : ∑ a, z a = 1) (b : ℝ) (hb : (∑ a, z a * g a) ≤ b) :
    ∃ t : ℝ, 0 < t ∧ (∃ a, z a = t) ∧ (upperLevel z t).Nonempty ∧
      (∑ a ∈ upperLevel z t, g a) ≤ (upperLevel z t).card * b := by
  classical
  obtain ⟨s, d, hs, hsum⟩ := layer_decomposition z hz
  have hne : s.Nonempty := by
    by_contra! he
    have h := hsum (fun _ => 1)
    simp [he, hn] at h
  have hcenter := hsum (fun a => g a - b)
  simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hn, one_mul,
    Finset.sum_const, nsmul_eq_mul] at hcenter
  by_contra! hbad
  have hh := Finset.sum_pos (s := s) (fun t ht => mul_pos (hs t ht).2.1
    (sub_pos.mpr (hbad t (hs t ht).1 (hs t ht).2.2.1 (hs t ht).2.2.2))) hne
  simp only [mul_sub, Finset.sum_sub_distrib] at hh
  linarith

omit [Fintype T] in
/-- Nonnegativity of within-layer variance, written without denominators. -/
theorem square_mean_le {L : Finset T} (f : T → ℝ) (m : ℝ)
    (hm : (∑ a ∈ L, f a) = L.card * m) :
    L.card * m ^ 2 ≤ ∑ a ∈ L, (f a) ^ 2 := by
  have h := Finset.sum_nonneg (s := L) (fun a _ => sq_nonneg (f a - m))
  have term (a : T) : (f a - m)^2 = (f a)^2 - (f a)*(2*m) + m^2 := by ring
  simp_rw [term] at h
  rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul, hm] at h
  simp only [Finset.sum_const, nsmul_eq_mul] at h
  nlinarith

end FranklMon
