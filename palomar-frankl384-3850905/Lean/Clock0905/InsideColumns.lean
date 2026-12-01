module

public import Clock0905.TailAverage

@[expose] public section

namespace Clock0905Private.InsideColumns
end Clock0905Private.InsideColumns
open Clock0905Private.InsideColumns

namespace Frankl.Clock0905
open Finset History Frankl.Order Real
set_option maxRecDepth 8000
noncomputable section
variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (H : Finset (Coords n))

def weightedCost (b : Fin 122) (profile : Fin 12) :=
  columnWeight length0905 length0905_pos b * gridMarginal F H b (costTable profile b.castSucc)

def currentColumn (j : Fin 121) (D C : Table0905) (profile : Fin 12) :=
  let μ := gridMarginal F H
  let b := j.castSucc
  columnWeight length0905 length0905_pos b * ((μ b D - μ b (costTable profile b.castSucc))/2 +
    previousStat (fun t => μ t C) b / 2 -
    (μ j.succ (compensator D)-previousStat (fun t => μ t (compensator D)) b)/8)

theorem _root_.Clock0905Private.InsideColumns.mean_div' {Y : Type*} [Fintype Y] (μ : Law Y) (f : Y → ℝ) (k : ℝ) :
    μ.mean (fun i => f i / k) = μ.mean f / k := by simp only [Law.mean,← mul_div_assoc,sum_div]

