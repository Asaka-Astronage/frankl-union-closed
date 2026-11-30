module

public import SceneBounds

@[expose] public section

namespace Frankl.Reduction
open Finset GridRounding Frankl.Order History Certificate.Data
noncomputable section
variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)}

def mark (i : N) (j : N) : ℝ := if j=i then 1 else 0

theorem mean_mark (Q : Law N) (i : N) : Q.mean (mark i)=Q.mass i := by
  simp [Law.mean,mark,mul_ite]

theorem iid_avg (Q : Law N) (f : N → N → ℝ) : Q.iid (Certificate.avg f)=Q.iid f := by
  let J := Q.product
  rw [← Q.product_mean,← Q.product_mean]
  have eq : Certificate.avg f=fun i j => (1/2)*(f i j+f j i) := by funext i j; unfold Certificate.avg; ring
  rw [eq,Coupling.mean_smul,Coupling.mean_add,Coupling.mean_swap]; ring

theorem iid_first (Q : Law N) (f : N → ℝ) : Q.iid (fun i _ => f i)=Q.mean f := by
  simp only [Law.iid,Law.mean_const]

theorem iid_local (Q : Law N) (i : N) (f : N → ℝ) :
    Q.iid (fun u v => if u=i then f v else 0)=Q.mass i*Q.mean f := by
  simpa only [mark,ite_mul,one_mul,zero_mul,mean_mark] using Q.iid_mul (mark i) f

def localForm (b : Stage) (t : Fin 4) (v : N) : ℝ :=
  match t.val with
  | 0 => 615538/10^6-x v
  | 1 => x v-1
  | 2 => Scene.hmin b-upper v
  | _ => lower v-Scene.hmax b

namespace Scene
variable (D : Scene p A)

theorem local_row (b : Stage) (i : N) (t : Fin 4) :
    (D.W b) (fun u => Certificate.avg (fun v w => if v=i then localForm b t w else 0) u.1 u.2) ≤ 0 := by
  rw [D.W_eval (f:=Certificate.avg (fun v w => if v=i then localForm b t w else 0))]
  conv_rhs => rw [← (D.stages b).zero]
  simp_rw [iid_avg,iid_local]
  apply D.stage_mono
  intro P j _ lo hi
  apply mul_nonpos_of_nonneg_of_nonpos (Law.nonneg _ _)
  change (nodes p A P j).mean _ ≤ 0
  fin_cases t
  · change (nodes p A P j).mean (fun v => 615538/10^6-x v) ≤ 0
    rw [Law.mean_sub,Law.mean_const,nodes_x]; exact sub_nonpos.mpr (D.absentMean j)
  · change (nodes p A P j).mean (fun v => x v-1) ≤ 0
    rw [Law.mean_sub,Law.mean_const]
    exact sub_nonpos.mpr (((nodes p A P j).mean_mono (fun v => (x_range v).2)).trans_eq (Law.mean_const ..))
  · change (nodes p A P j).mean (fun v => hmin b-upper v) ≤ 0
    rw [Law.mean_sub,Law.mean_const]; exact sub_nonpos.mpr (lo.trans (nodes_bounds p A P j).2)
  · change (nodes p A P j).mean (fun v => lower v-hmax b) ≤ 0
    rw [Law.mean_sub,Law.mean_const]; exact sub_nonpos.mpr ((nodes_bounds p A P j).1.trans hi)

theorem shared_first (b : Fin 3) (f : ℝ → ℝ) :
    D.stages b.castSucc (fun c => f ((nodeLaw p A c).mean x)) =
    highMass D.H (fun h => f (p.mean (Law.indicator ∘ bit A h.1))) := by
  rw [D.high_stage]; simp only [Mass.map_apply,Function.comp_def,nodeLaw,nodes_x,highCtx]

theorem positive_square (b : Stage) (f : N → ℝ) :
    0≤ D.W b (fun u => f u.1*f u.2) := by
  rw [D.W_eval (f:=fun i j => f i*f j)]
  simp only [Law.iid_mul]; exact (D.stages b).positive fun _ => mul_self_nonneg _

