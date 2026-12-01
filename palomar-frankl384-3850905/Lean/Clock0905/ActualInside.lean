module

public import Clock0905.ActualSuffix
public import Clock0905.InsideColumns
public import Clock0905.TailData.Available
public import Clock0905.TailData.Sign3Valid
public import Clock0905.TailData.Sign14Valid

@[expose] public section

namespace Clock0905Private.ActualInside
end Clock0905Private.ActualInside
open Clock0905Private.ActualInside

namespace Frankl.Clock0905
open Finset History Frankl.Order Real Data
noncomputable section
set_option maxRecDepth 8000

/-- The two finiteG rows in clock0905 choose banks 11 and 14. Bank 11
duplicates the wire of bank 3. Both rows use stage 122. -/
def middle0905 (q : Law (Fin 233)) := max 0 (max (finiteGain sign3 q) (finiteGain sign14 q))

theorem middle0905_paid : MiddleValue middle0905 :=
  middle_max (menu_middle []) (middle_max (finite_middle sign3 sign3Valid) (finite_middle sign14 sign14Valid))

theorem _root_.Clock0905Private.ActualInside.menu_extend (m more : List PaidTable) (q : Law (Fin 233)) :
    menuValue m q ≤ menuValue (m++more) q := by
  induction m with
  | nil => exact menu_nonneg more q
  | cons a as ih => exact max_le_max_left _ ih

variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)

def midGain := cost (midPay F middle0905) G.high G.middle
def lowTotal := cost (suffixGain F) (finish G.high G.middle) G.low
def midMesh (profile : Fin 12) := cost (fun T i => nodePay F T i (costTable profile (Fin.last 122))) G.high G.middle
def lowInput := cost (suffixInput F) (finish G.high G.middle) G.low

def insideLeft (extra : List PaidTable) (r : InsideOffer) :=
  let j := r.stage
  let value := menuValue (insideMenu++extra)
  currentColumn F G.high j (scaled r.offer.base) (scaled r.offer.bonus) r.profile +
    (∑ b : Fin 122, if j.castSucc < b then commonTail F G.high value j.succ b - weightedCost F G.high b r.profile else 0) +
    midGain F G + lowTotal F G - midMesh F G r.profile - lowInput F G

theorem certificate_insideBudget (closed : Closed F) (failure : ∀ i, ¬Frequent (770181/2000000) F i)
    (extra : List PaidTable) (idx : Fin 77) :
    let r := insideRows[idx]
    (r.price:ℝ)*insideLeft F G extra r ≤ 0 := by
  let r := insideRows[idx]
  obtain ⟨base,alts⟩ := offerIn_sound (insideAvailable idx)
  exact inside_budget F G.high closed (insideMenu++extra) middle0905 middle0905_paid (suffixGain F)
    G.middle G.low (reads_true G.midPath) (G.low_steps F failure) G.cover r
    (fun q => (base q).trans (menu_extend _ _ q))
    (fun f hf q => (alts f hf q).trans (menu_extend _ _ q))

theorem certificate_affineBudget (closed : Closed F) (failure : ∀ i, ¬Frequent (770181/2000000) F i)
    (extra : List PaidTable) (idx : Fin 2) :
    let j : Fin 122 := ⟨idx.val,by omega⟩
    let price : ℕ := if idx=0 then 1049389769 else 69079570
    (price:ℝ)*((∑ b, if j ≤ b then commonTail F G.high (menuValue (insideMenu++extra)) j b -
      weightedCost F G.high b 10 else 0) + midGain F G + lowTotal F G - midMesh F G 10 - lowInput F G) ≤ 0 := by
  dsimp only
  apply mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _)
  have h := boundary_budget F G.high closed (insideMenu++extra) middle0905 middle0905_paid (suffixGain F)
    G.middle G.low (reads_true G.midPath) (G.low_steps F failure) G.cover ⟨idx.val,by omega⟩ 10
  unfold midGain lowTotal midMesh lowInput
  linarith only [h]

theorem certificate_finiteG (idx : Fin 2) :
    let B := if idx=0 then sign3 else sign14
    let price : ℕ := if idx=0 then 4309016964 else 5951765475
    (price:ℝ)*(cost (midPay F (finiteGain B)) G.high G.middle - midGain F G) ≤ 0 := by
  dsimp only
  apply mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _)
  apply sub_nonpos.mpr
  apply cost_mono; apply reads_mono G.midPath; intro T i _ _ _ _
  unfold midPay middle0905; split_ifs
  · exact (le_max_left ..).trans (le_max_right ..)
  · exact (le_max_right ..).trans (le_max_right ..)

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.certificate_insideBudget
#print axioms Frankl.Clock0905.certificate_affineBudget
#print axioms Frankl.Clock0905.certificate_finiteG
