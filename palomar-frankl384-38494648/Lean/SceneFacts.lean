module

public import SceneBounds
public import PrimalSlots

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
  | 0 => 61505352/10^8-x v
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
  · change (nodes p A P j).mean (fun v => 61505352/10^8-x v) ≤ 0
    rw [Law.mean_sub,Law.mean_const,nodes_x]; exact sub_nonpos.mpr (D.absentMean j)
  · change (nodes p A P j).mean (fun v => x v-1) ≤ 0
    rw [Law.mean_sub,Law.mean_const]
    exact sub_nonpos.mpr (((nodes p A P j).mean_mono (fun v => (x_range v).2)).trans_eq (Law.mean_const ..))
  · change (nodes p A P j).mean (fun v => hmin b-upper v) ≤ 0
    rw [Law.mean_sub,Law.mean_const]; exact sub_nonpos.mpr (lo.trans (nodes_bounds p A P j).2)
  · change (nodes p A P j).mean (fun v => lower v-hmax b) ≤ 0
    rw [Law.mean_sub,Law.mean_const]; exact sub_nonpos.mpr ((nodes_bounds p A P j).1.trans hi)

theorem shared_first (b : Fin 96) (f : ℝ → ℝ) :
    D.stages b.castSucc (fun c => f ((nodeLaw p A c).mean x)) =
    highMass D.H (fun h => f (p.mean (Law.indicator ∘ bit A h.1))) := by
  rw [D.high_stage]; simp only [Mass.map_apply,Function.comp_def,nodeLaw,nodes_x,highCtx]

theorem positive_square (b : Stage) (f : N → ℝ) :
    0≤ D.W b (fun u => f u.1*f u.2) := by
  rw [D.W_eval (f:=fun i j => f i*f j)]
  simp only [Law.iid_mul]; exact (D.stages b).positive fun _ => mul_self_nonneg _

theorem finite_gain (b : Stage) {k : ℕ} (mem : k∈finiteIds) :
    D.stages b (fun c => (nodeLaw p A c).iid (finiteForm k)) ≤ D.gain b :=
  (D.stages b).mono fun c => le_maximum (f:=fun j => (nodeLaw p A c).iid (finiteForm j)) mem

theorem low_blend (l : ℚ) :
    (l:ℝ)*(2*(61505352/10^8)*D.lowE-D.lowU) ≤ D.lows (fun c => lowGain p A c.1 c.2 l) := by
  rw [lowE,lowU,← Mass.scale,← Mass.sub,← Mass.scale]
  exact D.lows.mono fun _ => le_max_right .. 

end Scene
end
end Frankl.Reduction

#print axioms Frankl.Reduction.Scene.local_row
