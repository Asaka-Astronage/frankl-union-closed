module

public import Scene

@[expose] public section

namespace Frankl.Reduction
open Finset Real GridRounding Frankl.Order History
noncomputable section
variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)}

theorem log_two_small : log 2 ≤ (693148/10^6:ℝ) := by
  have h := (Grid.hBounds_sound (q:=1/2) (by norm_num) (by norm_num)).2
  have cert : (Grid.hBounds (1/2)).2 ≤ 693148/10^6 := by decide +kernel
  have u := h.trans ((Rat.cast_le (K:=ℝ)).mpr cert)
  norm_num only [Rat.cast_div,Rat.cast_one,Rat.cast_ofNat,one_div,binEntropy_two_inv] at u
  rw [one_div,binEntropy_two_inv] at u
  linarith only [u]

namespace Scene
variable (D : Scene p A)
def hmin (b : Stage) : ℝ := if b.val<96 then 38/100 else 9/100
def hmax (b : Stage) : ℝ := if b.val<96 then 693148/10^6 else 38/100

theorem stage_mono (b : Stage) {f g : Coord (Fin n) → ℝ}
    (test : ∀ P i, i∉P → hmin b ≤ input p A P i → input p A P i ≤ hmax b → f (P,i)≤g (P,i)) :
    D.stages b f ≤ D.stages b g := by
  by_cases hb : b.val<96
  · let t : Fin 96 := ⟨b,hb⟩
    have eq : b=t.castSucc := Fin.ext rfl
    rw [eq,D.high_stage]
    change overHigh D.H _ ≤ overHigh D.H _
    apply overHigh_mono; intro i hi θ
    let u := place i t θ
    apply test
    · exact before_fresh D.H u i 
    · simpa only [hmin,dif_pos hb,if_pos hb] using
        (D.high i hi (before D.H u i) (before_inside ..) (before_fresh D.H u i)).le
    · exact (input_le_log_two p A _ i).trans (by simpa only [hmax,if_pos hb] using log_two_small)
  · have eq : b=96 := Fin.ext (by omega)
    subst b; rw [D.mid_stage]
    apply visits_mono; apply reads_mono D.middle
    intro P i _ _ fresh e
    exact test _ _ fresh e.1.le e.2

theorem low_mono {f g : Coord (Fin n) → ℝ}
    (test : ∀ P i, i∉P → input p A P i ≤ 9/100 → f (P,i)≤g (P,i)) : D.lows f ≤ D.lows g := by
  apply visits_mono; apply reads_mono D.low
  intro P i _ _ fresh e
  exact test _ _ fresh e

theorem lowE_nonneg : 0≤D.lowE := D.lows.positive fun c => input_nonneg p A c.1 c.2
theorem lowU_nonneg : 0≤D.lowU := D.lows.positive (fun c => Law.mean_nonneg _ (fun a => Law.mean_nonneg _
  (fun b => binEntropy_nonneg (mul_nonneg (rate_bounds p A c.1 c.2 a).1 (rate_bounds p A c.1 c.2 b).1)
    ((mul_le_of_le_one_left (rate_bounds p A c.1 c.2 b).1 (rate_bounds p A c.1 c.2 a).2).trans
      (rate_bounds p A c.1 c.2 b).2))))
theorem lowV_nonneg : 0≤D.lowV := D.lows.positive fun _ => le_max_left .. 
theorem lowU_cap : D.lowU ≤ 2*D.lowE := by
  rw [lowE,← Mass.scale]
  exact D.lows.mono (fun c => independent_cap p A c.1 c.2)
theorem lowV_cap : D.lowV ≤ 2*D.lowE := by
  rw [lowE,← Mass.scale]
  exact D.low_mono (fun P i _ e => low_cap p A P i (D.coord_mean (P,i)) e)

theorem gain_nonneg (b : Stage) : 0≤D.gain b := (D.stages b).positive fun c => bestFinite_nonneg _
theorem gain_cap (b : Stage) : D.gain b ≤ D.classMass b :=
  (D.stages b).mono (fun _ => (bestFinite_cap _).trans (log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2) |>.trans (by norm_num)))


end Scene
end
end Frankl.Reduction