theorem _root_.Clock0905Private.InsideColumns.current_eq (j : Fin 121) (D C : Table0905) (profile : Fin 12) :
    currentColumn F H j D C profile =
    clockLaw.mass j.castSucc * overRanks H (fun i θ τ => insideTerm F H i θ τ j D C profile) := by
  unfold currentColumn insideTerm
  by_cases h : j.castSucc.val = 0 <;>
    simp only [previousStat,h,↓reduceDIte,gridMarginal,rankPay,columnWeight,overRanks,
      Law.mean_add,Law.mean_sub,mean_div',Law.mean_const,sum_add_distrib,sum_sub_distrib,← sum_div,sum_const_zero] <;>
    change 122*clockLaw.mass j.castSucc*_ = clockLaw.mass j.castSucc*_ <;> ring

theorem _root_.Clock0905Private.InsideColumns.over_le {f g : (i : Coords n) → OtherStages i 122 → Equiv.Perm (Fin n) → ℝ}
    (h : ∀ i∈H, ∀ θ τ, f i θ τ ≤ g i θ τ) : overRanks H f ≤ overRanks H g :=
  sum_le_sum fun i hi => Law.mean_mono _ fun θ => Law.mean_mono _ (h i hi θ)

theorem _root_.Clock0905Private.InsideColumns.earlier_zero (menu : List PaidTable) (j b : Fin 122) (lt : b < j) (inside : Bool) :
    overRanks H (stageNet F H menu inside j b) = 0 := by
  unfold overRanks
  apply sum_eq_zero; intro i hi
  have e : stageNet F H menu inside j b i = fun _ _ => 0 :=
    funext fun θ => funext fun τ => stage_before F H i θ τ hi menu j b lt inside
  simp only [e,Law.mean_const]

theorem _root_.Clock0905Private.InsideColumns.later_cost (profile : Fin 12) (b : Fin 122) :
    clockLaw.mass b * overRanks H (fun i θ τ => rankMean n (readInput F H i θ τ b)) ≤
      weightedCost F H b profile := by
  unfold weightedCost gridMarginal columnWeight
  change clockLaw.mass b*_ ≤ (122*clockLaw.mass b)*(_/122)
  rw [show ∀ a c : ℝ, (122*a)*(c/122)=a*c by intros; ring]
  apply mul_le_mul_of_nonneg_left _ (clockLaw.nonneg b)
  apply over_le; intro i _ θ τ
  exact rank_mono fun r _ => nodePay_input F _ _ _ _

theorem _root_.Clock0905Private.InsideColumns.later_eq (menu : List PaidTable) (j b : Fin 122) (inside : Bool)
    (ord : if inside then j < b else j ≤ b) :
    clockLaw.mass b * overRanks H (stageNet F H menu inside j b) =
      (if inside then interiorMass F H (menuValue menu) j b else boundaryMass F H (menuValue menu) j b) -
      clockLaw.mass b * overRanks H (fun i θ τ => rankMean n (readInput F H i θ τ b)) := by
  unfold overRanks
  rw [sum_congr rfl (fun i hi => congrArg (fun f => (labelLaw {v : Coords n // v ≠ i} clockLaw).mean
    (fun θ => (Law.uniform (Equiv.Perm (Fin n))).mean (f θ))) (funext fun θ => funext fun τ =>
      stage_later F H i θ τ hi menu j b inside ord))]
  cases inside <;> simp only [Bool.false_eq_true,ite_false,ite_true,Law.mean_sub,sum_sub_distrib,
    mul_sub,interiorMass,boundaryMass,overRanks]

theorem inside_budget (closed : Closed F) (menu : List PaidTable) (mid : GridValue)
    (hm : MiddleValue mid) (low : Finset (Coords n) → Coords n → ℝ) (M L : List (Coords n))
    (middle : Reads (fun _ _ => True) H M)
    (late : Reads (fun T i => Advances (FamilyLaw.p F) (FamilyLaw.member F) 1 T i (low T i)) (finish H M) L)
    (full : finish (finish H M) L = univ) (r : InsideOffer)
    (base : Dominates (menuValue menu) r.offer.base)
    (avail : ∀ f∈r.offer.faces, Dominates (menuValue menu) f.alt) :
    let j := r.stage
    (r.price:ℝ) * (currentColumn F H j (scaled r.offer.base) (scaled r.offer.bonus) r.profile +
      (∑ b : Fin 122, if j.castSucc < b then commonTail F H (menuValue menu) j.succ b - weightedCost F H b r.profile else 0) +
      cost (midPay F mid) H M + cost low (finish H M) L -
      cost (fun T i => nodePay F T i (costTable r.profile (Fin.last 122))) H M -
      cost (input (FamilyLaw.p F) (FamilyLaw.member F)) (finish H M) L) ≤ 0 := by
  dsimp only
  let j := r.stage
  let D := scaled r.offer.base
  let C := scaled r.offer.bonus
  let v := menuValue menu
  let net := fun b => clockLaw.mass b * overRanks H (stageNet F H menu true j.castSucc b)
  have cur : currentColumn F H j D C r.profile ≤ net j.castSucc := by
    rw [current_eq]; apply mul_le_mul_of_nonneg_left _ (clockLaw.nonneg _)
    apply over_le; intro i hi θ τ
    exact stage_current F H i θ τ hi menu j r.profile base (r.offer.support avail)
  have later (b : Fin 122) (lt : j.castSucc < b) :
      commonTail F H v j.succ b - weightedCost F H b r.profile ≤ net b := by
    unfold net; rw [later_eq F H menu j.castSucc b true lt,if_pos rfl]
    exact sub_le_sub (common_le_interior F H v j b) (later_cost F H r.profile b)
  have high := sum_le_sum (s:=univ) (f:=fun b : Fin 122 =>
    (if b = j.castSucc then currentColumn F H j D C r.profile else 0) +
    (if j.castSucc < b then commonTail F H v j.succ b - weightedCost F H b r.profile else 0))
    (g:=net) (fun b _ => by
      rcases lt_trichotomy b j.castSucc with lt|eq|gt
      · simp [lt.ne,not_lt.mpr lt.le,net,earlier_zero F H menu _ _ lt]
      · subst b; simpa using cur
      · simpa [gt.ne',gt] using later b gt)
  rw [sum_add_distrib] at high
  simp only [sum_ite_eq',mem_univ,ite_true] at high
  have w := weighted_tail_budget F H closed menu mid hm low M L middle late full true j.castSucc
  have mc := cost_mono (reads_mono middle (fun T i _ _ _ _ => nodePay_input F T i r.profile (Fin.last 122)))
  apply mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _)
  change _ + _ + _ + _ - _ - _ ≤ 0
  dsimp only [net,j,D,C,v] at high w
  linarith only [high,w,mc]

theorem boundary_budget (closed : Closed F) (menu : List PaidTable) (mid : GridValue)
    (hm : MiddleValue mid) (low : Finset (Coords n) → Coords n → ℝ) (M L : List (Coords n))
    (middle : Reads (fun _ _ => True) H M)
    (late : Reads (fun T i => Advances (FamilyLaw.p F) (FamilyLaw.member F) 1 T i (low T i)) (finish H M) L)
    (full : finish (finish H M) L = univ) (j : Fin 122) (profile : Fin 12) :
    (∑ b : Fin 122, if j ≤ b then commonTail F H (menuValue menu) j b - weightedCost F H b profile else 0) +
      cost (midPay F mid) H M + cost low (finish H M) L ≤
      cost (fun T i => nodePay F T i (costTable profile (Fin.last 122))) H M +
      cost (input (FamilyLaw.p F) (FamilyLaw.member F)) (finish H M) L := by
  have h := weighted_tail_budget F H closed menu mid hm low M L middle late full false j
  have one (b : Fin 122) : (if j ≤ b then commonTail F H (menuValue menu) j b - weightedCost F H b profile else 0) ≤
      clockLaw.mass b * overRanks H (stageNet F H menu false j b) := by
    split_ifs with le
    · rw [later_eq F H menu j b false le,if_neg Bool.false_ne_true]
      exact sub_le_sub (common_le_boundary F H _ j b) (later_cost F H profile b)
    · rw [earlier_zero F H menu j b (lt_of_not_ge le) false,mul_zero]
  have total := sum_le_sum (s:=univ) (fun b _ => one b)
  have mc := cost_mono (reads_mono middle (fun T i _ _ _ _ => nodePay_input F T i profile (Fin.last 122)))
  linarith only [h,total,mc]

end
end Frankl.Clock0905
