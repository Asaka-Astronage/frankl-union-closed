module

public import Best
public import Packed

@[expose] public section

namespace Frankl.Compact
open Grid GridRounding History Certificate.Data Finset
open Packed (Code Table Represents)
noncomputable section
abbrev scaleA : ℤ := 10^10
def val (v : Table) (n : N) : ℝ := (v.get n:ℝ)/scaleA
def Good (v : Table) : Prop := ∀ Q : Law N, Q.mean (val v) ≤ bestTail Q

structure Candidate where
  tab : Table
  valid : tab.valid=true
  good : Good tab

def axisProduct (axes : List Table) (z : List ℤ) : Code :=
  match axes,z with
  | a::as, t::ts => Packed.add (Packed.scale t a.code) (axisProduct as ts)
  | _,_ => Packed.fixed 0

theorem axisProduct_rep (axes : List Table) (ok : ∀ a∈axes,a.valid=true) (z : List ℤ) :
    Represents (axisProduct axes z) (fun n => dotZ (axes.map (fun a => a.get n)) z) := by
  induction axes generalizing z with
  | nil => cases z <;> exact Packed.rep_fixed 0
  | cons a as ih =>
    cases z with
    | nil => exact Packed.rep_fixed 0
    | cons t ts =>
      have h := ((a.rep (ok a (List.mem_cons_self ..))).scale t).add
        (ih (fun b hb => ok b (List.mem_cons_of_mem _ hb)) ts)
      simpa only [axisProduct,List.map_cons,dotZ,mul_comm t] using h

structure FinBank (k : ℕ) where
  quad : Table
  axes : List Table
  registered : k∈finiteIds
  validQuad : quad.valid=true
  validAxes : ∀ a∈axes, a.valid=true
  cAt : ∀ n : N, quad.get n = 2*(finiteNode k n).c*unit-dotZ (finiteNode k n).v (finiteNode k n).v
  vAt : ∀ n : N, axes.map (fun a => a.get n) = (finiteNode k n).v

def FinBank.coeff {k : ℕ} (B : FinBank k) (z : List ℤ) : Code :=
  Packed.sub (Packed.add B.quad.code (Packed.scale 2 (axisProduct B.axes z))) (Packed.fixed (dotZ z z))

private theorem finite_center {k : ℕ} (mem : k∈finiteIds) (z : List ℤ) (hz : z.length≤dim) (Q : Law N) :
    Q.mean (fun n => (2*cQ (finiteNode k n)-distZ (finiteNode k n).v z/(unit:ℚ)^2:ℚ)) ≤ bestTail Q := by
  obtain ⟨M⟩ := finiteRegistered mem
  let a := fun n : N => finiteNode k n
  have eq (n : N) : ((2*cQ (a n)-distZ (a n).v z/(unit:ℚ)^2:ℚ):ℝ) =
      2*Model.c (node:=a) n-∑ l,(Model.v (node:=a) n l-vec z l)^2 := by
    have h := halfDist_vec (a n).v z (M.shape n).2.1 hz
    unfold halfDist at h
    push_cast at h ⊢
    unfold Model.c Model.v
    rw [← sum_div] at h
    linarith only [h]
  change Q.mean (fun n => ((2*cQ (a n)-distZ (a n).v z/(unit:ℚ)^2:ℚ):ℝ)) ≤ bestTail Q
  rw [funext eq]
  have h := Coupling.finite_tangent (p:=Q) (Model.c (node:=a)) (Model.v (node:=a)) (vec z)
  have id : finiteForm k=kernelFloor (Model.c (node:=a)) (Model.v (node:=a)) :=
    funext fun i => funext fun j => M.real_finite i j
  rw [← id] at h
  exact h.trans ((le_maximum (f:=fun j => Q.iid (finiteForm j)) mem).trans (le_max_left ..))

theorem FinBank.lower {k : ℕ} (B : FinBank k) {v : Table} (hv : v.valid=true)
    (z : List ℤ) (hz : z.length≤dim)
    (check : Packed.nonneg (Packed.sub (B.coeff z) (Packed.scale 1000000 v.code))=true) : Good v := by
  have r := ((B.quad.rep B.validQuad).add ((axisProduct_rep B.axes B.validAxes z).scale 2)).sub (Packed.rep_fixed (dotZ z z))
  intro Q
  apply le_trans _ (finite_center B.registered z hz Q)
  apply Law.mean_mono
  intro n
  have hp := Packed.le_of_pass ((v.rep hv).scale 1000000) r check n
  simp only [B.cAt,B.vAt] at hp
  norm_num only [unit,Nat.cast_ofNat] at hp
  let a := finiteNode k n
  have hi : 1000000*v.get n ≤ 2*a.c*100000000-distZ a.v z := by dsimp [distZ,a]; linarith only [hp]
  have hr := (Int.cast_le (R:=ℝ)).mpr hi
  change (v.get n:ℝ)/10000000000 ≤ ((2*cQ a-distZ a.v z/(unit:ℚ)^2:ℚ):ℝ)
  simp only [cQ,unit,Rat.cast_sub,Rat.cast_mul,Rat.cast_div,Rat.cast_pow,Rat.cast_intCast,Rat.cast_ofNat,Nat.cast_ofNat]
  push_cast at hr
  linarith only [hr]

structure PhaseBank (k : ℕ) where
  features : Table
  registered : k∈phaseIds
  valid : features.valid=true
  aligned : ∀ n : N, features.get n=(phaseNode k n).f

def PhaseBank.coeff {k} (B : PhaseBank k) (z : ℤ) : Code :=
  Packed.sub (Packed.scale (2*z) B.features.code) (Packed.fixed (100000*z^2))

theorem PhaseBank.lower {k : ℕ} (B : PhaseBank k) {v : Table} (hv : v.valid=true) (z : ℤ)
    (check : Packed.nonneg (Packed.sub (B.coeff z) (Packed.scale (10^13) v.code))=true) : Good v := by
  have r := ((B.features.rep B.valid).scale (2*z)).sub (Packed.rep_fixed (100000*z^2))
  intro Q
  apply le_trans _ (affine_phase_le Q B.registered ((z:ℚ)/10^9))
  apply Law.mean_mono
  intro n
  have hp := Packed.le_of_pass ((v.rep hv).scale (10^13)) r check n
  simp only [B.aligned] at hp
  have hr := (Int.cast_le (R:=ℝ)).mpr hp
  change (v.get n:ℝ)/10000000000 ≤ ((2*((z:ℚ)/10^9)*fQ (phaseNode k n)-((z:ℚ)/10^9)^2:ℚ):ℝ)
  simp only [fQ,Rat.cast_sub,Rat.cast_mul,Rat.cast_div,Rat.cast_pow,Rat.cast_intCast,Rat.cast_natCast,Rat.cast_ofNat]
  push_cast at hr
  linarith only [hr]

theorem zero_lower {v : Table} (hv : v.valid=true) (pass : Packed.nonneg (Packed.scale (-1) v.code)=true) : Good v := by
  intro Q
  apply (le_trans · (bestTail_nonneg Q))
  rw [← Q.mean_const 0]
  apply Q.mean_mono
  intro n
  have h := Packed.sign_of_mask ((v.rep hv).scale (-1)) pass n
  exact div_nonpos_of_nonpos_of_nonneg (by exact_mod_cast (show v.get n ≤ 0 by linarith only [h])) (by norm_num)

end
end Frankl.Compact
