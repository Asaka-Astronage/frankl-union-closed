module

public import Clock0905.CurveCell
public import Clock0905.PairColumns
public import Clock0905.SpectralColumns
public import Independent

@[expose] public section

namespace Clock0905Private.CurveBudget
end Clock0905Private.CurveBudget
open Clock0905Private.CurveBudget

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Curve
noncomputable section

theorem curve_local {Ω α : Type*} [Fintype Ω] [Fintype α] [DecidableEq α] (p : Law Ω) (A : Ω → Finset α)
    (T : Finset α) (i : α) (k : Fin 12) (b : Fin 123) :
    (readLaw p A T i).iid (Curve.curve k b) - (readLaw p A T i).mean Curve.lower ≤
      independentGain p A T i - input p A T i := by
  let Q := state p A T
  let q := rate p A T i
  let N := readLaw p A T i
  have e : (fun n m => ((Curve.lower n+Curve.lower m)/2)) = symmetric (fun n _ => Curve.lower n) := rfl
  have d : N.iid (fun n m => Curve.curve k b n m-(Curve.lower n+Curve.lower m)/2) =
      N.iid (Curve.curve k b) - N.mean Curve.lower := by
    rw [show (fun n m => Curve.curve k b n m-(Curve.lower n+Curve.lower m)/2) =
          (fun n m => Curve.curve k b n m-symmetric (fun v _ => Curve.lower v) n m) from rfl]
    simp only [Law.iid,Law.mean_sub]
    rw [← show N.iid (symmetric (fun v _ => Curve.lower v)) =
        N.mean (fun a => N.mean (symmetric (fun v _ => Curve.lower v) a)) from rfl,iid_symmetric]
    simp [Law.iid]
  rw [← d]
  change (Q.mix (readCoin p A T i)).iid _ ≤ _
  rw [Law.iid_mix]
  simp only [readCoin,Curve.Cell.chosen]
  have h := Q.mean_mono (fun a => Q.mean_mono (fun c =>
    (Curve.cell (q a) (rate_bounds p A T i a)).curve_bound (Curve.cell (q c) (rate_bounds p A T i c)) k b))
  change _ ≤ Q.iid (fun a c => Mesh.surplus (q a) (q c)) at h
  apply h.trans
  change Q.iid _ ≤ Q.iid _ - Q.mean (fun h => binEntropy (q h))
  rw [← Q.product_mean,← Q.product_mean]
  have eq : (fun a c => Mesh.surplus (q a) (q c)) =
      fun a c => binEntropy (q a*q c) - (1/2)*(binEntropy (q a)+binEntropy (q c)) := by
    funext a c; unfold Mesh.surplus; ring
  rw [eq,Q.product.mean_sub,Q.product.mean_smul,Q.product.mean_add,Q.product.fst_mean,Q.product.snd_mean]; linarith

variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)

def rawTotal (f : StagePay n) (low : Finset (Coords n) → Coords n → ℝ) :=
  (∑ b : Fin 122, highColumn G.high b (f b.castSucc)) + cost (f (Fin.last 122)) G.high G.middle +
    cost low (finish G.high G.middle) G.low

theorem _root_.Clock0905Private.CurveBudget.path_total (v : Finset (Coords n) → Coords n → ℝ) (θ : Coords n → Fin 122) (σ : Ranks n) :
    ∃ xs : List (Coords n), finish ∅ xs = univ ∧ Reads (fun _ _ => True) ∅ xs ∧
      cost v ∅ xs = (∑ i∈G.high, v (earlier G.high (priorityKey θ σ) i) i) +
          cost v G.high G.middle + cost v (finish G.high G.middle) G.low := by
  obtain ⟨ys,endp,path⟩ := sorted_reads G.high (priorityKey θ σ)
    (fun _ _ he => σ.injective (congrArg (fun z => (ofLex z).2) he))
  have eq : ys.toFinset=G.high := by simpa [finish] using endp
  refine ⟨(ys++G.middle)++G.low,by simpa only [finish_append,endp] using G.cover,?_,?_⟩
  · simp only [reads_append,finish_append,endp]
    exact ⟨⟨reads_true path,reads_true G.midPath⟩,reads_true G.lowPath⟩
  · simp only [cost_append,finish_append,endp,add_left_inj]
    conv_rhs => lhs; rw [← eq]
    apply cost_sum
    exact reads_mono path (fun _ _ _ _ _ h => h ▸ rfl)

theorem total_input_eq : rawTotal F G (fun _ => suffixInput F) (suffixInput F) = Real.log F.card := by
  let v := suffixInput F
  let a := cost v G.high G.middle + cost v (finish G.high G.middle) G.low
  have fixed (θ : Coords n → Fin 122) (σ : Ranks n) : (∑ i∈G.high, v (earlier G.high (priorityKey θ σ) i) i) = Real.log F.card - a := by
    obtain ⟨xs,cover,path,c⟩ := path_total F G v θ σ
    have inp := walk_input (FamilyLaw.p F) (FamilyLaw.member F) xs ∅ path
    rw [cover,FamilyLaw.full_entropy,initial_entropy,zero_add] at inp
    dsimp only [a,v] at c ⊢; linarith only [inp,c]
  unfold rawTotal; rw [high_disintegrate]
  change (labelLaw (Coords n) clockLaw).mean (fun θ => (Law.uniform (Ranks n)).mean (fun σ =>
    ∑ i∈G.high, v (earlier G.high (priorityKey θ σ) i) i)) + _ + _ = _
  simp only [fixed,Law.mean_const]; dsimp only [a,v]; ring

