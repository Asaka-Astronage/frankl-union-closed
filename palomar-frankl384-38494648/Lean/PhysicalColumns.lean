module

public import ColumnModel
public import TailLedger

@[expose] public section

namespace Frankl.Compact
open Reduction GridRounding History Frankl.Order Finset
noncomputable section
set_option maxRecDepth 12000
set_option maxHeartbeats 800000
def nodeForm (s : StageData) (i : N) : ℝ :=
  ((specWeight:ℝ)+(entropyWeight:ℝ))*lower i-specWeight*GridRounding.D 9 (profileStage s.stage) i-
    s.price*GridRounding.D 10 (profileStage s.stage) i+s.affine.real i

theorem nodal_bound (s : StageData) (i : N) : (s.nodal.fn i:ℝ) ≤ nodeForm s i := by
  have h := (Rat.cast_le (K:=ℝ)).mpr (s.down i)
  unfold nodeQ at h
  simp only [Rat.cast_add,Rat.cast_mul,Rat.cast_sub,Rat.cast_intCast,Rat.cast_natCast,Rat.cast_div,
    Rat.cast_pow,Rat.cast_ofNat] at h
  have mesh (k : ℕ) : (Certificate.value Certificate.Data.tables (.meshUpper k (profileStage s.stage)) i 0:ℝ)=
      GridRounding.D k (profileStage s.stage) i := by
    change (( (Certificate.Data.pt i).hiQ+(Certificate.Data.height k (profileStage s.stage) i)^2:ℚ):ℝ)=_
    push_cast; rfl
  rw [mesh,mesh] at h
  simpa only [nodeForm,Vec.real,scaleA,Int.cast_pow,Int.cast_ofNat,lower] using h

def momentForm (w : Weights) (i j : N) : ℝ :=
  w.same0 + w.same1*((x i+x j)/2) + w.same2*(x i*x j)

def localSum (s : StageData) (i j : N) : ℝ :=
  ∑ t, Certificate.avg (fun u v => ((s.weights.localWeight t).fn u:ℝ)*localForm s.stage t v) i j

def feature (R : Axes) (t : Fin 3) (i : N) : ℝ := ((R.marks t).fn i:ℝ)/100000

def squareSum (R : Axes) (s : StageData) (i j : N) : ℝ :=
  ∑ t, (s.weights.squares t:ℝ)*(feature R t i*feature R t j)

theorem floor_real (R : Axes) (s : StageData) (i j : N) (core pos : Vec)
    (hx : ∀ n, x n=(pos.fn n:ℝ)/100000000)
    (pass : floorOK R s i core pos=true) :
    (s.floor:ℝ) ≤ (core.fn j:ℝ)+((s.nodal.fn i:ℝ)+(s.nodal.fn j:ℝ))/2+
      momentForm s.weights i j+localSum s i j-squareSum R s i j := by
  have h := (Int.cast_le (R:=ℝ)).mpr (floor_integer R s i j core pos pass)
  simp only [Int.cast_add,Int.cast_sub,Int.cast_mul,Int.cast_pow,Int.cast_ofNat,Int.cast_sum,
    Int.cast_natCast,fieldScale] at h
  unfold momentForm localSum squareSum Certificate.avg feature
  simp only [← field_cast R s.stage _ _,hx]
  simp only [Fin.sum_univ_three,Fin.sum_univ_four,fieldScale,Int.cast_pow,Int.cast_ofNat] at h ⊢
  linarith only [h]

variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)} (D : Scene p A)
def pair (b : Stage) (f : N → N → ℝ) := D.W b (fun u => f u.1 u.2)
theorem pair_const (b : Stage) (a : ℝ) : pair D b (fun _ _ => a)=a*D.classMass b := by
  unfold pair; rw [Mass.const,D.W_size]
theorem pair_add (b : Stage) (f g : N → N → ℝ) : pair D b (fun i j => f i j+g i j)=pair D b f+pair D b g := Mass.add .. 
theorem pair_sub (b : Stage) (f g : N → N → ℝ) : pair D b (fun i j => f i j-g i j)=pair D b f-pair D b g := Mass.sub ..
theorem pair_scale (b : Stage) (r : ℝ) (f : N → N → ℝ) : pair D b (fun i j => r*f i j)=r*pair D b f := Mass.scale ..
theorem pair_sum {ι : Type*} [Fintype ι] (b : Stage) (f : ι → N → N → ℝ) :
    pair D b (fun i j => ∑ t,f t i j)=∑ t, pair D b (f t) := Mass.sum .. 
