module

public import Clock0905.WideVector
public import Clock0905.PairColumns
public import Clock0905.TailData.Locations

@[expose] public section

namespace Frankl.Clock0905
open Finset WideVector Data
noncomputable section
set_option maxRecDepth 8000

def weightNum (b : Fin 123) : ℕ := Fin.lastCases 768 (fun j => 61*length0905 j) b
abbrev denominator : ℤ := 2*10^16*768
abbrev fieldScale : ℤ := 10^12
def localQ (mid : Bool) (t : Fin 4) (i : Fin 233) : ℚ :=
  match t.val with
  | 0 => 1229819/2000000-gridQ i
  | 1 => gridQ i-1
  | 2 => (if mid then 9/100 else 38/100)-(hi0905 i+localError i)
  | _ => lower0905 i-(if mid then 38/100 else 693148/10^6)

structure ColumnAxes where
  marks : Fin 9 → IntTable
  fields : Bool → Fin 4 → IntTable
  down : ∀ mid t (i : Fin 233), (((fields mid t).get i.val:ℚ)/10^12) ≤ localQ mid t i

structure ColumnWeights where
  moment : ℤ
  second : ℤ
  squares : Fin 9 → ℕ
  localW : Fin 4 → IntTable
  nonneg : ∀ t (i : Fin 233), 0 ≤ (localW t).get i.val

structure Column where
  stage : Fin 123
  floor : ℤ
  nodes : IntTable
  w : ColumnWeights

def Column.code (s : Column) (R : ColumnAxes) (i : Fin 233) (core : IntTable) : WideVector :=
  let p := locations.get i.val
  let pos := ofTable locations
  let w := s.w
  let fs := R.fields (decide (s.stage=Fin.last 122))
  let base := times (2*(10^16:ℤ)*weightNum s.stage) (ofTable core)
  let node := times (768*10^16) (plus (constant (s.nodes.get i.val)) (ofTable s.nodes))
  let mom := plus (times (768*10^8*w.moment) (plus (constant p) pos)) (times (2*768*w.second*p) pos)
  let sq := sigma (fun k => times (2*768*10^6*(w.squares k:ℤ)*(R.marks k).get i.val) (ofTable (R.marks k)))
  let loc := sigma (fun t =>
    plus (times ((w.localW t).get i.val) (ofTable (fs t))) (times ((fs t).get i.val) (ofTable (w.localW t))))
  plus (minus (plus (plus base node) mom) sq) (times (768*10^4) loc)

def Column.check (s : Column) (R : ColumnAxes) (i : Fin 233) (core : IntTable) : Bool :=
  below (constant (denominator*s.floor)) (s.code R i core)

theorem Column.integer (s : Column) (R : ColumnAxes) (i j : Fin 233) (core : IntTable)
    (ok : s.check R i core) :
    denominator*s.floor ≤
      2*(10^16:ℤ)*weightNum s.stage*core.get j.val + 768*10^16*(s.nodes.get i.val+s.nodes.get j.val) +
      (768*10^8*s.w.moment*(locations.get i.val+locations.get j.val) + 2*768*s.w.second*locations.get i.val*locations.get j.val) -
      (∑ k, 2*768*10^6*(s.w.squares k:ℤ)*(R.marks k).get i.val*(R.marks k).get j.val) +
      768*10^4 * ∑ t, ((s.w.localW t).get i.val*(R.fields (decide (s.stage=Fin.last 122)) t).get j.val +
        (R.fields (decide (s.stage=Fin.last 122)) t).get i.val*(s.w.localW t).get j.val) := by
  have h := below_sound (a:=constant (denominator*s.floor)) (b:=s.code R i core) ok j
  simpa only [Column.code,get_constant,get_plus,get_minus,get_times,get_sigma,get_table] using h

end
end Frankl.Clock0905
