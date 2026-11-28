import ProductTemplate
import PermutationMoments

namespace TightEquality
open Finset FranklCyclic

/-- The negation of this proposition is the ordinary finite conjecture. -/
def Counterexample : Prop :=
  ∃ (Y : Type) (_ : Fintype Y) (_ : DecidableEq Y) (F : Finset (Finset Y)),
    Closed F ∧ (∃ R ∈ F, R.Nonempty) ∧ ∀ y, 2 * freq F y < F.card

/-- A finite witness with maximum frequency strictly below r/t, in integers. -/
def Below (r t : ℕ) : Prop :=
  ∃ (Y : Type) (_ : Fintype Y) (_ : DecidableEq Y) (F : Finset (Finset Y)),
    Closed F ∧ (∃ R ∈ F, R.Nonempty) ∧ ∀ y, t * freq F y < r * F.card

variable {I X : Type} [Fintype I] [DecidableEq I] [Fintype X] [DecidableEq X]

omit [DecidableEq I] in
private theorem log_product (f : I → ℕ) (h : ∀ i, 0 < f i) :
    Real.log ((∏ i, f i : ℕ) : ℝ) = ∑ i, Real.log (f i) := by
  push_cast
  exact Real.log_prod fun i _ => by exact_mod_cast (h i).ne'

/-- A list of roles, used once under each relabelling. The product construction
only needs a logarithmic count for mixed groups and a mean frequency on roles. -/
theorem perm_template_ratio (r t : ℕ) (A : Finset I → Finset (Finset X)) (i₀ j₀ : I) (hne : i₀ ≠ j₀)
    (pos : ∀ S : Finset I, S.Nonempty → (A S).Nonempty)
    (join : ∀ S T : Finset I, S.Nonempty → T.Nonempty →
      ∀ U ∈ A S, ∀ V ∈ A T, U ∪ V ∈ A (S ∪ T))
    (mixed : ∀ S : Finset I, 1 < S.card →
      (∑ e : Equiv.Perm I, Real.log (A (S.map e.toEmbedding)).card) <
      ∑ e : Equiv.Perm I, Real.log (A {e i₀}).card)
    (rate : ∀ x, (t:ℝ) * (∑ u : I, (freq (A {u}) x : ℝ) / (A {u}).card) < (r:ℝ) * Fintype.card I) :
    Below r t := by
  classical
  let B := fun (S : Finset I) (e : Equiv.Perm I) => A (S.map e.toEmbedding)
  let P := ∏ e : Equiv.Perm I, (A {e i₀}).card
  have single (i : I) : (∏ e : Equiv.Perm I, (B {i} e).card) = P := by
    simp only [B, map_singleton, Equiv.coe_toEmbedding, P]
    convert Equiv.prod_comp (Equiv.mulRight (Equiv.swap i₀ i))
      (fun e : Equiv.Perm I => (A {e i₀}).card) using 1
    apply prod_congr rfl
    intro e _
    change (A {e i}).card = (A {e ((Equiv.swap i₀ i) i₀)}).card
    rw [Equiv.swap_apply_left]
  have posB (S : Finset I) (hS : S.Nonempty) (e : Equiv.Perm I) :
      0 < (B S e).card := card_pos.mpr (pos _ hS.map)
  have posP : 0 < P := prod_pos fun e _ => card_pos.mpr (pos _ (singleton_nonempty _))
  have small (S : Finset I) (hS : 1 < S.card) : (∏ e, (B S e).card) < P := by
    have ns : S.Nonempty := card_pos.mp (by omega)
    have pm : 0 < ∏ e, (B S e).card := prod_pos fun e _ => posB _ ns e
    have ll := mixed S hS
    rw [← log_product (fun e : Equiv.Perm I => (B S e).card) (posB S ns),
        ← log_product (fun e : Equiv.Perm I => (A {e i₀}).card)
          (fun _ => card_pos.mpr (pos _ (singleton_nonempty _)))] at ll
    exact_mod_cast (Real.log_lt_log_iff (by exact_mod_cast pm) (by exact_mod_cast posP)).mp ll
  have more : 1 < P := by
    have h := small {i₀,j₀} (by simp [hne])
    have hp : 0 < ∏ e, (B {i₀,j₀} e).card :=
      prod_pos fun e _ => posB _ (insert_nonempty ..) e
    omega
  let q := P-1
  have hq : q+1=P := by dsimp [q]; omega
  have : Nonempty I := ⟨i₀⟩
  obtain ⟨k,F,hF,hr,hf⟩ := ProductTemplate.exists_witness B q r t
    (by dsimp [q]; omega) (fun i => (single i).trans hq.symm)
    (fun S hs => by have := small S hs; dsimp [q]; omega)
    (by
      intro S T ns nt e U hu V hv
      simpa only [B, map_union] using join _ _ ns.map nt.map U hu V hv)
    (by
      intro e x
      have step (i : I) : ((freq (B {i} e) x *
          ∏ t ∈ univ.erase e, (B {i} t).card : ℕ) : ℝ) =
          (P : ℝ) * ((freq (A {e i}) x : ℝ) / (A {e i}).card) := by
        have eq := (prod_erase_mul (univ : Finset (Equiv.Perm I))
          (fun t => (B {i} t).card) (mem_univ e)).trans (single i)
        have nz : (0 : ℝ) < (A {e i}).card := by
          exact_mod_cast card_pos.mpr (pos _ (singleton_nonempty _))
        have eb : B {i} e = A {e i} := by simp [B]
        rw [eb] at eq ⊢
        have er : ((∏ t ∈ univ.erase e, (B {i} t).card : ℕ) : ℝ) * (A {e i}).card = P := by
          exact_mod_cast eq
        rw [Nat.cast_mul, ← mul_div_assoc, eq_div_iff nz.ne', mul_assoc, er, mul_comm]
      have er := Equiv.sum_comp e (fun u => (freq (A {u}) x : ℝ) / (A {u}).card)
      have hr := mul_lt_mul_of_pos_left (rate x) (show (0 : ℝ) < P by exact_mod_cast posP)
      rw [← er] at hr
      have goal : (t : ℝ) * (∑ i : I, ((freq (B {i} e) x *
          ∏ t ∈ univ.erase e, (B {i} t).card : ℕ) : ℝ)) < (r:ℝ) * (Fintype.card I * (P:ℝ)) := by
        simp_rw [step]
        rw [← mul_sum]; nlinarith only [hr]
      rw [hq]
      exact_mod_cast goal)
  exact ⟨_, inferInstance, inferInstance, F, hF, hr, by simpa using hf⟩

theorem perm_template (A : Finset I → Finset (Finset X)) (i₀ j₀ : I) (hne : i₀ ≠ j₀)
    (pos : ∀ S : Finset I, S.Nonempty → (A S).Nonempty)
    (join : ∀ S T : Finset I, S.Nonempty → T.Nonempty →
      ∀ U ∈ A S, ∀ V ∈ A T, U ∪ V ∈ A (S ∪ T))
    (mixed : ∀ S : Finset I, 1 < S.card →
      (∑ e : Equiv.Perm I, Real.log (A (S.map e.toEmbedding)).card) <
      ∑ e : Equiv.Perm I, Real.log (A {e i₀}).card)
    (rate : ∀ x, 2 * (∑ u : I, (freq (A {u}) x : ℝ) / (A {u}).card) < Fintype.card I) :
    Counterexample := by
  have hh := perm_template_ratio 1 2 A i₀ j₀ hne pos join mixed (by simpa using rate)
  simpa [Below,Counterexample] using hh

end TightEquality
