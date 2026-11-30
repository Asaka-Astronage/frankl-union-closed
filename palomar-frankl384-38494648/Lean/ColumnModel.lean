module

public import NodeVector
public import Normalization96
public import CommonKernel

@[expose] public section

namespace Frankl.Compact
open GridRounding Reduction Certificate.Data
noncomputable section
set_option maxRecDepth 8000
abbrev fieldScale : ℤ := 10^18

def fieldInt (mid : Bool) (t : Fin 4) (i : N) : ℤ :=
  let v := pt i
  match t.val with
  | 0 => (61505352-(v.x:ℤ))*10^10
  | 1 => ((v.x:ℤ)-100000000)*10^10
  | 2 => (if mid then 9 else 38)*10^16-v.upper
  | _ => (v.lo:ℤ)-(if mid then 38*10^16 else 693148*10^12)

structure Axes where
  marks : Fin 3 → Vec
  fields : Bool → Fin 4 → Vec
  valid : ∀ mid t i, (fields mid t).fn i=fieldInt mid t i

theorem field_cast (R : Axes) (b : Stage) (t : Fin 4) (i : N) :
    (((R.fields (decide (b=96)) t).fn i:ℤ):ℝ)/fieldScale = localForm b t i := by
  rw [R.valid]
  rcases lt_or_ge b.val 96 with lt|ge
  · have ne : b≠96 := fun h => by subst b; exact (show ¬ (96:Stage).val<96 by decide) lt
    fin_cases t <;> simp only [ne,decide_false,fieldInt,localForm,Fin.isValue,Fin.val_zero,Fin.val_one,
      Fin.reduceFinMk,fieldScale,Scene.hmin,Scene.hmax,lt,if_true,if_false,x,lower,upper,
      Certificate.Point.xQ,Certificate.Point.loQ,Certificate.Point.upQ,Grid.unit,Certificate.entScale] <;> push_cast <;> ring
  · have eq : b=96 := Fin.ext (by have := b.isLt; omega)
    subst b
    fin_cases t <;> norm_num [fieldInt,localForm,fieldScale,Scene.hmin,Scene.hmax,x,lower,upper,
      Certificate.Point.xQ,Certificate.Point.loQ,Certificate.Point.upQ,Grid.unit,Certificate.entScale] <;> ring

structure Weights where
  same0 : ℤ
  same1 : ℤ
  same2 : ℤ
  squares : Fin 3 → ℕ
  localWeight : Fin 4 → Vec
  nonneg : ∀ t i, 0 ≤ (localWeight t).fn i

/-- The stage's single-node terms include the summed affine payments, the two mesh
charges and the entropy equality, before the independent pair and spectral kernels. -/
def nodeQ (b : Stage) (price : ℕ) (aff : ℤ) (i : N) : ℚ :=
  ((specWeight:ℚ)+entropyWeight)*(pt i).loQ-
    specWeight*(Certificate.value tables (.meshUpper 9 (profileStage b)) i 0)-
    price*(Certificate.value tables (.meshUpper 10 (profileStage b)) i 0)+(aff:ℚ)/10^10

structure StageData where
  stage : Stage
  price : ℕ
  affine : Vec
  nodal : Vec
  down : ∀ i, (nodal.fn i:ℚ) ≤ nodeQ stage price (affine.fn i) i
  weights : Weights
  floor : ℤ

/-- Values are in units of twice 10^18. Holding one node fixed makes the whole
column linear in the 141 node vectors, including the symmetrized local rows. -/
def columnVec (R : Axes) (s : StageData) (i : N) (core pos : Vec) : Vec :=
  let w := s.weights
  let fi := R.fields (decide (s.stage=96))
  let v0 := Vec.scale (2*fieldScale) (core.add (Vec.const w.same0))
  let v1 := Vec.scale fieldScale ((Vec.const (s.nodal.fn i)).add s.nodal)
  let v2 := Vec.scale (10^10*w.same1) ((Vec.const (pos.fn i)).add pos)
  let v3 := Vec.scale (200*w.same2*pos.fn i) pos
  let sq := Vec.finSum (fun t => Vec.scale (2*10^8*(w.squares t:ℤ)*(R.marks t).fn i) (R.marks t))
  let loc := Vec.finSum (fun t =>
    (Vec.scale ((w.localWeight t).fn i) (fi t)).add (Vec.scale ((fi t).fn i) (w.localWeight t)))
  (((v0.add v1).add v2).add v3).sub sq |>.add loc

def floorOK (R : Axes) (s : StageData) (i : N) (core pos : Vec) :=
  Packed.nonneg (Packed.sub (columnVec R s i core pos).code (Packed.fixed (2*fieldScale*s.floor)))

theorem floor_integer (R : Axes) (s : StageData) (i j : N) (core pos : Vec)
    (pass : floorOK R s i core pos=true) :
    2*fieldScale*s.floor ≤
    2*fieldScale*(core.fn j+s.weights.same0)+fieldScale*(s.nodal.fn i+s.nodal.fn j)+
    10^10*s.weights.same1*(pos.fn i+pos.fn j)+200*s.weights.same2*pos.fn i*pos.fn j-
    (∑ t,2*10^8*(s.weights.squares t:ℤ)*(R.marks t).fn i*(R.marks t).fn j)+
    ∑ t, ((s.weights.localWeight t).fn i*(R.fields (decide (s.stage=96)) t).fn j+
      (R.fields (decide (s.stage=96)) t).fn i*(s.weights.localWeight t).fn j) := by
  have h := (Vec.const (2*fieldScale*s.floor)).le_pass (columnVec R s i core pos) pass j
  simpa only [columnVec,Vec.add,Vec.scale,Vec.const,Vec.sub,Vec.fn_finSum] using h
end
end Frankl.Compact
