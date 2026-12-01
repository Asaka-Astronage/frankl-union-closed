module

public import Clock0905.ColumnFloor
public import Clock0905.CommonMatrix
public import Clock0905.Primal

@[expose] public section

namespace Clock0905Private.PhysicalFloor
end Clock0905Private.PhysicalFloor
open Clock0905Private.PhysicalFloor

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data
noncomputable section
set_option maxRecDepth 5000
def IntTable.real (t : IntTable) (i : Fin 233) : ℝ := t.get i.val
theorem _root_.Clock0905Private.PhysicalFloor.weight_repr (b : Fin 123) : weight b = (weightNum b:ℝ)/768 := by
  induction b using Fin.lastCases with
  | last => simp only [weight,weightNum,Fin.lastCases_last]; norm_num
  | cast i => simp only [weight,weightNum,Fin.lastCases_castSucc,weight0905,Nat.cast_mul,Nat.cast_ofNat]

theorem _root_.Clock0905Private.PhysicalFloor.loc_grid (i : Fin 233) : (locations.get i.val:ℝ) = 10^8*gridX i := by
  rw [locations_ok]; push_cast; unfold gridX; ring

theorem _root_.Clock0905Private.PhysicalFloor.localQ_cast (b : Fin 123) (t : Fin 4) (i : Fin 233) :
    (localQ (decide (b=Fin.last 122)) t i:ℝ) = localForm b t i := by
  induction b using Fin.lastCases with
  | last =>
    simp only [decide_true,eq_self]
    fin_cases t <;> simp only [localQ,localForm,hmin,hmax,Fin.lastCases_last] <;> norm_num [gridQ_cast]
  | cast k =>
    simp only [Fin.castSucc_ne_last,decide_false]
    fin_cases t <;> simp only [localQ,localForm,hmin,hmax,Fin.lastCases_castSucc] <;> norm_num [gridQ_cast]

def momentPair (i j : Fin 233) := (gridX i+gridX j)/2
def squareTerm (r : ColumnAxes) (k : Fin 9) (i j : Fin 233) := ((r.marks k).real i/10^5)*((r.marks k).real j/10^5)
def localTerm (s : Column) (t : Fin 4) (i j : Fin 233) :=
  symmetric (fun u v => (s.w.localW t).real u*localForm s.stage t v) i j

def Column.value (s : Column) (r : ColumnAxes) (i j : Fin 233) :=
  weight s.stage*commonPhysical s.stage i j + (s.nodes.real i+s.nodes.real j)/2 +
    ((s.w.moment:ℝ)*momentPair i j + (s.w.second:ℝ)*(gridX i*gridX j)) -
    (∑ k, (s.w.squares k:ℝ)*squareTerm r k i j) + ∑ t, localTerm s t i j

theorem Column.physical (s : Column) (r : ColumnAxes) (i j : Fin 233) (core : IntTable)
    (check : s.check r i core = true) (hc : (core.get j.val:ℚ) ≤ commonQ s.stage i j) :
    (s.floor:ℝ) ≤ s.value r i j := by
  have h := (Int.cast_le (R:=ℝ)).mpr (s.integer r i j core check)
  push_cast at h
  have hc' := ((Rat.cast_le (K:=ℝ)).mpr hc).trans (commonQ_real s.stage i j)
  simp only [Rat.cast_intCast] at hc'
  let fs := r.fields (decide (s.stage=Fin.last 122))
  have fld (t v) : (fs t).real v ≤ 10^12*localForm s.stage t v := by
    have hh := (Rat.cast_le (K:=ℝ)).mpr (r.down (decide (s.stage=Fin.last 122)) t v)
    rw [localQ_cast] at hh; push_cast at hh
    change (fs t).real v / 10^12 ≤ _ at hh
    linarith only [hh]
  have down (t : Fin 4) : (s.w.localW t).real i*(fs t).real j + (fs t).real i*(s.w.localW t).real j ≤
      2*10^12*localTerm s t i j := by
    have nonneg (v : Fin 233) : 0 ≤ (s.w.localW t).real v := by
      change 0 ≤ ((s.w.localW t).get v.val:ℝ); exact_mod_cast s.w.nonneg t v
    have a := mul_le_mul_of_nonneg_left (fld t j) (nonneg i)
    have b := mul_le_mul_of_nonneg_right (fld t i) (nonneg j)
    unfold localTerm symmetric; linarith only [a,b]
  have loc := sum_le_sum (s:=univ) (fun t _ => down t)
  rw [← mul_sum] at loc
  have c := mul_le_mul_of_nonneg_left hc' (show (0:ℝ) ≤ weightNum s.stage by positivity)
  have sq : (∑ k, 2*768*10^6*(s.w.squares k:ℝ)*(r.marks k).real i*(r.marks k).real j) =
      (2*768*10^16)*∑ k, (s.w.squares k:ℝ)*squareTerm r k i j := by
    rw [mul_sum]; apply sum_congr rfl; intro k _; unfold squareTerm; ring
  change (∑ k, 2*768*10^6*(s.w.squares k:ℝ)*((r.marks k).get i.val:ℝ)*((r.marks k).get j.val:ℝ))=_ at sq
  norm_num1 at sq
  rw [sq,loc_grid,loc_grid] at h
  unfold Column.value momentPair; rw [weight_repr]
  dsimp only [IntTable.real,fs] at loc ⊢
  norm_num only [denominator,Int.cast_mul,Int.cast_pow,Int.cast_ofNat] at h
  rw [show Fin.last 122 = (122 : Fin 123) by decide] at loc
  linarith only [h,c,loc]
end
end Frankl.Clock0905
