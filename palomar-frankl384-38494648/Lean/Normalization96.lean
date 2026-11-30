module

public import AffineTail

@[expose] public section

namespace Frankl.Reduction
open Finset Real GridRounding Frankl.Order History
noncomputable section
variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)}
namespace Scene
variable (D : Scene p A)
abbrev highMassValue := (D.H.card:ℝ)/96

private theorem width_rat : ∀ i : N,
    (Certificate.Data.pt i).upQ-(Certificate.Data.pt i).loQ ≤ (367/1000000:ℚ) := by decide +kernel
theorem nearSharp (Q : Law N) : Q.mean upper ≤ Q.mean lower+367/1000000 := by
  rw [← Q.mean_const (367/1000000),← Law.mean_add]
  apply Q.mean_mono; intro i
  have h := (Rat.cast_le (K:=ℝ)).mpr (width_rat i)
  change (↑(Certificate.Data.pt i).upQ:ℝ) ≤ ↑(Certificate.Data.pt i).loQ+_
  push_cast at h; linarith only [h]

theorem nodeL_floor (b : Stage) : (hmin b-367/1000000)*D.classMass b ≤ D.nodeL b := by
  rw [classMass,← Mass.const]
  apply D.stage_mono
  intro P i _ lo _
  have h := (nodes_bounds p A P i).2.trans (nearSharp _)
  change hmin b-367/1000000 ≤ (nodes p A P i).mean lower
  linarith only [h,lo]

theorem norm_floor :
    (96*(379633/1000000))*D.highMassValue+(89633/1000000)*D.M.length+D.lowE ≤ D.normalizer := by
  have h (b : Fin 96) : (379633/1000000)*D.highMassValue ≤ D.nodeL b.castSucc := by
    have u := D.nodeL_floor b.castSucc
    rw [D.high_mass] at u
    simpa only [hmin,Fin.val_castSucc,if_pos b.isLt,show (38/100-367/1000000:ℝ)=379633/1000000 by norm_num] using u
  have high := Finset.sum_le_sum (s:=univ) (fun b _ => h b)
  simp only [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul,Nat.cast_ofNat] at high
  have mid := D.nodeL_floor 96
  rw [D.mid_mass] at mid
  change (9/100-367/1000000)*(D.M.length:ℝ) ≤ _ at mid
  unfold normalizer
  rw [Fin.sum_univ_castSucc]
  change _ ≤ (∑ b : Fin 96, D.nodeL b.castSucc)+D.nodeL 96+D.lowE
  linarith only [high,mid]

theorem norm_positive (src : Source p A) : 0<D.normalizer := by
  by_contra! hn
  have low := D.lowE_nonneg
  have floor := D.norm_floor
  unfold highMassValue at floor
  have zH : (D.H.card:ℝ)=0 := by
    linarith only [hn,low,floor,Nat.cast_nonneg (α:=ℝ) D.H.card,Nat.cast_nonneg (α:=ℝ) D.M.length]
  have zM : (D.M.length:ℝ)=0 := by
    linarith only [hn,low,floor,zH,Nat.cast_nonneg (α:=ℝ) D.M.length]
  have endp : finish D.H D.M=∅ := by
    have eh := Finset.card_eq_zero.mp (show D.H.card=0 by exact_mod_cast zH)
    have em := List.length_eq_zero_iff.mp (show D.M.length=0 by exact_mod_cast zM)
    rw [eh,em,finish_nil]
  have h := walk_input p A D.L (finish D.H D.M) (reads_true D.low)
  change (state p A _).entropy=(state p A _).entropy+D.lowE at h
  rw [D.cover,src.uniformH,endp,initial_entropy,zero_add] at h
  linarith only [hn,floor,zH,zM,h,src.logpos]

theorem tail_nonneg (j : ℕ) (b : Fin 96) : 0 ≤ D.tailStage j b :=
  (highMass D.H).positive (fun h => Law.mean_nonneg _ (fun _ => bestTail_nonneg _))

theorem tail_cap (j : ℕ) (b : Fin 96) : D.tailStage j b ≤ D.highMassValue := by
  rw [show D.highMassValue=(highMass D.H).size from (high_size _).symm]
  unfold tailStage Mass.size
  apply (highMass D.H).mono
  intro h
  apply le_trans _ ((state p A (D.boundary j h)).mean_const 1).le
  exact Law.mean_mono _ fun _ => (bestTail_cap _).trans (log_two_small.trans (by norm_num))
end Scene
end
end Frankl.Reduction
#print axioms Frankl.Reduction.Scene.norm_positive
