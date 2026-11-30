module

public import GridRounding
public import CertData.Tables

@[expose] public section

namespace Frankl.Grid
open Real Finset GridRounding
noncomputable section
abbrev dim := 32

def entry (xs : List ℤ) (i : ℕ) := xs[i]?.getD 0
def vec (xs : List ℤ) (i : Fin dim) : ℝ := (entry xs i : ℝ)/(unit:ℝ)

theorem dotZ_sum (n : ℕ) (xs ys : List ℤ) (hx : xs.length≤n) (hy : ys.length≤n) :
    dotZ xs ys = ∑ k : Fin n, entry xs k * entry ys k := by
  induction n generalizing xs ys with
  | zero =>
    have a : xs=[] := List.length_eq_zero_iff.mp (by omega)
    have b : ys=[] := List.length_eq_zero_iff.mp (by omega)
    subst xs; subst ys; simp [dotZ]
  | succ n ih =>
    rw [Fin.sum_univ_succ]
    cases xs with
    | nil => simp [entry,dotZ]
    | cons x xs =>
      cases ys with
      | nil => simp [entry,dotZ]
      | cons y ys =>
        simp only [List.length_cons,Nat.add_le_add_iff_right] at hx hy
        rw [dotZ,ih xs ys hx hy]
        simp [entry]

theorem halfDist_vec (xs ys : List ℤ) (hx : xs.length≤dim) (hy : ys.length≤dim) :
    (halfDist xs ys : ℝ) = ∑ k : Fin dim, (vec xs k-vec ys k)^2/2 := by
  unfold halfDist distZ
  push_cast
  rw [dotZ_sum dim xs xs hx hx,dotZ_sum dim ys ys hy hy,dotZ_sum dim xs ys hx hy]
  push_cast
  simp only [← Finset.sum_add_distrib,Finset.mul_sum,← sum_sub_distrib,Finset.sum_div]
  apply Finset.sum_congr rfl; intro k _
  unfold vec; ring

/-- Exact packed bank together with its alignment to the probability mesh.
Only the finite coordinate bound is specific to the base certificate. -/
structure Model (node : N → Node) where
  k : Kernel
  good : valid k baseGrid
  mem : ∀ n, node n ∈ k.nodes
  align : ∀ n, xQ (node n) = (Certificate.Data.pt n).xQ
  shape : ∀ n, (node n).u.length ≤ dim ∧ (node n).v.length ≤ dim ∧ (node n).w.length ≤ dim

namespace Model
variable {node : N → Node} (M : Model node)

def u (n : N) (k : Fin dim) : ℝ := √(M.k.spread:ℝ)*(entry (node n).u k : ℝ)
def v (n : N) := vec (node n).v
def w (n : N) := vec (node n).w
def c (n : N) : ℝ := cQ (node n)
def f (n : N) : ℝ := fQ (node n)

theorem dot (n m : N) :
    Coupling.dot M.u n m = ((M.k.spread * dotZ (node n).u (node m).u : ℚ) : ℝ) := by
  rw [dotZ_sum dim _ _ (M.shape n).1 (M.shape m).1]
  push_cast
  rw [Finset.mul_sum]
  apply sum_congr rfl; intro k _
  dsimp [u]
  nlinarith only [congrArg (fun z : ℝ => z*((entry (node n).u k:ℝ)*(entry (node m).u k:ℝ)))
    (sq_sqrt (show 0≤(M.k.spread:ℝ) by exact_mod_cast M.good.2.1))]

theorem real_rate (n m : N) :
    (rate M.k (node n) (node m) : ℝ) = x n*x m+Coupling.dot M.u n m := by
  rw [M.dot]
  simp only [rate,Rat.cast_add,Rat.cast_mul,M.align,x]

theorem allows : Coupling.Allowed x M.u := by
  intro n m a b
  obtain ⟨lo,an,bm,last,_⟩ := valid_pair M.good (M.mem n) (M.mem m)
  have h1 : (0:ℝ) ≤ (rate M.k (node n) (node m):ℝ) := by exact_mod_cast lo
  have h2 := (Rat.cast_le (K:=ℝ)).mpr an
  have h3 := (Rat.cast_le (K:=ℝ)).mpr bm
  have h4 := (Rat.cast_le (K:=ℝ)).mpr last
  push_cast at h4
  simp only [M.real_rate,M.align] at h1 h2 h3 h4
  change _ ≤ x n at h2
  change _ ≤ x m at h3
  change 0 ≤ 1-x n-x m+(x n*x m+Coupling.dot M.u n m) at h4
  cases a <;> cases b <;> simp only [bits,bitMass,signBit] <;> linarith only [h1,h2,h3,h4]

theorem norm (n : N) : Coupling.dot M.u n n ≤ (M.k.rho:ℝ)*x n*(1-x n) := by
  rw [M.dot]
  have h := (Rat.cast_le (K:=ℝ)).mpr (valid_node M.good (M.mem n)).2
  simpa only [Rat.cast_mul,Rat.cast_sub,Rat.cast_one,M.align,x] using h

include M in
theorem real_finite (n m : N) :
    (finiteValue (node n) (node m) : ℝ) = kernelFloor (c (node:=node)) (v (node:=node)) n m := by
  simp only [finiteValue,Rat.cast_sub,Rat.cast_add,kernelFloor,c,v,distanceHalf,
    halfDist_vec _ _ (M.shape n).2.1 (M.shape m).2.1]

include M in
theorem real_w (n m : N) :
    (halfDist (node n).w (node m).w : ℝ) = distanceHalf (w (node:=node)) n m :=
  halfDist_vec _ _ (M.shape n).2.2 (M.shape m).2.2

theorem point_spectral (phase : M.k.phase=false) (n m : N) :
    kernelFloor (c (node:=node)) (v (node:=node)) n m + distanceHalf (w (node:=node)) n m ≤
      binEntropy (x n*x m+Coupling.dot M.u n m) := by
  have h := (valid_pair M.good (M.mem n) (M.mem m)).2.2.2.2
  simpa only [pointValue,phase,Bool.false_eq_true,ite_false,Rat.cast_add,M.real_finite,M.real_w,M.real_rate] using h

theorem point_phase (phase : M.k.phase=true) (n m : N) :
    f (node:=node) n*f (node:=node) m ≤ binEntropy (x n*x m+Coupling.dot M.u n m) := by
  have h := (valid_pair M.good (M.mem n) (M.mem m)).2.2.2.2
  simpa only [pointValue,phase,ite_true,Rat.cast_mul,M.real_rate,f] using h

end Model
end
end Frankl.Grid
#print axioms Frankl.Grid.Model.point_spectral
#print axioms Frankl.Grid.Model.allows
