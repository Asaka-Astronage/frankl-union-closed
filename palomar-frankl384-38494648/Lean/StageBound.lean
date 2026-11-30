module

public import PhysicalColumns

@[expose] public section

namespace Frankl.Compact
open Reduction GridRounding History Frankl.Order Finset
noncomputable section
set_option maxRecDepth 16000
set_option maxHeartbeats 800000

def commonForm (b : Stage) (i j : N) : ℝ := curveWeight*curve 7 (profileStage b) i j+
    specWeight*spectralForm (profileStage b) i j + if b=96 then midForm i j else 0

theorem common_value (b : Stage) (i j : N) : (commonQ (profileStage b) i j:ℝ)=commonForm b i j := by
  rw [common_cast]
  have h : (profileStage b).val=3 ↔ b=96 := by
    change b.val/32=3 ↔ _
    constructor
    · intro eq; exact Fin.ext (by have := b.isLt; omega)
    · rintro rfl; rfl
  simp only [commonForm,h]

structure Verified (R : Axes) (s : StageData) : Prop where
  point : ∀ i j : N, (s.floor:ℝ) ≤ commonForm s.stage i j+
    (nodeForm s i+nodeForm s j)/2+momentForm s.weights i j+
      localSum s i j-squareSum R s i j

theorem verified_of_checks (R : Axes) (s : StageData) (pos : Vec)
    (hx : ∀ i, x i=(pos.fn i:ℝ)/100000000)
    (row : N → CommonRow) (ids : ∀ i, (row i).block=(profileStage s.stage).val ∧ (row i).index=i.val)
    (check : ∀ i, floorOK R s i (Vec.table (row i).tab (row i).valid) pos=true) : Verified R s := by
  constructor; intro i j
  have h := floor_real R s i j (Vec.table (row i).tab (row i).valid) pos hx (check i)
  have c := (Rat.cast_le (K:=ℝ)).mpr ((row i).lower j)
  rw [(ids i).1,(ids i).2,common_value] at c
  simp only [Rat.cast_intCast] at c
  change (s.floor:ℝ) ≤ ((row i).tab.get j:ℝ)+_+_+_-_ at h
  linarith only [c,h,nodal_bound s i,nodal_bound s j]

variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)} (D : Scene p A)
theorem pair_curve (b : Stage) : pair D b (curve 7 (profileStage b))=D.curveStage 7 b :=
  D.W_eval b (curve 7 (profileStage b))
theorem pair_spec (b : Stage) : pair D b (spectralForm (profileStage b))=D.specStage b :=
  D.W_eval b (spectralForm (profileStage b))
theorem mid_upper :
    pair D 96 midForm ≤ (finiteA+finiteB+finiteC:ℝ)*D.gain 96 := by
  have one (k : ℕ) (ok : k∈Certificate.Data.finiteIds) : pair D 96 (finiteForm k) ≤ D.gain 96 := by
    rw [pair,D.W_eval (f:=finiteForm k)]
    exact D.finite_gain 96 ok
  unfold midForm; simp only [pair_add,pair_scale]
  norm_num only [finiteA,finiteB,finiteC,Nat.cast_ofNat]
  linarith only [one 3 (by decide),one 7 (by decide),one 10 (by decide)]

theorem common_upper (b : Stage) : pair D b (commonForm b) ≤
    curveWeight*D.curveStage 7 b+specWeight*D.specStage b+
      if b=96 then (finiteA+finiteB+finiteC:ℝ)*D.gain 96 else 0 := by
  rw [← pair_curve D b,← pair_spec D b]
  unfold commonForm
  by_cases h : b=96
  · subst b; simp only [if_true,pair_add,pair_scale,pair_curve,pair_spec,add_le_add_iff_left]
    exact mid_upper D
  · simp only [if_neg h,add_zero,pair_add,pair_scale,pair_curve,pair_spec,le_refl]

theorem node_eval (s : StageData) : D.marginal s.stage (nodeForm s) =
    ((specWeight:ℝ)+(entropyWeight:ℝ))*D.nodeL s.stage-specWeight*D.prof 9 s.stage-
      s.price*D.prof 10 s.stage+D.marginal s.stage s.affine.real := by
  unfold nodeForm
  simp only [marginal_add,marginal_sub,marginal_scale]
  rfl

theorem stage_bound (R : Axes) (s : StageData) (check : Verified R s) :
    (s.floor:ℝ)*D.classMass s.stage ≤
      curveWeight*D.curveStage 7 s.stage+specWeight*D.specStage s.stage+
      (if s.stage=96 then (finiteA+finiteB+finiteC:ℝ)*D.gain 96 else 0)+
      (((specWeight:ℝ)+(entropyWeight:ℝ))*D.nodeL s.stage-specWeight*D.prof 9 s.stage-
        s.price*D.prof 10 s.stage+D.marginal s.stage s.affine.real)+pair D s.stage (momentForm s.weights) := by
  have point := (D.W s.stage).mono (fun u => check.point u.1 u.2)
  change pair D s.stage (fun _ _ => (s.floor:ℝ)) ≤
    pair D s.stage (fun i j => commonForm s.stage i j+(nodeForm s i+nodeForm s j)/2+
      momentForm s.weights i j+localSum s i j-squareSum R s i j) at point
  simp only [pair_sub,pair_add,pair_const,marginal_pair,node_eval] at point
  linarith only [point,common_upper D s.stage,locals_nonpos D s,squares_nonneg D s R]
end
end Frankl.Compact
#print axioms Frankl.Compact.stage_bound
