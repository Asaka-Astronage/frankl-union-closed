module

public import PhysicalPorts

@[expose] public section

namespace Frankl.Reduction
open Finset Frankl.Order History GridRounding Grid Certificate.Data
noncomputable section
set_option maxRecDepth 8000

theorem iid_swap (Q : Law N) (f : N → N → ℝ) : Q.iid (fun i j => f j i)=Q.iid f := by
  rw [← Q.product_mean,← Q.product_mean]; exact Q.product.mean_swap f

namespace Scene
variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)} (D : Scene p A)

theorem finitePort (b : Stage) (k : ℕ) : D.port (.global b) (.finite k)=D.pair b (finiteForm k) := by
  apply D.globalPort _ _ _ (fun _ _ => rfl)
  exact sorted_from_symm (fun i j => congrArg ((↑) : ℚ → ℝ) (finite_swap (finiteNode k i) (finiteNode k j)))

theorem spectralPort (b : Stage) : D.port (.global b) (.spectral b)=D.specStage b := by
  apply D.globalPort _ _ (spectralForm b) (fun _ _ => rfl)
  apply sorted_from_symm; intro i j
  let u := spectralNode b i
  let v := spectralNode b j
  change ((finiteValue u v+(1-53/100)*halfDist u.w v.w:ℚ):ℝ)=
    ((finiteValue v u+(1-53/100)*halfDist v.w u.w:ℚ):ℝ)
  rw [finite_swap u v,dist_swap u.w v.w]

theorem lowerPort (b : Stage) : D.port (.directed b) .lo=D.nodeL b :=
  D.marginalPort b .lo lower (fun _ _ => rfl)

theorem profilePort (b : Stage) (k : ℕ) : D.port (.directed b) (.meshUpper k b)=D.prof k b := by
  apply D.marginalPort b (.meshUpper k b) (GridRounding.D k b)
  intro i j
  change (((pt i).hiQ+(height k b i)^2:ℚ):ℝ)=_
  push_cast; rfl

theorem productPort (b : Stage) :
    D.port (.global b) .productLo=D.pair b (fun i j => (productLo i j:ℝ)) := by
  apply D.globalPort b .productLo (fun i j => (productLo i j:ℝ)) (fun _ _ => rfl)
  apply sorted_from_symm; intro i j
  change (productLo i j:ℝ)=(productLo j i:ℝ)
  simp only [productLo,min_comm (j:ℕ) i,max_comm (j:ℕ) i]

def width (i : N) := GridRounding.high i-lower i

theorem widthPort (b : Stage) : D.port (.directed b) .width=D.single b width := by
  exact D.marginalPort b .width width (fun _ _ => Rat.cast_sub ..)

theorem chargePort (b : Stage) (k : ℕ) : D.port (.directed b) (.curveError k b)=D.pair b (charge k b) :=
  D.directedPort _ _ _ (cast_charge k b)

theorem curve_ports (b : Stage) (k : ℕ) :
    D.port (.global b) .productLo - 2*D.port (.directed b) (.curveError k b) -
    D.port (.directed b) .width = D.curveStage k b := by
  rw [D.productPort,D.chargePort,D.widthPort,curveStage]
  have form : curve k b=fun (n m : N) => (productLo n m:ℝ)-charge k b n m-charge k b m n-
      Certificate.avg (fun v _ => width v) n m := rfl
  rw [form]
  have swap (Q : Law N) : Q.iid (fun i j => charge k b j i)=Q.iid (charge k b) := iid_swap Q _
  simp only [iid_sub,iid_avg,iid_first,swap,Mass.sub,pair,single]; ring

theorem driftPort (s : Later) (k : Bin) (t : Bool) :
    D.port (.bin s k) (.drift k (if t then 1 else 0)) ≤ 0 := by
  cases t
  · change D.port (.bin s k) (.drift k 0) ≤ 0
    rw [D.binPort s k (.drift k 0) (fun v => (edge k:ℝ)-x v) (fun _ => Rat.cast_sub ..)]
    exact (D.gamma_drift s k).1
  · change D.port (.bin s k) (.drift k 1) ≤ 0
    rw [D.binPort s k (.drift k 1) (fun v => x v-(edge (k.val+1):ℝ)) (fun _ => Rat.cast_sub ..)]
    exact (D.gamma_drift s k).2

theorem stopPort (s : Later) (k : Bin) (u : ℚ) :
    D.port (.bin s k) (.stop k u)=D.gammaInt s k (fun v => stopLine u k (x v)) :=
  D.binPort _ _ _ _ (cast_chord k u)

theorem oldPort (b : Stage) (u : ℚ) : D.port (.directed b) (.old u)=D.single b (old u) :=
  D.marginalPort b (.old u) (old u) (fun _ _ => rfl)

theorem phasePort (s : Later) (k : Bin) {ix : ℕ} (mem : ix∈phaseIds) (u : ℚ) :
    D.port (.bin s k) (.phase ix u) ≤ D.reward s k := by
  rw [D.binPort s k _ (phaseForm ix u) (fun _ => rfl)]
  exact D.gamma_affine s k _ (fun Q => affine_phase_le Q mem u)

theorem finiteTanPort (s : Later) (k : Bin) {ix : ℕ} (mem : (tanInfo ix).1∈finiteIds)
    (len : (tanInfo ix).2.length≤dim) : D.port (.bin s k) (.finiteTan ix) ≤ D.reward s k := by
  rw [D.binPort s k _ (tanForm ix) (fun _ => rfl)]
  exact D.gamma_affine s k _ (fun Q => affine_finite_le Q mem len)

end Scene
end
end Frankl.Reduction
#print axioms Frankl.Reduction.Scene.curve_ports