theorem pair_avg (b : Stage) (f : N → N → ℝ) : pair D b (Certificate.avg f)=pair D b f := by
  unfold pair; rw [D.W_eval (f:=Certificate.avg f),D.W_eval (f:=f)]; simp only [iid_avg]
theorem marginal_pair (b : Stage) (f : N → ℝ) : pair D b (fun i j => (f i+f j)/2)=D.marginal b f := by
  change pair D b (Certificate.avg (fun i _ => f i))=_
  rw [pair_avg,pair,D.W_eval (f:=fun i _ => f i)]
  simp only [iid_first,Scene.marginal]

theorem marginal_add (b : Stage) (f g : N → ℝ) :
    D.marginal b (fun i => f i+g i)=D.marginal b f+D.marginal b g := by
  simp only [Scene.marginal,Law.mean_add,Mass.add]
theorem marginal_sub (b : Stage) (f g : N → ℝ) :
    D.marginal b (fun i => f i-g i)=D.marginal b f-D.marginal b g := by
  simp only [Scene.marginal,Law.mean_sub,Mass.sub]
theorem marginal_scale (b : Stage) (z : ℝ) (f : N → ℝ) :
    D.marginal b (fun i => z*f i)=z*D.marginal b f := by
  simp only [Scene.marginal,Law.mean_smul,Mass.scale]

theorem weighted_local (b : Stage) (t : Fin 4) (v : Vec) (vn : ∀ i,0≤v.fn i) :
    pair D b (Certificate.avg (fun i j => (v.fn i:ℝ)*localForm b t j)) ≤ 0 := by
  rw [pair_avg,pair,D.W_eval (f:=fun i j => (v.fn i:ℝ)*localForm b t j)]
  simp only [Law.iid_mul]
  rw [← (D.stages b).zero]
  apply D.stage_mono
  intro P j _ lo hi
  apply mul_nonpos_of_nonneg_of_nonpos ((Scene.nodeLaw p A (P,j)).mean_nonneg (fun i => by exact_mod_cast vn i))
  change (nodes p A P j).mean _ ≤ 0
  fin_cases t
  · change (nodes p A P j).mean (fun v => 61505352/10^8-x v) ≤ 0
    rw [Law.mean_sub,Law.mean_const,nodes_x]; exact sub_nonpos.mpr (D.absentMean j)
  · change (nodes p A P j).mean (fun v => x v-1) ≤ 0
    rw [Law.mean_sub,Law.mean_const]
    exact sub_nonpos.mpr (((nodes p A P j).mean_mono (fun v => (x_range v).2)).trans_eq (Law.mean_const ..))
  · change (nodes p A P j).mean (fun v => Scene.hmin b-upper v) ≤ 0
    rw [Law.mean_sub,Law.mean_const]; exact sub_nonpos.mpr (lo.trans (nodes_bounds p A P j).2)
  · change (nodes p A P j).mean (fun v => lower v-Scene.hmax b) ≤ 0
    rw [Law.mean_sub,Law.mean_const]; exact sub_nonpos.mpr ((nodes_bounds p A P j).1.trans hi)

theorem locals_nonpos (s : StageData) : pair D s.stage (localSum s) ≤ 0 := by
  unfold localSum
  rw [pair_sum]
  exact sum_nonpos fun t _ => weighted_local D s.stage t _ (s.weights.nonneg t)

theorem squares_nonneg (s : StageData) (R : Axes) : 0 ≤ pair D s.stage (squareSum R s) := by
  unfold squareSum
  rw [pair_sum]
  simp only [pair_scale]
  exact sum_nonneg fun t _ => mul_nonneg (Nat.cast_nonneg _) (D.positive_square _ _)

def secondMoment (b : Stage) := pair D b (fun i j => x i*x j)
theorem moment_eval (b : Stage) (w : Weights) : pair D b (momentForm w)=
    (w.same0:ℝ)*D.classMass b+(w.same1:ℝ)*D.marginal b x+(w.same2:ℝ)*secondMoment D b := by
  unfold momentForm
  simp only [pair_add,pair_scale,pair_const,marginal_pair,secondMoment]

theorem first_same (b : High) : D.marginal b.castSucc x=D.marginal 0 x :=
  (D.shared_first b id).trans (D.shared_first 0 id).symm

theorem second_same (b : High) : secondMoment D b.castSucc=secondMoment D 0 := by
  unfold secondMoment pair
  rw [D.W_eval (f:=fun i j => x i*x j),D.W_eval (f:=fun i j => x i*x j)]
  simp only [Law.iid_mul]
  exact (D.shared_first b (fun z => z*z)).trans (D.shared_first 0 (fun z => z*z)).symm

end
end Frankl.Compact
