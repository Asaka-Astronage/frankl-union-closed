module

public import Clock0905.ActualSuffix
public import Clock0905.InsideColumns

@[expose] public section

namespace Frankl.Clock0905
open Finset History Frankl.Order Real
noncomputable section
variable {n : ℕ}
abbrev StagePay (n : ℕ) := Fin 123 → Finset (Coords n) → Coords n → ℝ

def highColumn (H : Finset (Coords n)) (b : Fin 122) (f : Finset (Coords n) → Coords n → ℝ) :=
  clockLaw.mass b * overRanks H (fun i θ τ => rankStat H i θ τ b (fun P => f P i))

theorem high_disintegrate (H : Finset (Coords n)) (f : Fin 122 → Finset (Coords n) → Coords n → ℝ) :
    (∑ b, highColumn H b (f b)) = (labelLaw (Coords n) clockLaw).mean fun θ =>
      (Law.uniform (Ranks n)).mean fun σ => ∑ i∈H, f (θ i) (earlier H (priorityKey θ σ) i) i := by
  let μ := labelLaw (Coords n) clockLaw
  let U := Law.uniform (Ranks n)
  let g := fun (θ : Coords n → Fin 122) (σ : Ranks n) i => f (θ i) (earlier H (priorityKey θ σ) i) i
  have dis (i : Coords n) : μ.mean (fun θ => U.mean (fun σ => g θ σ i)) =
      clockLaw.mean (fun b => (labelLaw {v : Coords n // v ≠ i} clockLaw).mean fun θ =>
        (Law.uniform (Equiv.Perm (Fin n))).mean fun τ => rankStat H i θ τ b (fun P => f b P i)) := by
    rw [split_labels clockLaw i]
    congr 1; funext b
    congr 1; funext θ
    rw [rank_disintegrate i]
    congr 1; funext τ
    change (Law.uniform (Coords n)).mean (fun r => f (labelsAt i b θ i) (earlier H (priorityKey (labelsAt i b θ) (insertRank i r τ)) i) i) = _
    have self : labelsAt i b θ i = b := by simp [labelsAt]
    simp only [self,earlier_inserted,rankStat,Law.uniform,Law.mean,← mul_sum,
      Fintype.card_fin,Nat.cast_add,Nat.cast_one,rankMean,div_eq_inv_mul,mul_one]
    congr 1; exact Fin.sum_univ_eq_sum_range (fun r => f b (readPast H i θ τ b r) i) (n+1)
  have move {Y : Type} [Fintype Y] (q : Law Y) (v : Coords n → Y → ℝ) :
      (∑ i∈H, q.mean (v i)) = q.mean (fun y => ∑ i∈H, v i y) := by
    unfold Law.mean; simp_rw [mul_sum]; exact sum_comm
  calc
    _ = ∑ i∈H, clockLaw.mean (fun b => (labelLaw {v : Coords n // v ≠ i} clockLaw).mean fun θ =>
            (Law.uniform (Equiv.Perm (Fin n))).mean fun τ => rankStat H i θ τ b (fun P => f b P i)) := by
          unfold highColumn overRanks Law.mean; simp_rw [mul_sum]; rw [sum_comm]
    _ = ∑ i∈H, μ.mean (fun θ => U.mean (fun σ => g θ σ i)) := sum_congr rfl fun i _ => (dis i).symm
    _ = _ := by
      rw [move μ (fun i θ => U.mean (fun σ => g θ σ i))]
      congr 1; funext θ; exact move U _

theorem high_mesh (F : Finset (Finset (Coords n))) [Nonempty ↥F] (H : Finset (Coords n))
    (b : Fin 122) (profile : Fin 12) :
    highColumn H b (suffixInput F) ≤ weightedCost F H b profile := by
  unfold highColumn weightedCost gridMarginal columnWeight
  change clockLaw.mass b*_ ≤ (122*clockLaw.mass b)*(_/122)
  rw [show ∀ a c : ℝ, (122*a)*(c/122)=a*c by intros; ring]
  apply mul_le_mul_of_nonneg_left _ (clockLaw.nonneg _)
  apply sum_le_sum; intro i _
  apply Law.mean_mono; intro θ
  apply Law.mean_mono; intro τ
  exact rank_mono fun r _ => nodePay_input F _ _ _ _

variable (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)
variable {rho : ℝ} (hn : 0 ≤ rho) (f : StagePay n) (low : Finset (Coords n) → Coords n → ℝ)
variable (step : ∀ b P i, i∉P → Advances (FamilyLaw.p F) (FamilyLaw.member F) rho P i (f b P i))
variable (late : Reads (fun P i => Advances (FamilyLaw.p F) (FamilyLaw.member F) rho P i (low P i)) (finish G.high G.middle) G.low)

include hn step late in
theorem fixed_full_budget (closed : Closed F) (θ : Coords n → Fin 122) (σ : Ranks n) :
    (∑ i∈G.high, (f (θ i).castSucc (earlier G.high (priorityKey θ σ) i) i - suffixInput F (earlier G.high (priorityKey θ σ) i) i)) +
      cost (f (Fin.last 122)) G.high G.middle + cost low (finish G.high G.middle) G.low ≤
      cost (suffixInput F) G.high G.middle + cost (suffixInput F) (finish G.high G.middle) G.low := by
  let p := FamilyLaw.p F
  let A := FamilyLaw.member F
  let q := state p A ∅
  let e := earlier G.high (priorityKey θ σ)
  let h := fun P i => f (θ i).castSucc P i
  let m := f (Fin.last 122)
  obtain ⟨xs,cover,path⟩ := sorted_reads G.high (priorityKey θ σ)
    (fun _ _ he => σ.injective (congrArg (fun z => (ofLex z).2) he))
  have walkH : ∃ K : Coupling (state p A G.high), K.Control rho ∧
      unionEntropy p A q.product + cost h ∅ xs ≤ unionEntropy p A K := by
    rw [← cover]
    exact walk p A h xs ∅ (reads_mono path (fun P i _ _ fresh _ => step _ P i fresh)) _ (q.product_control hn)
  obtain ⟨J,hJ,gH⟩ := walkH
  obtain ⟨K,hK,gM⟩ := walk p A m G.middle G.high (reads_mono G.midPath (fun P i _ _ fresh _ => step _ P i fresh)) J hJ
  obtain ⟨Z,_,gL⟩ := walk p A low G.low _ late K hK
  obtain ⟨w⟩ := (inferInstance : Nonempty ↥F)
  have top (z : Coupling (state p A (finish (finish G.high G.middle) G.low))) : unionEntropy p A z ≤ log F.card := by
    revert z; rw [G.cover]; exact terminal_bound p A ⟨w.val,w.property⟩ closed (fun a => a.property)
  have init := (q.product.law.map (fun s => s.1 ∪ s.2)).entropy_nonneg
  change 0 ≤ unionEntropy p A q.product at init
  have iH := walk_input p A xs ∅ (reads_true path)
  have iM := walk_input p A G.middle G.high (reads_true G.midPath)
  have iL := walk_input p A G.low _ (reads_true G.lowPath)
  rw [cover,initial_entropy,zero_add] at iH
  rw [G.cover,FamilyLaw.full_entropy] at iL
  have xsH : xs.toFinset=G.high := by simpa [finish] using cover
  have eq (v : Finset (Coords n) → Coords n → ℝ) : cost v ∅ xs = ∑ i∈G.high, v (e i) i := by
    rw [← xsH]; apply cost_sum; exact reads_mono path fun _ _ _ _ _ he => he ▸ rfl
  rw [eq] at gH iH
  rw [sum_sub_distrib]
  change (∑ i∈G.high, h (e i) i) - (∑ i∈G.high, input p A (e i) i) + cost m _ _ + _ ≤ cost (input p A) _ _ + cost (input p A) _ _
  linarith only [gH,gM,gL,init,top Z,iH,iM,iL]

include hn step late in
theorem full_columns (closed : Closed F) (profile : Fin 12) :
    (∑ b, (highColumn G.high b (f b.castSucc) - weightedCost F G.high b profile)) +
      cost (f (Fin.last 122)) G.high G.middle + cost low (finish G.high G.middle) G.low ≤
      cost (fun T i => nodePay F T i (costTable profile (Fin.last 122))) G.high G.middle +
        cost (suffixInput F) (finish G.high G.middle) G.low := by
  let cap := cost (suffixInput F) G.high G.middle + cost (suffixInput F) (finish G.high G.middle) G.low -
    cost (f (Fin.last 122)) G.high G.middle - cost low (finish G.high G.middle) G.low
  have fixed (θ : Coords n → Fin 122) (σ : Ranks n) : (∑ i∈G.high, (f (θ i).castSucc (earlier G.high (priorityKey θ σ) i) i -
      suffixInput F (earlier G.high (priorityKey θ σ) i) i)) ≤ cap := by
    dsimp only [cap]; linarith only [fixed_full_budget F G hn f low step late closed θ σ]
  have h := (labelLaw (Coords n) clockLaw).mean_mono fun θ => (Law.uniform (Ranks n)).mean_mono (fixed θ)
  simp only [Law.mean_const] at h
  rw [← high_disintegrate G.high (fun b T i => f b.castSucc T i - suffixInput F T i)] at h
  have per (b : Fin 122) : highColumn G.high b (f b.castSucc) - weightedCost F G.high b profile ≤
      highColumn G.high b (fun T i => f b.castSucc T i - suffixInput F T i) := by
    have eq : highColumn G.high b (fun T i => f b.castSucc T i - suffixInput F T i) =
        highColumn G.high b (f b.castSucc) - highColumn G.high b (suffixInput F) := by
      simp only [highColumn,overRanks,rankStat,rankMean,sum_sub_distrib,sub_div,Law.mean_sub,mul_sub]
    rw [eq]; exact sub_le_sub_left (high_mesh F G.high b profile) _
  have mid := cost_mono (reads_mono G.midPath (fun P i _ _ _ _ => nodePay_input F P i profile (Fin.last 122)))
  have bound := (sum_le_sum (fun b _ => per b)).trans h
  dsimp only [cap] at bound
  linarith only [bound,mid]

end
end Frankl.Clock0905
