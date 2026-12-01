module

public import Rounding

@[expose] public section

namespace Frankl
open Finset Real
namespace Law
variable {ι κ δ : Type*} [Fintype ι] [Fintype κ] [Fintype δ]

theorem independent_product (P : Law ι) (Q : Law κ) (f : ι → ℝ) (g : κ → ℝ) :
    P.mean (fun i => Q.mean (fun j => f i*g j)) = P.mean f * Q.mean g := by
  simp only [Law.mean_smul]
  simpa only [mul_comm] using P.mean_smul (Q.mean g) f

theorem mean_bitMass (P : Law ι) (x : ι → ℝ) (a : Bool) :
    P.mean (fun i => bitMass (x i) a) = bitMass (P.mean x) a := by
  cases a
  · simp only [bitMass,Law.mean_sub,Law.mean_const]
  · rfl

theorem independent_dot (P : Law ι) (Q : Law ι) (u : ι → δ → ℝ) :
    P.mean (fun i => Q.mean (fun j => Coupling.dot u i j)) =
      ∑ k, P.mean (fun i => u i k) * Q.mean (fun i => u i k) := by
  simp only [Coupling.dot,Law.mean_sum,independent_product]

/-- Exact conditional bilinear interpolation of the transition probabilities. -/
theorem integrated_bits (P Q : Law ι) (x : ι → ℝ) (u : ι → δ → ℝ) (a b : Bool) :
    P.mean (fun i => Q.mean (fun j => bits (x i) (x j) (Coupling.dot u i j) a b)) =
      bits (P.mean x) (Q.mean x)
        (∑ k, P.mean (fun i => u i k)*Q.mean (fun j => u j k)) a b := by
  simp only [bits, Law.mean_add,Law.mean_smul,mean_bitMass,independent_dot]
  congr 1
  simpa only [mul_comm, mean_bitMass] using P.mean_smul (bitMass (Q.mean x) b) (fun i => bitMass (x i) a)

end Law
namespace Coupling
variable {ι κ δ : Type*} [Fintype ι] [Fintype κ] [Fintype δ] {p : Law ι}

theorem rate_interval {x : κ → ℝ} (hx : ∀ a, x a ∈ Set.Icc (0:ℝ) 1)
    {u : κ → δ → ℝ} (ok : Allowed x u) (i j : κ) :
    x i*x j + dot u i j ∈ Set.Icc (0:ℝ) 1 := by
  have lo := ok i j true true
  have up := ok i j true false
  simp only [bits,bitMass,signBit,one_mul,mul_one,mul_neg_one] at lo up
  exact ⟨lo,by linarith only [up,(hx i).2]⟩

theorem integrated_allowed (K : ι → Law κ) {x : κ → ℝ} {u : κ → δ → ℝ} (ok : Allowed x u) :
    Allowed (fun i => (K i).mean x) (fun i k => (K i).mean (fun a => u a k)) := by
  intro i j a b
  rw [dot,← Law.integrated_bits]
  exact (K i).mean_nonneg fun n => (K j).mean_nonneg fun m => ok n m a b

theorem integrated_norm {rho : ℝ} (hrho : 0 ≤ rho) (K : ι → Law κ) (x : κ → ℝ)
    (u : κ → δ → ℝ) (hn : ∀ a, dot u a a ≤ rho*x a*(1-x a)) (i : ι) :
    dot (fun i k => (K i).mean (fun a => u a k)) i i ≤ rho*(K i).mean x*(1-(K i).mean x) := by
  let P := K i
  calc
    _ = ∑ k, (P.mean (fun a => u a k))^2 := by simp [dot,P,pow_two]
    _ ≤ ∑ k, P.mean (fun a => (u a k)^2) := sum_le_sum fun _ _ => P.mean_sq_le _
    _ = P.mean (fun a => dot u a a) := by simp [dot,pow_two,Law.mean_sum]
    _ ≤ P.mean (fun a => rho*(x a-(x a)^2)) := P.mean_mono fun a => by
      convert hn a using 1; ring
    _ = rho*(P.mean x-P.mean (fun a => (x a)^2)) := by rw [Law.mean_smul,Law.mean_sub]
    _ ≤ _ := by
      change _ ≤ rho*P.mean x*(1-P.mean x)
      nlinarith only [mul_le_mul_of_nonneg_left (P.mean_sq_le x) hrho]

/-- Conditional rounding coins are integrated out before either history is extended.
Concavity then compares the actual output to the node-pair output. -/
theorem integrated_entropy (J : Coupling p) (K : ι → Law κ) (x : κ → ℝ) (u : κ → δ → ℝ)
    (hx : ∀ a, x a ∈ Set.Icc (0:ℝ) 1) (ok : Allowed x u) :
    (J.rounded K).mean (fun a b => binEntropy (x a*x b+dot u a b)) ≤
      J.mean (fun i j => binEntropy ((K i).mean x*(K j).mean x +
        dot (fun s k => (K s).mean (fun a => u a k)) i j)) := by
  rw [J.rounded_mean]
  apply J.mean_mono; intro i j
  let R := fun n m => x n*x m+dot u n m
  have target : (K i).mean (fun n => (K j).mean (R n)) =
      (K i).mean x*(K j).mean x+dot (fun s k => (K s).mean (fun a => u a k)) i j := by
    simpa only [R,bits,bitMass,signBit,one_mul,dot] using (Law.integrated_bits (K i) (K j) x u true true)
  rw [← target]
  refine ((K i).mean_mono (fun n => (K j).mean_entropy_le (q:=R n) (fun m => rate_interval hx ok n m))).trans ?_
  exact (K i).mean_entropy_le (fun n => (K j).mean_bounds (fun m => rate_interval hx ok n m))

end Coupling
end Frankl
#print axioms Frankl.Coupling.integrated_entropy
#print axioms Frankl.Coupling.integrated_norm
