import WeightedFrankl

namespace WeightedPower
open Finset FranklCyclic
variable {X : Type*} [Fintype X] [DecidableEq X]

private theorem common_scale {I : Type*} [Fintype I] (d : I → ℝ)
    (pos : ∀ i, 0<d i) (B : ℕ) : ∃ k : ℕ, ∀ i, (B : ℝ)<k*d i := by
  classical
  choose a ha using fun i : I => exists_nat_gt ((B : ℝ)/d i)
  refine ⟨∑ i, a i,fun i => ?_⟩
  have hle : a i≤∑ j, a j := single_le_sum (fun j _ => Nat.zero_le (a j)) (mem_univ i)
  apply (div_lt_iff₀ (pos i)).mp
  exact (ha i).trans_le (by exact_mod_cast hle)

/-- A strictly separating system of real isotone weights can be rounded down
simultaneously to integers without losing any of the strict inequalities. -/
theorem integerize (F : Finset (Finset X)) (w : F → ℝ) (mono : Monotone w)
    (nn : ∀ r, 0≤w r) (mass_pos : 0<∑ r, w r)
    (strict : ∀ x : X, 2*(∑ r : F, if x∈(r : Finset X) then w r else 0)<∑ r, w r) :
    ∃ v : F → ℕ, Monotone v ∧ 0<∑ r, v r ∧
      ∀ x : X, 2*(∑ r : F, if x∈(r : Finset X) then v r else 0)<∑ r, v r := by
  classical
  let d : Option X → ℝ
    | none => ∑ r, w r
    | some x => (∑ r, w r)-2*(∑ r : F, if x∈(r : Finset X) then w r else 0)
  have hp : ∀ i, 0<d i := by
    rintro (_|x)
    · exact mass_pos
    · exact sub_pos.mpr (strict x)
  obtain ⟨k,hk⟩ := common_scale d hp (Fintype.card F)
  let v := fun r : F => ⌊(k : ℝ)*w r⌋₊
  have vm : Monotone v := fun r s hrs => Nat.floor_mono (mul_le_mul_of_nonneg_left (mono hrs) (by positivity))
  have hlo : (k : ℝ)*(∑ r, w r) ≤ (∑ r, (v r : ℝ)) + (Fintype.card F : ℝ) := by
    rw [mul_sum]
    calc
      _ ≤ ∑ r, ((v r : ℝ)+1) := sum_le_sum (fun r _ => (Nat.lt_floor_add_one _).le)
      _ = _ := by simp [sum_add_distrib]
  have hu (x : X) : (∑ r : F, if x∈(r : Finset X) then (v r : ℝ) else 0) ≤
      (k : ℝ)*(∑ r : F, if x∈(r : Finset X) then w r else 0) := by
    rw [mul_sum]; apply sum_le_sum; intro r _
    split <;> simp_all [v,Nat.floor_le (mul_nonneg (Nat.cast_nonneg _) (nn r))]
  refine ⟨v,vm,?_,?_⟩
  · have h := hk none
    change (Fintype.card F : ℝ)<(k : ℝ)*∑ r, w r at h
    have h' : 0<∑ r, (v r : ℝ) := by linarith
    exact_mod_cast h'
  · intro x
    have h := hk (some x)
    change (Fintype.card F : ℝ)<(k : ℝ)*((∑ r, w r)-2*(∑ r : F, if x∈(r : Finset X) then w r else 0)) at h
    have h' : 2*(∑ r : F, if x∈(r : Finset X) then (v r : ℝ) else 0)<∑ r, (v r : ℝ) := by
      linarith [hu x, mul_sub (k : ℝ) (∑ r, w r) (2*∑ r : F, if x∈(r : Finset X) then w r else 0)]
    exact_mod_cast h'

/-- A real, nonnegative, inclusion-monotone weighted counterexample already
gives an ordinary full-support counterexample on finitely many disjoint copies
of its ground set. No auxiliary coordinates are required. -/
theorem real_counter_presented (F : Finset (Finset X)) (hF : Closed F) (hTop : univ∈F)
    (w : F → ℝ) (mono : Monotone w) (nn : ∀ r, 0≤w r) (mass_pos : 0<∑ r, w r)
    (strict : ∀ x : X, 2*(∑ r : F, if x∈(r : Finset X) then w r else 0)<∑ r, w r) :
    ∃ (k : ℕ) (A : Finset (Finset (Fin k × X))), 0<k ∧ Closed A ∧ univ∈A ∧
       (∀ z : Fin k × X, 2*freq A z<A.card) ∧
       (∀ a∈A, ∀ v : Fin k → F, a⊆flattenRow (fun i => (v i : Finset X)) →
          flattenRow (fun i => (v i : Finset X))∈A) ∧
       ∀ a∈A, ∃ v : Fin k → F, a=flattenRow (fun i => (v i : Finset X)) := by
  obtain ⟨v,vm,vt,vs⟩ := integerize F w mono nn mass_pos strict
  let W := ∑ r, v r
  let k := 4*Fintype.card X*W^2+1
  have pos : 0<k := Nat.zero_lt_succ _
  obtain ⟨A,ha,ht,hs,hu,hr⟩ := integer_counter_presented F hF hTop v vm W rfl vt vs k
    (Nat.lt_succ_self _) pos
  exact ⟨k,A,pos,ha,ht,hs,hu,hr⟩

theorem real_counter (F : Finset (Finset X)) (hF : Closed F) (hTop : univ∈F)
    (w : F → ℝ) (mono : Monotone w) (nn : ∀ r, 0≤w r) (mass_pos : 0<∑ r, w r)
    (strict : ∀ x : X, 2*(∑ r : F, if x∈(r : Finset X) then w r else 0)<∑ r, w r) :
    ∃ (k : ℕ) (A : Finset (Finset (Fin k × X))), 0<k ∧ Closed A ∧ univ∈A ∧
       (∀ z : Fin k × X, 2*freq A z<A.card) ∧
       ∀ a∈A, ∀ v : Fin k → F, a⊆flattenRow (fun i => (v i : Finset X)) →
          flattenRow (fun i => (v i : Finset X))∈A := by
  obtain ⟨k,A,hk,hc,ht,hs,hu,_⟩ := real_counter_presented F hF hTop w mono nn mass_pos strict
  exact ⟨k,A,hk,hc,ht,hs,hu⟩

#print axioms real_counter_presented
#print axioms integerize
#print axioms real_counter
end WeightedPower
