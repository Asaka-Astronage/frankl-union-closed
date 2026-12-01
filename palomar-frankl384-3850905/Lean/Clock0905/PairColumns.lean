module

public import Clock0905.TailData.LocalEntropy

@[expose] public section

namespace Clock0905Private.PairColumns
end Clock0905Private.PairColumns
open Clock0905Private.PairColumns

namespace Frankl.Clock0905
open Finset History Frankl.Order Real Data
noncomputable section
variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)

def stageValue (b : Fin 123) (f : Finset (Coords n) → Coords n → ℝ) : ℝ := Fin.lastCases
  (cost f G.high G.middle)
  (fun s => overRanks G.high (fun i θ τ => rankStat G.high i θ τ s (fun P => f P i))/122) b

def hmin (b : Fin 123) : ℝ := Fin.lastCases (9/100) (fun _ => 38/100) b
def hmax (b : Fin 123) : ℝ := Fin.lastCases (38/100) (fun _ => 693148/10^6) b

theorem stage_compare (b : Fin 123) {f g : Finset (Coords n) → Coords n → ℝ}
    (test : ∀ T i, hmin b ≤ suffixInput F T i → suffixInput F T i ≤ hmax b → f T i ≤ g T i) :
    stageValue F G b f ≤ stageValue F G b g := by
  induction b using Fin.lastCases with
  | last =>
    simp only [stageValue,Fin.lastCases_last]
    apply cost_mono; apply reads_mono G.midPath
    intro T i _ _ _ hw; exact test T i hw.1.le hw.2
  | cast b =>
    simp only [stageValue,Fin.lastCases_castSucc]
    apply div_le_div_of_nonneg_right _ (by norm_num)
    apply sum_le_sum; intro i hi
    apply Law.mean_mono; intro θ; apply Law.mean_mono; intro τ
    apply rank_mono; intro r _
    apply test
    · simp only [hmin,Fin.lastCases_castSucc]
      exact (G.highBound i hi (readPast G.high i θ τ b r) (filter_subset ..) (by simp [readPast])).le
    · simp only [hmax,Fin.lastCases_castSucc]
      let T := readPast G.high i θ τ b r
      have h : suffixInput F T i ≤ log 2 := by
        apply le_trans _ ((state (FamilyLaw.p F) (FamilyLaw.member F) T).mean_const (log 2)).le
        exact (state (FamilyLaw.p F) (FamilyLaw.member F) T).mean_mono (fun v => binEntropy_le_log_two (p:=rate (FamilyLaw.p F) (FamilyLaw.member F) T i v))
      have cert : (Grid.hBounds (1/2)).2 ≤ 693148/10^6 := by decide +kernel
      have up := (Grid.hBounds_sound (q:=1/2) (by norm_num) (by norm_num)).2.trans ((Rat.cast_le (K:=ℝ)).mpr cert)
      push_cast at up
      rw [one_div,binEntropy_two_inv] at up
      exact h.trans up

theorem stage_zero (b : Fin 123) : stageValue F G b (fun _ _ => 0) = 0 := by
  induction b using Fin.lastCases with
  | last =>
    simp only [stageValue,Fin.lastCases_last]
    have z (T : Finset (Coords n)) (xs : List (Coords n)) : cost (fun _ _ => 0) T xs = 0 := by
      induction xs generalizing T <;> simp_all [cost]
    exact z .. 
  | cast b => simp [stageValue,overRanks,rankStat,rank_constant]

abbrev currentLaw (P : Finset (Coords n)) (i : Coords n) := readLaw (FamilyLaw.p F) (FamilyLaw.member F) P i

theorem current_mean (P : Finset (Coords n)) (i : Coords n) :
    (currentLaw F P i).mean gridX = (FamilyLaw.p F).mean (Law.indicator ∘ bit (FamilyLaw.member F) i) := by
  simp only [currentLaw,readLaw,Law.mix_mean,readCoin,roundLaw_unbiased,FamilyLaw.stage_mean]

