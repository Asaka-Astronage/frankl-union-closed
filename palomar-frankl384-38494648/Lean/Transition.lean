module

public import Law
public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section

namespace Frankl
open Finset Real

/-- The probability of one absence bit. -/
def bitMass (x : ℝ) : Bool → ℝ | true => x | false => 1-x
def signBit : Bool → ℝ | true => 1 | false => -1
def bits (x y d : ℝ) (a b : Bool) := bitMass x a * bitMass y b + signBit a * signBit b * d

theorem bit_nonneg {x : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) (a : Bool) : 0 ≤ bitMass x a := by
  cases a
  · exact sub_nonneg.mpr hx.2
  · exact hx.1

theorem bit_total (x : ℝ) : ∑ a, bitMass x a = 1 := by simp [bitMass]

theorem bits_row (x y d : ℝ) (a : Bool) : ∑ b, bits x y d a b = bitMass x a := by
  cases a <;> simp [bits,bitMass,signBit] <;> ring

theorem bits_swap (x y d : ℝ) (a b : Bool) : bits x y d a b = bits y x d b a := by
  unfold bits; ring

namespace Law
variable {ι : Type*} [Fintype ι] (p : Law ι)

def extend (q : ι → ℝ) (hq : ∀ i, q i ∈ Set.Icc (0:ℝ) 1) : Law (ι × Bool) where
  mass s := p.mass s.1 * bitMass (q s.1) s.2
  nonneg s := mul_nonneg (p.nonneg _) (bit_nonneg (hq _) _)
  total := by simp only [Fintype.sum_prod_type,← mul_sum,bit_total,mul_one,p.total]

def predict (q : ι → ℝ) (f : ι × Bool → ℝ) (i : ι) := ∑ a, bitMass (q i) a * f (i,a)
def diff (f : ι × Bool → ℝ) (i : ι) := f (i,true)-f (i,false)

theorem extend_mean (q : ι → ℝ) (hq) (f : ι × Bool → ℝ) :
    (p.extend q hq).mean f = p.mean (predict q f) := by
  simp only [mean,extend,predict,Fintype.sum_prod_type,mul_sum,mul_assoc]

theorem extend_variance (q : ι → ℝ) (hq) (f : ι × Bool → ℝ) :
    (p.extend q hq).variance f = p.variance (predict q f) +
    p.mean (fun i => q i*(1-q i)*(diff f i)^2) := by
  unfold variance
  rw [extend_mean,extend_mean]
  have pred : predict q (fun s => (f s)^2) =
      fun i => (predict q f i)^2 + q i*(1-q i)*(diff f i)^2 := by
    funext i
    simp [predict,diff,bitMass]
    ring
  rw [pred,p.mean_add]; ring

theorem mean_sum {κ : Type*} [Fintype κ] (g : κ → ι → ℝ) :
    p.mean (fun i => ∑ k, g k i) = ∑ k, p.mean (g k) := by
  unfold mean; simp_rw [mul_sum]; exact sum_comm

end Law

namespace Coupling
variable {ι κ : Type*} [Fintype ι] [Fintype κ] {p : Law ι} (J : Coupling p)

def dot (u : ι → κ → ℝ) (i j : ι) := ∑ k, u i k * u j k
def Allowed (q : ι → ℝ) (u : ι → κ → ℝ) :=
  ∀ i j a b, 0 ≤ bits (q i) (q j) (dot u i j) a b

/-- Extend two histories by jointly sampling the next bits. The two input rows can have
different next-bit probabilities. All four probabilities must be nonnegative. -/
def extend (q : ι → ℝ) (hq : ∀ i, q i ∈ Set.Icc (0:ℝ) 1) (u : ι → κ → ℝ)
    (ok : Allowed q u) : Coupling (p.extend q hq) where
  mass s t := J.mass s.1 t.1 * bits (q s.1) (q t.1) (dot u s.1 t.1) s.2 t.2
  nonneg s t := mul_nonneg (J.nonneg ..) (ok ..)
  symm s t := by
    rw [J.symm s.1 t.1,bits_swap]
    simp only [dot,mul_comm]
  row s := by simp only [Fintype.sum_prod_type,← mul_sum,bits_row,← sum_mul,J.row,Law.extend]

