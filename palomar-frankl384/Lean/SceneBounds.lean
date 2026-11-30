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
def hmin (b : Stage) : ℝ := if b.val<3 then 38/100 else 9/100
def hmax (b : Stage) : ℝ := if b.val<3 then 693148/10^6 else 38/100

theorem stage_mono (b : Stage) {f g : Coord (Fin n) → ℝ}
    (test : ∀ P i, i∉P → hmin b ≤ input p A P i → input p A P i ≤ hmax b → f (P,i)≤g (P,i)) :
    D.stages b f ≤ D.stages b g := by
  by_cases hb : b.val<3
  · let t : Fin 3 := ⟨b,hb⟩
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
  · have eq : b=3 := Fin.ext (by omega)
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

theorem reward_nonneg (s : Later) (k : Bin) : 0≤D.reward s k :=
  (highMass D.H).positive (fun h => (D.labelsAt s h).mean_nonneg (fun a => by split <;> simp [bestTail_nonneg]))

theorem reward_sum (s : Later) :
    ∑ k, D.reward s k=highMass D.H (fun h => (D.labelsAt s h).mean (fun key => bestTail (D.fiberAt s h key))) := by
  unfold reward; rw [← Mass.sum]; simp only [← Law.mean_sum]
  simp

theorem reward_cap (s : Later) : ∑ k, D.reward s k ≤ (D.H.card:ℝ)/3 := by
  rw [D.reward_sum,← high_size]
  apply Mass.mono; intro h
  apply le_trans _ (le_of_eq ((D.labelsAt s h).mean_const 1))
  exact Law.mean_mono _ fun _ => (bestTail_cap _).trans (log_two_small.trans (by norm_num))

theorem raw_nonneg (v : Certificate.Var) : 0≤D.raw v := by
  cases v with
  | w b i j => exact Mass.atom_nonneg .. 
  | gamma s k i => exact Mass.atom_nonneg ..
  | reward s k => exact D.reward_nonneg _ _
  | g b => exact D.gain_nonneg _
  | low k => fin_cases k <;> first | exact D.lowE_nonneg | exact D.lowU_nonneg | exact D.lowV_nonneg

theorem L_high (b : Fin 3) : (D.H.card:ℝ)/3*(1/3) ≤ D.nodeL b.castSucc := by
  rw [← D.high_mass b,mul_comm, classMass,← Mass.const]
  apply D.stage_mono
  intro P i _ lo _
  have h := (nodes_bounds p A P i).2.trans (nodes_near p A P i)
  have minimum : (38/100:ℝ)≤ input p A P i := by simpa [hmin,b.isLt] using lo
  change 1/3 ≤ (nodes p A P i).mean lower
  linarith only [h,minimum]

theorem L_mid : (D.M.length:ℝ)/12 ≤ D.nodeL 3 := by
  rw [← D.mid_mass,div_eq_inv_mul,classMass,← Mass.const]
  apply D.stage_mono
  intro P i _ lo _
  have h := (nodes_bounds p A P i).2.trans (nodes_near p A P i)
  change (9/100:ℝ) ≤ input p A P i at lo
  change _ ≤ (nodes p A P i).mean lower
  linarith only [h,lo]

theorem mass_floor : (D.H.card:ℝ)/3+(D.M.length:ℝ)/12+D.lowE ≤ D.normalizer := by
  rw [normalizer,Fin.sum_univ_four]
  have h0 := D.L_high 0
  have h1 := D.L_high 1
  have h2 := D.L_high 2
  change _ ≤ D.nodeL 0 at h0; change _ ≤ D.nodeL 1 at h1; change _ ≤ D.nodeL 2 at h2
  linarith only [h0,h1,h2,D.L_mid]

theorem norm_positive (src : Source p A) : 0<D.normalizer := by
  by_contra! hn
  have low := D.lowE_nonneg
  have floor := D.mass_floor
  have zH : (D.H.card:ℝ)=0 := by linarith only [hn,low,floor,Nat.cast_nonneg (α:=ℝ) D.H.card,Nat.cast_nonneg (α:=ℝ) D.M.length]
  have zM : (D.M.length:ℝ)=0 := by linarith only [hn,low,floor,zH,Nat.cast_nonneg (α:=ℝ) D.M.length]
  have endp : finish D.H D.M=∅ := by
    have eh := Finset.card_eq_zero.mp (show D.H.card=0 by exact_mod_cast zH)
    have em := List.length_eq_zero_iff.mp (show D.M.length=0 by exact_mod_cast zM)
    rw [eh,em,finish_nil]
  have h := walk_input p A D.L (finish D.H D.M) (reads_true D.low)
  change (state p A _).entropy=(state p A _).entropy+D.lowE at h
  rw [D.cover,src.uniformH,endp,initial_entropy,zero_add] at h
  linarith only [hn,floor,zH,zM,h,src.logpos]

theorem total_cap : ∑ v,D.raw v ≤ 24*D.normalizer := by
  rw [Certificate.sum_cases]
  have w (b : Stage) : ∑ i, ∑ j, D.raw (.w b i j)=D.classMass b := by
    rw [← D.W_size,← Mass.univ_atoms,Fintype.sum_prod_type]; rfl
  have g (s : Later) : ∑ k, ∑ i, D.raw (.gamma s k i)=(D.H.card:ℝ)/3 := by
    rw [← D.gamma_size s,← Mass.univ_atoms,Fintype.sum_prod_type]; rfl
  simp_rw [w,g]; simp only [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
  have rewards := sum_le_sum (s:=univ) fun s _ => D.reward_cap s
  have gains := sum_le_sum (s:=univ) fun b _ => D.gain_cap b
  change ∑ s, ∑ k, D.raw (.reward s k) ≤ _ at rewards
  change ∑ b, D.raw (.g b) ≤ _ at gains
  simp only [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul] at rewards
  have size : ∑ b,D.classMass b = 3*((D.H.card:ℝ)/3)+D.M.length := by
    rw [Fin.sum_univ_four,show D.classMass 0=_ from D.high_mass 0,
      show D.classMass 1=_ from D.high_mass 1,show D.classMass 2=_ from D.high_mass 2,D.mid_mass]; ring
  rw [size,Fin.sum_univ_three (f:=fun k => D.raw (.low k))]
  change _+ (D.lowE+D.lowU+D.lowV) ≤ _
  rw [size] at gains
  linarith only [rewards,gains,D.lowU_cap,D.lowV_cap,D.mass_floor,D.lowE_nonneg,Nat.cast_nonneg (α:=ℝ) D.H.card]

end Scene
end
end Frankl.Reduction
#print axioms Frankl.Reduction.Scene.total_cap
#print axioms Frankl.Reduction.Scene.norm_positive
