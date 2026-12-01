module

public import Mass
public import Clock0905.CurveBudget
public import Clock0905.ActualInside

@[expose] public section

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data
noncomputable section
set_option maxRecDepth 8000
set_option maxHeartbeats 1000000
variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)
abbrev Context (n : ℕ) := Finset (Coords n) × Coords n

def contexts (b : Fin 123) : Mass (Context n) where
  integrate :=
    { toFun := fun f => stageValue F G b (fun T i => f (T,i))
      map_add' := by
        intro f g; induction b using Fin.lastCases with
        | last => simp only [stageValue,Fin.lastCases_last,Pi.add_apply,cost_add]
        | cast b => simp only [stageValue,Fin.lastCases_castSucc,Pi.add_apply,overRanks,rankStat,rankMean,
            sum_add_distrib,add_div,Law.mean_add]
      map_smul' := by
        intro r f; induction b using Fin.lastCases with
        | last => simp only [stageValue,Fin.lastCases_last,Pi.smul_apply,smul_eq_mul,Frankl.Order.cost_scale,RingHom.id_apply]
        | cast b => simp only [stageValue,Fin.lastCases_castSucc,Pi.smul_apply,smul_eq_mul,overRanks,rankStat,
            rankMean,← mul_sum,mul_div_assoc,Law.mean_smul,RingHom.id_apply] }
  positive := by
    intro f pos
    change 0 ≤ stageValue F G b _
    rw [← stage_zero F G b]
    exact stage_compare F G b (fun T i _ _ => pos (T,i))

def nodal (b : Fin 123) : Mass (Fin 233) where
  integrate :=
    { toFun := fun f => contexts F G b (fun c => (currentLaw F c.1 c.2).mean f)
      map_add' := by intro f g; simp only [Pi.add_def,Law.mean_add,Mass.add]
      map_smul' := by intro r f; simp only [Pi.smul_def,smul_eq_mul,Law.mean_smul,Mass.scale,RingHom.id_apply] }
  positive := by
    intro f h; exact (contexts F G b).positive (f:=fun c => (currentLaw F c.1 c.2).mean f)
      (fun c => (currentLaw F c.1 c.2).mean_nonneg h)

def paired (b : Fin 123) : Mass (Fin 233 × Fin 233) where
  integrate :=
    { toFun := fun f => contexts F G b (fun c => (currentLaw F c.1 c.2).iid (fun i j => f (i,j)))
      map_add' := by intro f g; simp only [Pi.add_def,Law.iid,Law.mean_add,Mass.add]
      map_smul' := by intro r f; simp only [Pi.smul_def,smul_eq_mul,Law.iid,Law.mean_smul,Mass.scale,RingHom.id_apply] }
  positive := by
    intro f h; exact (contexts F G b).positive (f:=fun c => (currentLaw F c.1 c.2).iid (fun i j => f (i,j)))
      (fun c => (currentLaw F c.1 c.2).mean_nonneg (fun i => (currentLaw F c.1 c.2).mean_nonneg (fun j => h (i,j))))

theorem nodal_high (b : Fin 122) (D : Table0905) :
    nodal F G b.castSucc (fun v => (D v:ℝ)) = gridMarginal F G.high b D := by
  change stageValue F G b.castSucc _ = _
  simp only [stageValue,Fin.lastCases_castSucc,readLaw_nodePay,gridMarginal,currentLaw]

theorem nodal_middle (D : Table0905) :
    nodal F G (Fin.last 122) (fun v => (D v:ℝ)) = cost (fun P i => nodePay F P i D) G.high G.middle := by
  change stageValue F G (Fin.last 122) _ = _
  simp only [stageValue,Fin.lastCases_last,readLaw_nodePay,currentLaw]

theorem paired_nodal (b : Fin 123) (f : Fin 233 → ℝ) :
    paired F G b (fun p => (f p.1+f p.2)/2) = nodal F G b f := by
  change contexts F G b (fun c => (currentLaw F c.1 c.2).iid (symmetric (fun i _ => f i))) = _
  change contexts F G b _ = contexts F G b (fun c => (currentLaw F c.1 c.2).mean f)
  apply congrArg (fun g => contexts F G b g); funext c
  exact (iid_symmetric (currentLaw F c.1 c.2) (fun i _ => f i)).trans (by simp only [Law.iid,Law.mean_const])

theorem paired_size (b : Fin 123) : (paired F G b).size = (contexts F G b).size := by
  unfold Mass.size; change contexts F G b (fun c => (currentLaw F c.1 c.2).iid (fun _ _ => 1)) = _
  simp only [Law.iid,Law.mean_const]

theorem high_size (b : Fin 122) : (contexts F G b.castSucc).size = (G.high.card:ℝ)/122 := by
  change stageValue F G b.castSucc (fun _ _ => 1) = _
  simp [stageValue,overRanks,rankStat,rank_constant]

theorem middle_size : (contexts F G (Fin.last 122)).size = G.middle.length := by
  change cost (fun _ _ => (1:ℝ)) G.high G.middle = _
  have c (P : Finset (Coords n)) (xs : List (Coords n)) : cost (fun _ _ => (1:ℝ)) P xs = xs.length := by
    induction xs generalizing P with
    | nil => simp [cost]
    | cons i xs ih => simp [cost,ih,add_comm]
  exact c ..

def weight (b : Fin 123) : ℝ := Fin.lastCases 1 (columnWeight length0905 length0905_pos) b
theorem weight_ge (b : Fin 123) : 0 ≤ weight b := by
  induction b using Fin.lastCases with
  | last => change (0:ℝ) ≤ 1; norm_num
  | cast b => simp only [weight,Fin.lastCases_castSucc,weight0905]; positivity

theorem rawTotal_stage (f : StagePay n) (low) :
    rawTotal F G f low = (∑ b, weight b * contexts F G b (fun c => f b c.1 c.2)) +
      cost low (finish G.high G.middle) G.low := by
  unfold rawTotal
  rw [Fin.sum_univ_castSucc (fun b : Fin 123 => weight b * contexts F G b (fun c => f b c.1 c.2))]
  apply congrArg (fun x => x + cost low (finish G.high G.middle) G.low)
  apply congrArg₂ (·+·)
  · apply sum_congr rfl; intro b _
    change clockLaw.mass b * _ = weight b.castSucc * stageValue F G b.castSucc _
    simp only [stageValue,Fin.lastCases_castSucc,weight,columnWeight]
    change clockLaw.mass b * _ = (122*clockLaw.mass b)*(_/122)
    ring
  · change _ = weight (Fin.last 122) * stageValue F G (Fin.last 122) _
    simp only [weight,Fin.lastCases_last,one_mul,stageValue]

theorem local_near : ∀ i, hi0905 i + localError i - lower0905 i ≤ 1/1000 := by
  set_option maxRecDepth 10000 in decide +kernel

theorem input_near (T : Finset (Coords n)) (i : Coords n) :
    suffixInput F T i ≤ (currentLaw F T i).mean Curve.lower + 1/1000 := by
  have h := (read_bounds lower0905 localError lowerOK debitOK (FamilyLaw.p F) (FamilyLaw.member F) T i).2
  have e := (currentLaw F T i).mean_mono (fun k => (Rat.cast_le (K:=ℝ)).mpr (local_near k))
  push_cast at e; simp only [Law.mean_const,Law.mean_sub] at e
  change (currentLaw F T i).mean _ - (currentLaw F T i).mean Curve.lower ≤ _ at e
  linarith only [h,e]

end
end Frankl.Clock0905
