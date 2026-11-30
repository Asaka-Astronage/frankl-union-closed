module

public import SceneBudgets
public import TypedRows

@[expose] public section

namespace Frankl.Reduction
open Finset Frankl.Order History GridRounding Grid Certificate.Data
noncomputable section
set_option maxRecDepth 10000
variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)}

abbrev val := Certificate.value tables

abbrev symSorted (f : N → N → ℝ) := ∀ i j, f (min i j) (max i j)=f i j
theorem sorted_from_symm {f : N → N → ℝ} (swap : ∀ i j, f i j=f j i) : symSorted f := by
  intro i j; rcases le_total i j with h | h
  · rw [min_eq_left h,max_eq_right h]
  · rw [min_eq_right h,max_eq_left h,swap]

theorem dist_swap (a b : List ℤ) : halfDist a b=halfDist b a := by
  have dot_swap : dotZ a b=dotZ b a := by
    let d := max a.length b.length
    have ha : a.length≤d := le_max_left .. 
    have hb : b.length≤d := le_max_right .. 
    rw [dotZ_sum d a b ha hb,dotZ_sum d b a hb ha]
    apply sum_congr rfl; intro i _; exact mul_comm .. 
  simp only [halfDist,distZ,dot_swap,add_comm (dotZ a a)]

theorem finite_swap (u v : Grid.Node) : finiteValue u v=finiteValue v u := by
  rw [finiteValue,finiteValue,dist_swap u.v v.v,add_comm (cQ u)]

theorem cast_chord (k : Bin) (u : ℚ) (v : N) :
    (val (.stop k u) v 0:ℝ)=stopLine u k (x v) := by
  change ((Certificate.chord u (edge k) (edge (k.val+1)) (pt v).xQ : ℚ):ℝ)=_
  unfold Certificate.chord stopLine x
  simp only [apply_ite (fun q : ℚ => (q:ℝ)),Rat.cast_le,Rat.cast_lt,Rat.cast_sub,Rat.cast_mul,Rat.cast_div,Rat.cast_zero]

theorem cast_charge (k b : ℕ) (n m : N) : (val (.curveError k b) n m:ℝ)=charge k b n m := by
  change ((max 0 (1/2-Certificate.alphaRatio (pt (min (n.val+1) 140)).xQ (pt (m.val-1)).xQ)*
    (height k b n)^2:ℚ):ℝ)=_
  unfold charge nodePenalty Mesh.penalty Mesh.ratio Certificate.alphaRatio x
  push_cast; rfl

namespace Scene
variable (D : Scene p A)
def port (s : Certificate.Slot) (a : Certificate.Atom) := Certificate.tap D.raw s (val a)
def pair (b : Stage) (f : N → N → ℝ) := D.stages b (fun c => (nodeLaw p A c).iid f)
def single (b : Stage) (f : N → ℝ) := D.stages b (fun c => (nodeLaw p A c).mean f)

theorem globalPort (b : Stage) (a : Certificate.Atom) (f : N → N → ℝ)
    (form : ∀ i j : N, (val a i j:ℝ)=f i j) (sym : symSorted f) :
    D.port (.global b) a=D.pair b f := by
  rw [port,Certificate.tap_global,D.W_raw]
  have eq : (fun i j : N => (val a (min i j) (max i j):ℝ))=f :=
    funext (fun i => funext (fun j => (form (min i j) (max i j)).trans (sym i j)))
  rw [eq]; rfl

theorem directedPort (b : Stage) (a : Certificate.Atom) (f : N → N → ℝ)
    (form : ∀ i j : N, (val a i j:ℝ)=f i j) : D.port (.directed b) a=D.pair b f := by
  rw [port,Certificate.tap_directed,D.W_raw]
  rw [show (fun i j : N => (val a i j:ℝ))=f from funext (fun i => funext (form i))]
  simp only [iid_avg]; rfl

theorem marginalPort (b : Stage) (a : Certificate.Atom) (f : N → ℝ)
    (form : ∀ i j : N, (val a i j:ℝ)=f i) : D.port (.directed b) a=D.single b f := by
  rw [D.directedPort b a (fun i _ => f i) form,pair,single]; simp only [iid_first]

theorem localPort (b : Stage) (i : N) (a : Certificate.Atom) (f : N → ℝ)
    (form : ∀ j : N, (val a j i:ℝ)=f j) :
    D.port (.localW b i) a = D.W b (fun u => Certificate.avg (fun v w => if v=i then f w else 0) u.1 u.2) := by
  rw [port,Certificate.tap_local,D.W_raw,D.W_eval]
  have eq : (fun v w : N => if v=i then (val a w v:ℝ) else 0)=
      (fun v w : N => if v=i then f w else 0) := by
    funext v w; by_cases e : v=i
    · simp only [e,ite_true,form]
    · simp only [if_neg e]
  rw [eq]

