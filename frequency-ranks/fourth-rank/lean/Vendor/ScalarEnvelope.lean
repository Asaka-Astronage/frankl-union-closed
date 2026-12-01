import LogBounds

namespace Frankl.Scalar
open Real

abbrev scale : ℕ := 2^80
def point (q : ℚ) := LogBounds.entropy scale 26 q.num.natAbs q.den
def realVal (m : ℕ) : ℚ := m / (scale : ℚ)

theorem point_spec {q : ℚ} (hq : 0 ≤ q) (h1 : q ≤ 1) :
    ((realVal (point q).1 : ℚ) : ℝ) ≤ binEntropy q ∧
    binEntropy q ≤ ((realVal (point q).2 : ℚ) : ℝ) := by
  have hn := Int.natAbs_of_nonneg (Rat.num_nonneg.mpr hq)
  have idq : ((q.num.natAbs : ℕ) : ℚ) / q.den = q := by
    conv_rhs => rw [← Rat.num_div_den q]
    conv_rhs => rw [← hn, Int.cast_natCast]
  have hd : (0:ℚ) < q.den := Nat.cast_pos.mpr q.den_pos
  have hnd : q.num.natAbs ≤ q.den := by
    have := (div_le_iff₀ hd).mp (idq.trans_le h1)
    rw [one_mul] at this
    exact Nat.cast_le.mp this
  have h := LogBounds.entropy_spec scale 26 q.num.natAbs q.den q.den_pos hnd
  have idr : (q.num.natAbs : ℝ) / q.den = (q:ℝ) := by
    simpa only [Rat.cast_div, Rat.cast_natCast] using congrArg (fun t : ℚ => (t:ℝ)) idq
  rw [idr] at h
  unfold realVal point
  simp only [Rat.cast_div, Rat.cast_natCast]
  constructor
  · apply (div_le_iff₀ (by norm_num [scale] : (0:ℝ)<(scale:ℝ))).2
    simpa only [mul_comm] using h.1
  · apply (le_div_iff₀ (by norm_num [scale] : (0:ℝ)<(scale:ℝ))).2
    simpa only [mul_comm] using h.2

/-- A natural pair encloses entropy in units 2⁻⁸⁰. The maximum at 1/2 is
included only if the interval straddles that point. -/
def envelope (l r : ℚ) : ℕ × ℕ :=
  let a := point l
  let b := point r
  if r ≤ 1/2 then (a.1, b.2)
  else if 1/2 ≤ l then (b.1, a.2)
  else (min a.1 b.1, (point (1/2)).2)

theorem envelope_spec {l r : ℚ} {x : ℝ} (hl : 0 ≤ l) (hr : r ≤ 1)
    (hx : (l:ℝ) ≤ x) (hy : x ≤ (r:ℝ)) :
    ((realVal (envelope l r).1 : ℚ) : ℝ) ≤ binEntropy x ∧
    binEntropy x ≤ ((realVal (envelope l r).2 : ℚ) : ℝ) := by
  have hlr : l ≤ r := by exact_mod_cast hx.trans hy
  have l0 : (0:ℝ) ≤ l := by exact_mod_cast hl
  have r1 : (r:ℝ) ≤ 1 := by exact_mod_cast hr
  have l1 := hx.trans (hy.trans r1)
  have r0 := l0.trans (hx.trans hy)
  obtain ⟨al,au⟩ := point_spec hl (hlr.trans hr)
  obtain ⟨bl,bu⟩ := point_spec (hl.trans hlr) hr
  have increasing := binEntropy_strictMonoOn.monotoneOn
  have decreasing := binEntropy_strictAntiOn.antitoneOn
  have halfcast : ((1/2 : ℚ) : ℝ) = (2:ℝ)⁻¹ := by norm_num
  unfold envelope
  dsimp only
  split_ifs with right left
  · have rt : (r:ℝ) ≤ 2⁻¹ := by simpa only [halfcast] using (Rat.cast_le (K:=ℝ)).mpr right
    exact ⟨al.trans (increasing ⟨l0, hx.trans (hy.trans rt)⟩ ⟨l0.trans hx, hy.trans rt⟩ hx),
      (increasing ⟨l0.trans hx, hy.trans rt⟩ ⟨r0,rt⟩ hy).trans bu⟩
  · have lt' : (2:ℝ)⁻¹ ≤ l := by simpa only [halfcast] using (Rat.cast_le (K:=ℝ)).mpr left
    exact ⟨bl.trans (decreasing ⟨lt'.trans hx, hy.trans r1⟩ ⟨(lt'.trans hx).trans hy,r1⟩ hy),
      (decreasing ⟨lt', l1⟩ ⟨lt'.trans hx, hy.trans r1⟩ hx).trans au⟩
  · have half := (point_spec (q:=1/2) (by norm_num) (by norm_num)).2
    rw [halfcast, binEntropy_two_inv] at half
    refine ⟨?_, binEntropy_le_log_two.trans half⟩
    by_cases h : x ≤ 2⁻¹
    · apply le_trans _ (al.trans (increasing ⟨l0,hx.trans h⟩ ⟨l0.trans hx,h⟩ hx))
      unfold realVal
      gcongr
      exact min_le_left .. 
    · have xh : (2:ℝ)⁻¹ ≤ x := le_of_not_ge h
      apply le_trans _ (bl.trans (decreasing ⟨xh,hy.trans r1⟩ ⟨xh.trans hy,r1⟩ hy))
      unfold realVal
      gcongr
      exact min_le_right ..

end Frankl.Scalar