theorem integrate_pair (q : ι → ℝ) (hq) (u : ι → κ → ℝ) (ok)
    (f : (ι × Bool) → (ι × Bool) → ℝ) :
    (J.extend q hq u ok).mean f =
      J.mean (fun i j => ∑ a, ∑ b, bits (q i) (q j) (dot u i j) a b*f (i,a) (j,b)) := by
  simp only [mean,extend,Fintype.sum_prod_type, mul_sum, mul_assoc]
  apply sum_congr rfl
  intro i _
  rw [sum_comm]

/-- A centred bit has only a single degree of freedom. The conditional cross term therefore
factors into the scalar jump of each test function and the dot product of the two features. -/
theorem extend_cross (q : ι → ℝ) (hq) (u : ι → κ → ℝ) (ok) (f g : ι × Bool → ℝ) :
    (J.extend q hq u ok).cross f g =
      J.cross (Law.predict q f) (Law.predict q g) +
      ∑ k, J.cross (fun i => u i k*Law.diff f i) (fun i => u i k*Law.diff g i) := by
  unfold cross
  rw [integrate_pair,← J.mean_sum,← J.mean_add]
  congr 1; funext i j
  have expand : ∑ k, u i k*Law.diff f i * (u j k*Law.diff g j) =
      dot u i j * (Law.diff f i*Law.diff g j) := by
    unfold dot; rw [sum_mul]; apply sum_congr rfl; intro k _; ring
  rw [expand]
  simp [bits,bitMass,signBit,Law.predict,Law.diff]
  ring

/-- Tensorization for history-dependent transitions. Conditioning the test function on the
previous bit history splits its variance into the previous variance and the conditional
Bernoulli variance. This also covers zero-probability continuations. -/
theorem extend_control {rho : ℝ} (control : J.Control rho) (q : ι → ℝ) (hq)
    (u : ι → κ → ℝ) (ok) (norm : ∀ i, dot u i i ≤ rho*q i*(1-q i)) :
    (J.extend q hq u ok).Control rho := by

  constructor
  · intro f
    rw [cov,extend_cross,Law.extend_mean]
    have pos (k : κ) : 0 ≤ J.cross (fun i => u i k*Law.diff f i) (fun i => u i k*Law.diff f i) := by
      let g := fun i => u i k*Law.diff f i
      have h := control.lower g
      unfold cov at h
      nlinarith only [h,sq_nonneg (p.mean g)]
    have h := control.lower (Law.predict q f)
    unfold cov at h
    linarith only [h,sum_nonneg (s:=univ) (fun k _ => pos k)]
  · intro f
    rw [cov,extend_cross,Law.extend_mean,Law.extend_variance]
    have h := control.upper (Law.predict q f)
    unfold cov at h
    have localBound :
        (∑ k, J.cross (fun i => u i k*Law.diff f i) (fun i => u i k*Law.diff f i)) ≤
        rho*p.mean (fun i => q i*(1-q i)*(Law.diff f i)^2) := by
      calc
        _ ≤ ∑ k, p.mean (fun i => (u i k*Law.diff f i)^2) :=
          sum_le_sum fun k _ => J.cross_le_square _
        _ = p.mean (fun i => dot u i i * (Law.diff f i)^2) := by
          rw [← p.mean_sum]
          congr 1; funext i
          unfold dot; rw [sum_mul]
          apply sum_congr rfl; intro k _; ring
        _ ≤ p.mean (fun i => rho*(q i*(1-q i)*(Law.diff f i)^2)) := p.mean_mono fun i => by
          calc
            _ ≤ (rho*q i*(1-q i))*(Law.diff f i)^2 :=
              mul_le_mul_of_nonneg_right (norm i) (sq_nonneg _)
            _ = _ := by ring
        _ = _ := p.mean_smul _ _
    linarith only [h,localBound]

end Coupling
end Frankl

#print axioms Frankl.Coupling.extend_control