theorem transport_sub (s : Later) (h : HCtx n) :
    D.boundary (boundaryIndex s) h ⊆ (D.highCtx (laterStage s) h).1 :=
  subsequent_superset _ _ _ _ (after_boundary s)

theorem gamma_marginal (s : Later) (g : N → ℝ) :
    ∑ k,D.gammaInt s k g =
    D.stages (laterStage s).castSucc (fun c => (nodeLaw p A c).mean g) := by
  rw [D.high_stage]
  simp only [gammaInt,← Mass.sum,packet_marg,Mass.map_apply,Function.comp_def]; rfl

theorem gamma_mass_same {s t : Later} (h : boundaryIndex s=boundaryIndex t) (k : Bin) :
    D.gammaInt s k (fun _ => 1) = D.gammaInt t k (fun _ => 1) := by
  simp only [gammaInt,packet_mass,h]

theorem gamma_first_same {s t : Later} (h : boundaryIndex s=boundaryIndex t) (k : Bin) :
    D.gammaInt s k x = D.gammaInt t k x := by
  unfold gammaInt; apply congrArg (highMass D.H).integrate; funext w
  rw [packet_first p A _ _ _ (D.transport_sub s w),packet_first p A _ _ _ (D.transport_sub t w), h]

theorem gamma_drift (s : Later) (k : Bin) :
    D.gammaInt s k (fun v => (edge k:ℝ)-x v) ≤ 0 ∧
    D.gammaInt s k (fun v => x v-(edge (k.val+1):ℝ)) ≤ 0 := by
  rw [← (highMass D.H).zero]
  constructor
  · exact (highMass D.H).mono fun h => (bin_drift p A _ _ _ (D.transport_sub s h) k).1
  · exact (highMass D.H).mono fun h => (bin_drift p A _ _ _ (D.transport_sub s h) k).2

theorem gamma_stop (s : Later) (b : Fin 3) (earlier : b.val<boundaryIndex s) (u : ℚ) :
    D.stages b.castSucc (fun c => (nodeLaw p A c).mean (old u)) ≤
    ∑ k,D.gammaInt s k (fun v => stopLine u k (x v)) := by
  rw [D.high_stage]; simp only [gammaInt,← Mass.sum,Mass.map_apply,Function.comp_def]
  apply Mass.mono; intro h
  exact bin_stop p A _ _ _ _ (previous_subset _ _ _ _ earlier) (D.transport_sub s h) u

theorem gamma_affine (s : Later) (k : Bin) (f : N → ℝ) (bound : ∀ Q : Law N, Q.mean f ≤ bestTail Q) :
    D.gammaInt s k f ≤ D.reward s k := by
  unfold gammaInt reward packet
  apply (highMass D.H).mono; intro h
  apply (state p A (D.boundary (boundaryIndex s) h)).mean_mono; intro v
  change (if D.binAt s h v=k then (D.fiberAt s h v).mean f else 0) ≤ _
  change (if D.binAt s h v=k then (D.fiberAt s h v).mean f else 0) ≤ (if D.binAt s h v=k then bestTail (D.fiberAt s h v) else 0)
  by_cases e : D.binAt s h v=k
  · simp only [if_pos e]; exact bound (D.fiberAt s h v)
  · simp only [if_neg e,le_refl]

theorem finite_gain (b : Stage) {k : ℕ} (mem : k∈finiteIds) :
    D.stages b (fun c => (nodeLaw p A c).iid (finiteForm k)) ≤ D.gain b :=
  (D.stages b).mono fun c => le_maximum (f:=fun j => (nodeLaw p A c).iid (finiteForm j)) mem

theorem low_blend (l : ℚ) :
    (l:ℝ)*(2*(615538/10^6)*D.lowE-D.lowU) ≤ D.lows (fun c => lowGain p A c.1 c.2 l) := by
  rw [lowE,lowU,← Mass.scale,← Mass.sub,← Mass.scale]
  exact D.lows.mono fun _ => le_max_right .. 

end Scene
end
end Frankl.Reduction
#print axioms Frankl.Reduction.Scene.gamma_stop
#print axioms Frankl.Reduction.Scene.local_row