def localForm (b : Fin 123) (t : Fin 4) (v : Fin 233) : ℝ :=
  match t.val with
  | 0 => 1229819/2000000 - gridX v
  | 1 => gridX v-1
  | 2 => hmin b-((hi0905 v:ℝ)+(localError v:ℝ))
  | _ => (lower0905 v:ℝ)-hmax b

def pairValue (b : Fin 123) (f : Fin 233 → Fin 233 → ℝ) := stageValue F G b fun T i => (currentLaw F T i).iid f
def symmetric (f : Fin 233 → Fin 233 → ℝ) (i j : Fin 233) := (f i j+f j i)/2

theorem iid_symmetric (Q : Law (Fin 233)) (f : Fin 233 → Fin 233 → ℝ) : Q.iid (symmetric f)=Q.iid f := by
  have e : symmetric f = fun i j => (1/2)*(f i j+f j i) := by funext i j; unfold symmetric; ring
  rw [← Q.product_mean,← Q.product_mean,e,Coupling.mean_smul,Coupling.mean_add,Coupling.mean_swap]; ring

theorem local_rows (failure : ∀ i, ¬Frequent (770181/2000000) F i)
    (b : Fin 123) (t : Fin 4) (charges : Fin 233 → ℝ) (pos : ∀ j, 0 ≤ charges j) :
    pairValue F G b (symmetric (fun v w => charges v * localForm b t w)) ≤ 0 := by
  unfold pairValue
  simp only [iid_symmetric,Law.iid_mul]
  rw [← stage_zero F G b]
  apply stage_compare
  intro T i lin hin
  apply mul_nonpos_of_nonneg_of_nonpos ((currentLaw F T i).mean_nonneg pos)
  have h := read_bounds lower0905 localError lowerOK debitOK (FamilyLaw.p F) (FamilyLaw.member F) T i
  fin_cases t
  · change (currentLaw F T i).mean (fun v => 1229819/2000000-gridX v) ≤ 0
    rw [Law.mean_sub,Law.mean_const,current_mean]
    exact sub_nonpos.mpr (absent_of_failure F i (failure i))
  · change (currentLaw F T i).mean (fun v => gridX v-1) ≤ 0
    rw [Law.mean_sub,Law.mean_const]
    exact sub_nonpos.mpr (((currentLaw F T i).mean_mono (fun v => (grid_range v).2)).trans_eq (Law.mean_const ..))
  · change (currentLaw F T i).mean (fun v => hmin b-((hi0905 v:ℝ)+(localError v:ℝ))) ≤ 0
    rw [Law.mean_sub,Law.mean_const]; exact sub_nonpos.mpr (lin.trans h.2)
  · change (currentLaw F T i).mean (fun v => (lower0905 v:ℝ)-hmax b) ≤ 0
    rw [Law.mean_sub,Law.mean_const]; exact sub_nonpos.mpr (h.1.trans hin)

theorem square_rows (b : Fin 123) (f : Fin 233 → ℝ) :
    0 ≤ pairValue F G b (fun v w => f v*f w) := by
  unfold pairValue; simp only [Law.iid_mul]; rw [← stage_zero F G b]
  apply stage_compare; intro T i _ _; exact mul_self_nonneg _

theorem _root_.Clock0905Private.PairColumns.stable (b : Fin 122) (v : Coords n → ℝ) :
    stageValue F G b.castSucc (fun _ i => v i) = (∑ i ∈ G.high, v i)/122 := by
  simp [stageValue,overRanks,rankStat,rank_constant]

theorem same_rows (b c : Fin 122) (φ : ℝ → ℝ) :
    stageValue F G b.castSucc (fun P i => φ ((currentLaw F P i).mean gridX)) =
      stageValue F G c.castSucc (fun P i => φ ((currentLaw F P i).mean gridX)) := by
  simp only [current_mean,stable]

theorem same2_rows (b c : Fin 122) :
    pairValue F G b.castSucc (fun v w => gridX v*gridX w) = pairValue F G c.castSucc (fun v w => gridX v*gridX w) := by
  simpa only [pairValue,Law.iid_mul] using same_rows F G b c (fun z => z*z)

end
end Frankl.Clock0905
