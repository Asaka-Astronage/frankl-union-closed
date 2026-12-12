import Sharp
namespace WP2

-- For a tight fibre the two singleton labels can be recorded in increasing order.
-- For any other fibre the two labels are ignored.
def tightShape (f : Profile) : Prop :=
  f.e=1 ∧ f.a=2 ∧ f.b=1 ∧ f.c=0

structure Labelled where
  f : Profile
  u : Nat
  v : Nat
  lt : u < v

-- In the equality regime, the outside-full fibre has the empty trace.
-- Union with it transports every singleton to that same top fibre.
-- The common coordinate receives at least three hits in each tight fibre:
-- its singleton, the two-set and the full four-set, plus 3 from bottom.
structure Links (x : Stats) (d : Decomposition x) where
  fs : List Labelled
  profile : fs.map Labelled.f = d.rest
  top : Labelled
  member : top ∈ fs
  transfer : ∀ a ∈ fs, tightShape a.f → tightShape top.f →
      (a.u = top.u ∨ a.u = top.v) ∧ (a.v = top.u ∨ a.v = top.v)
  partner : ∀ y : Nat, (∀ a ∈ fs, tightShape a.f ∧ a.u = y) →
       3 * fs.length + 3 ≤ x.m
end WP2
