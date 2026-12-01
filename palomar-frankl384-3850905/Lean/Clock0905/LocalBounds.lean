module

public import Clock0905.FullColumns

@[expose] public section

namespace Frankl.Clock0905
open Finset History Frankl.Order Real Mesh
noncomputable section
def lowerTest (i : Fin 233) (L : ℚ) : Bool :=
  decide (grid0905[i] ≤ 10^8 ∧
    L ≤ ((LogBounds.entropy precision 75 grid0905[i] (10^8)).1:ℚ)/precision)

theorem lower_sound (i : Fin 233) (L : ℚ) (ok : lowerTest i L) :
    (L:ℝ) ≤ binEntropy (gridX i) := by
  obtain ⟨hx,test⟩ := of_decide_eq_true ok
  have bound := (LogBounds.entropy_spec precision 75 grid0905[i] (10^8) (by decide) hx).1
  have h := (Rat.cast_le (K:=ℝ)).mpr test
  push_cast at h bound
  norm_num [precision,gridX] at h bound ⊢
  linarith only [h,bound]

def debitTest (i : Fin 232) (a b : ℚ) : Bool :=
  let l := gridQ i.castSucc
  let r := gridQ i.succ
  let m := min (l*(1-l)) (r*(1-r))
  let z := min a b
  decide (2*(r-l) ≤ z ∨ (0 < m ∧ (r-l)^2 ≤ 8*m*z))

theorem debit_sound (i : Fin 232) (a b : ℚ) (ok : debitTest i a b) {t : ℝ} (ht : t ∈ Set.Icc (0:ℝ) 1) :
    gap binEntropy t (gridX i.castSucc) (gridX i.succ) ≤ mix t (a:ℝ) (b:ℝ) := by
  let l := gridX i.castSucc
  let r := gridX i.succ
  let m := min (l*(1-l)) (r*(1-r))
  let z := min (a:ℝ) (b:ℝ)
  have endp : z ≤ mix t (a:ℝ) (b:ℝ) := by
    unfold mix; linarith only [mul_le_mul_of_nonneg_left (min_le_left (a:ℝ) b) (sub_nonneg.mpr ht.2),
      mul_le_mul_of_nonneg_left (min_le_right (a:ℝ) b) ht.1]
  apply le_trans _ endp
  rcases of_decide_eq_true ok with wide|⟨pos,quad⟩
  · apply (gap_width ht (grid_range _).1 (grid_range _).2 (grid_strict (Fin.castSucc_lt_succ (i:=i))).le).trans
    simpa only [Rat.cast_mul,Rat.cast_sub,Rat.cast_ofNat,Rat.cast_min,gridQ_cast,z] using (Rat.cast_le (K:=ℝ)).mpr wide
  · have mp : 0 < m := by simpa only [m,l,r,Rat.cast_min,Rat.cast_mul,Rat.cast_sub,Rat.cast_one,gridQ_cast,Rat.cast_zero] using (Rat.cast_lt (K:=ℝ)).mpr pos
    have q : (r-l)^2 ≤ 8*m*z := by
      simpa only [m,z,l,r,Rat.cast_min,Rat.cast_mul,Rat.cast_sub,Rat.cast_one,Rat.cast_ofNat,gridQ_cast,Rat.cast_pow] using (Rat.cast_le (K:=ℝ)).mpr quad
    apply (gap_curvature ht (grid_range _).1 (grid_range _).2 (grid_strict (Fin.castSucc_lt_succ (i:=i))).le
      mp (min_le_left ..) (min_le_right ..)).trans
    apply (div_le_iff₀ (by linarith only [mp] : (0:ℝ)<2*m)).mpr
    change (r-l)^2*t*(1-t) ≤ _
    nlinarith only [q,mul_nonneg (sq_nonneg (r-l)) (sq_nonneg (2*t-1))]

theorem read_bounds (L E : Table0905) (lo : ∀ i, lowerTest i (L i))
    (ok : ∀ i : Fin 232, debitTest i (E i.castSucc) (E i.succ))
    {Ω α : Type*} [Fintype Ω] [Fintype α] [DecidableEq α] (p : Law Ω) (A : Ω → Finset α) (T : Finset α) (i : α) :
    (readLaw p A T i).mean (fun j => (L j:ℝ)) ≤ input p A T i ∧
    input p A T i ≤ (readLaw p A T i).mean (fun j => ((hi0905 j:ℝ)+(E j:ℝ))) := by
  let q := rate p A T i
  have cell (h : Finset α) (f) : (readCoin p A T i h).mean f = roundEval (q h) (rate_bounds p A T i h) f := roundLaw_mean ..
  simp only [readLaw,Law.mix_mean,cell]
  constructor
  · apply Law.mean_mono; intro h
    obtain ⟨j,t,ht,eq,e⟩ := round_cell (q h) (rate_bounds p A T i h) (fun j => (L j:ℝ))
    change _ ≤ binEntropy (q h)
    rw [e,eq]; have g := gap_nonneg ht (grid_range j.castSucc) (grid_range j.succ)
    unfold gap mix at *
    linarith only [g,mul_le_mul_of_nonneg_left (lower_sound _ _ (lo j.castSucc)) (sub_nonneg.mpr ht.2),
      mul_le_mul_of_nonneg_left (lower_sound _ _ (lo j.succ)) ht.1]
  · apply Law.mean_mono; intro h
    obtain ⟨j,t,ht,eq,e⟩ := round_cell (q h) (rate_bounds p A T i h) (fun j => ((hi0905 j:ℝ)+(E j:ℝ)))
    change binEntropy (q h) ≤ _
    rw [e,eq]; have g := debit_sound j _ _ (ok j) ht
    unfold gap mix at *
    linarith only [g,mul_le_mul_of_nonneg_left (hi0905_sound j.castSucc) (sub_nonneg.mpr ht.2),
      mul_le_mul_of_nonneg_left (hi0905_sound j.succ) ht.1]

end
end Frankl.Clock0905