theorem binPort (s : Later) (k : Bin) (a : Certificate.Atom) (f : N → ℝ)
    (form : ∀ i : N, (val a i 0:ℝ)=f i) : D.port (.bin s k) a=D.gammaInt s k f := by
  rw [port,Certificate.tap_bin,D.gamma_raw,show (fun i : N => (val a i 0:ℝ))=f from funext form]

theorem gainPort (b : Stage) : D.port (.gain b) .one=D.gain b := by
  rw [port,Certificate.tap_gain]; change ((1:ℚ):ℝ)*_=D.gain b; rw [Rat.cast_one,one_mul]; rfl

theorem rewardPort (s : Later) (k : Bin) : D.port (.reward s k) .one=D.reward s k := by
  rw [port,Certificate.tap_reward]; change ((1:ℚ):ℝ)*_=D.reward s k; rw [Rat.cast_one,one_mul]; rfl

theorem lowPort (i : Fin 3) : D.port (.low i) .one=D.raw (.low i) := by
  rw [port,Certificate.tap_low]; change ((1:ℚ):ℝ)*_=D.raw _; rw [Rat.cast_one,one_mul]

theorem massPort (b : Stage) : D.port (.global b) .one=D.classMass b := by
  rw [D.globalPort b .one (fun _ _ => 1) (by intros; exact Rat.cast_one) (fun _ _ => rfl)]
  simp only [pair,Law.iid,Law.mean_const]; rfl

theorem firstPort (b : Stage) : D.port (.directed b) .x=D.single b x :=
  D.marginalPort _ _ _ (fun _ _ => rfl)

theorem secondPort (b : Stage) : D.port (.global b) .xx=
    D.stages b (fun c => ((nodeLaw p A c).mean x)^2) := by
  rw [D.globalPort b .xx (fun i j => x i*x j) (by intros; exact Rat.cast_mul ..)
    (sorted_from_symm (fun _ _ => mul_comm ..))]
  simp only [pair,Law.iid_mul,pow_two]

theorem squarePort (b : Stage) (k : ℕ) : 0≤D.port (.global b) (.square k) := by
  let f : N → ℝ := fun i => (square k i:ℝ)
  rw [D.globalPort b (.square k) (fun i j => f i*f j) (fun _ _ => Rat.cast_mul ..)
    (sorted_from_symm (fun _ _ => mul_comm ..)),pair,← D.W_eval (f:=fun i j => f i*f j)]
  exact D.positive_square b f

theorem nodePort (s : Later) (i : N) : D.port (.node s i) .one=D.single (laterStage s).castSucc (mark i) := by
  rw [port,Certificate.tap_node,single,← D.gamma_marginal s (mark i)]
  apply sum_congr rfl; intro k _
  rw [← D.gamma_raw]
  change ((1:ℚ):ℝ)*D.raw (.gamma s k i)=_
  simp [Certificate.Gm,mark,ite_mul]

theorem localOne (b : Stage) (i : N) : D.port (.localW b i) .one=D.single b (mark i) := by
  rw [D.localPort b i .one (fun _ => 1) (fun _ => Rat.cast_one),D.W_eval,single]
  simp only [iid_avg,iid_local,Law.mean_const,mul_one,mean_mark]

theorem local_nonpos (b : Stage) (i : N) (t : Fin 4) : D.port (.localW b i) (.row b t) ≤ 0 := by
  apply le_trans (le_of_eq (D.localPort b i (.row b t) (localForm b t) ?_)) (D.local_row b i t)
  intro v
  fin_cases t <;> change ((_:ℚ):ℝ)=_
  · change (((Certificate.s₀-(pt v).xQ:ℚ):ℝ))=_
    push_cast; unfold Certificate.s₀; push_cast; rfl
  · change (((pt v).xQ-1:ℚ):ℝ)=(pt v).xQ-1
    push_cast; rfl
  · change (((if b.val<3 then Certificate.highMin else Certificate.midMin)-(pt v).upQ:ℚ):ℝ)=_
    by_cases e : b.val<3 <;> simp only [e,ite_true,ite_false,Rat.cast_sub,localForm,hmin,upper] <;>
      norm_num [Certificate.highMin,Certificate.midMin]
  · change (((pt v).loQ-(if b.val<3 then Certificate.inputMax else Certificate.highMin):ℚ):ℝ)=_
    by_cases e : b.val<3 <;> simp only [e,ite_true,ite_false,Rat.cast_sub,localForm,hmax,lower] <;>
      norm_num [Certificate.inputMax,Certificate.highMin]

end Scene
end
end Frankl.Reduction
#print axioms Frankl.Reduction.Scene.local_nonpos