def normalizer := rawTotal F G (fun _ T i => (currentLaw F T i).mean Curve.lower) (suffixInput F)

theorem _root_.Clock0905Private.CurveBudget.curve_fixed (closed : Closed F) (θ : Coords n → Fin 122) (σ : Ranks n) :
    (∑ i∈G.high, (let T := earlier G.high (priorityKey θ σ) i
      (currentLaw F T i).iid (Curve.curve 7 (θ i).castSucc) - (currentLaw F T i).mean Curve.lower)) +
      cost (fun T i => (currentLaw F T i).iid (Curve.curve 7 (Fin.last 122)) - (currentLaw F T i).mean Curve.lower)
        G.high G.middle + lowU F G ≤ cost (suffixInput F) (finish G.high G.middle) G.low := by
  let p := FamilyLaw.p F
  let A := FamilyLaw.member F
  let v := independentGain p A
  let h := suffixInput F
  let e := earlier G.high (priorityKey θ σ)
  let g := fun (b : Fin 123) T i => (currentLaw F T i).iid (Curve.curve 7 b)-(currentLaw F T i).mean Curve.lower
  obtain ⟨xs,cover,path,c⟩ := path_total F G (fun T i => v T i-h T i) θ σ
  have cd (T : Finset (Coords n)) (ys : List (Coords n)) :
      cost (fun T i => v T i-h T i) T ys=cost v T ys-cost h T ys := by
    induction ys generalizing T with
    | nil => simp [cost]
    | cons i ys ih => simp only [cost,ih]; ring
  simp only [cd] at c
  obtain ⟨w⟩ := (inferInstance : Nonempty ↥F)
  have physical := independent_budget p A F ⟨w.val,w.property⟩ closed (fun w => w.property) (FamilyLaw.full_entropy F) xs cover path
  have high : (∑ i∈G.high, g (θ i).castSucc (e i) i) ≤ ∑ i∈G.high, (v (e i) i-h (e i) i) :=
    sum_le_sum fun i _ => curve_local p A _ _ _ _
  have mid : cost (g (Fin.last 122)) G.high G.middle ≤ cost v G.high G.middle-cost h G.high G.middle := by
    rw [← cd]; exact cost_mono (reads_mono G.midPath (fun _ _ _ _ _ _ => curve_local p A _ _ _ _))
  change (∑ i∈G.high, g (θ i).castSucc (e i) i) + cost (g (Fin.last 122)) G.high G.middle + cost v _ _ ≤ _
  linarith only [physical,c,high,mid]

theorem certificate_meshUcurve (closed : Closed F) :
    (90002082342:ℝ)*(rawTotal F G (fun b T i => (currentLaw F T i).iid (Curve.curve 7 b))
      (independentGain (FamilyLaw.p F) (FamilyLaw.member F)) - normalizer F G) ≤ 0 := by
  let f := fun (b : Fin 123) T i => (currentLaw F T i).iid (Curve.curve 7 b)
  let l := fun T i => (currentLaw F T i).mean Curve.lower
  let d := fun b T i => f b T i - l T i
  let M := Fin.last 122
  let cap := cost (suffixInput F) (finish G.high G.middle) G.low - lowU F G - cost (d M) G.high G.middle
  have fixed (θ σ) : (∑ i∈G.high, d (θ i).castSucc (earlier G.high (priorityKey θ σ) i) i) ≤ cap := by
    have h := curve_fixed F G closed θ σ
    dsimp only [cap,d,f,l,M]; linarith only [h]
  have hz := (labelLaw (Coords n) clockLaw).mean_mono fun θ => (Law.uniform (Ranks n)).mean_mono (fixed θ)
  simp only [Law.mean_const] at hz
  rw [← high_disintegrate G.high (fun b => d b.castSucc)] at hz
  have hd (b : Fin 122) : highColumn G.high b (d b.castSucc) = highColumn G.high b (f b.castSucc)-highColumn G.high b l := by
    simp only [d,highColumn,overRanks,rankStat,rankMean,sum_sub_distrib,sub_div,Law.mean_sub,mul_sub]
  have cd (T : Finset (Coords n)) (ys : List (Coords n)) :
      cost (d M) T ys = cost (f M) T ys-cost l T ys := by
    induction ys generalizing T with
    | nil => simp [cost]
    | cons i ys ih => simp only [cost,ih,d]; ring
  simp only [hd,sum_sub_distrib] at hz
  dsimp only [cap] at hz; rw [cd] at hz
  apply mul_nonpos_of_nonneg_of_nonpos (by norm_num)
  apply sub_nonpos.mpr
  change (∑ b : Fin 122, highColumn G.high b (f b.castSucc)) + cost (f M) _ _ + lowU F G ≤
    (∑ b : Fin 122, highColumn G.high b l) + cost l _ _ + _
  linarith only [hz]

end
end Frankl.Clock0905
