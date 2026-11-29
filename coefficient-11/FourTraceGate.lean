import PermutationTemplate
import PermutationSubsets
import FourTraceMoments

namespace TightEquality
open Finset FranklCyclic FourTraceMoments

variable {I X : Type} [Fintype I] [DecidableEq I] [Fintype X] [DecidableEq X]

noncomputable def meanPerm (f : Equiv.Perm I → ℝ) : ℝ :=
  (∑ e, f e) / Fintype.card (Equiv.Perm I)

private theorem absence_mean (S E : Finset I) :
    meanPerm (fun e : Equiv.Perm I => if S.map e.toEmbedding ⊆ E then 1 else 0) =
      Q (Fintype.card I) E.card S.card := by
  classical
  have eq := PermutationMoments.all_in E S
  have dd : (0:ℝ) < (Fintype.card I).choose S.card := by
    exact_mod_cast Nat.choose_pos S.card_le_univ
  rw [meanPerm,sum_boole,Q]
  apply (div_eq_div_iff (by positivity) dd.ne').mpr
  exact_mod_cast (by simpa [mul_comm] using eq :
    (univ.filter fun e : Equiv.Perm I => S.map e.toEmbedding ⊆ E).card *
      (Fintype.card I).choose S.card =
        E.card.choose S.card * Fintype.card (Equiv.Perm I))

private theorem moment_mean (S E D C : Finset I) (base U V W : ℝ) :
    meanPerm (fun e : Equiv.Perm I => base +
      U*(if S.map e.toEmbedding ⊆ E then 1 else 0) +
      V*(if S.map e.toEmbedding ⊆ D then 1 else 0) -
      W*(if S.map e.toEmbedding ⊆ C then 1 else 0)) =
    base + moment (Fintype.card I) E.card D.card C.card U V W S.card := by
  have ee := absence_mean S E
  have ed := absence_mean S D
  have ec := absence_mean S C
  simp only [meanPerm] at ee ed ec ⊢
  simp only [sum_sub_distrib,sum_add_distrib,← mul_sum,sum_const,card_univ,nsmul_eq_mul,
    sub_div,add_div,mul_div_assoc,ee,ed,ec]
  unfold moment
  have nz : (Fintype.card (Equiv.Perm I) : ℝ) ≠ 0 := by positivity
  field_simp
  ring

/-- A finite role list. E and D are one-coordinate absence events, C is the
two-coordinate absence event. The conclusion is a genuine finite witness. -/
theorem four_trace_gate (r t : ℕ) (A : Finset I → Finset (Finset X)) (i₀ j₀ : I)
    (hne : i₀ ≠ j₀) (E D C : Finset I) (cc : C.Nonempty) (ce : C ⊆ E) (cd : C ⊆ D)
    (base U V W P : ℝ) (hu : 0 ≤ U) (hv : 0 ≤ V)
    (pos : ∀ S : Finset I, S.Nonempty → (A S).Nonempty)
    (join : ∀ S T : Finset I, S.Nonempty → T.Nonempty →
      ∀ J ∈ A S, ∀ K ∈ A T, J∪K ∈ A (S∪T))
    (pure : meanPerm (fun e : Equiv.Perm I => Real.log (A {e i₀}).card) = P)
    (cover : ∀ S : Finset I, 1 < S.card → Real.log (A S).card ≤ base +
      U*(if S ⊆ E then 1 else 0) + V*(if S ⊆ D then 1 else 0) -
      W*(if S ⊆ C then 1 else 0))
    (first : W*C.card*((Fintype.card I:ℝ)-C.card) ≤
      U*E.card*((Fintype.card I:ℝ)-E.card)+V*D.card*((Fintype.card I:ℝ)-D.card))
    (gap : base + iidTwo (Fintype.card I) E.card D.card C.card U V W < P)
    (rate : ∀ x, (t:ℝ) * (∑ u : I, (freq (A {u}) x : ℝ)/(A {u}).card) <
      (r:ℝ) * Fintype.card I) : Below r t := by
  classical
  apply perm_template_ratio r t A i₀ j₀ hne pos join _ rate
  intro S hS
  have hm : 1 < Fintype.card I := Fintype.one_lt_card_iff.mpr ⟨i₀,j₀,hne⟩
  have m := all_le_iidTwo (Fintype.card I) E.card D.card C.card S.card hm
    S.card_le_univ hS (card_pos.mpr cc) (card_le_card ce) (card_le_card cd)
    E.card_le_univ D.card_le_univ U V W hu hv first
  have av : meanPerm (fun e : Equiv.Perm I => Real.log (A (S.map e.toEmbedding)).card) ≤
      base + moment (Fintype.card I) E.card D.card C.card U V W S.card := by
    rw [← moment_mean S E D C base U V W]
    exact div_le_div_of_nonneg_right (sum_le_sum (fun e _ =>
      cover (S.map e.toEmbedding) (by simpa using hS))) (by positivity)
  have strict := av.trans_lt ((add_le_add_right m base).trans_lt gap)
  rw [← pure] at strict
  exact (div_lt_div_iff_of_pos_right (by positivity : (0:ℝ)<Fintype.card (Equiv.Perm I))).mp strict

/-- The singleton bound and the strict two-draw gap imply the sign needed
for every larger group of distinct indices. -/
theorem four_trace_gap (r t : ℕ) (A : Finset I → Finset (Finset X)) (i₀ j₀ : I)
    (hne : i₀ ≠ j₀) (E D C : Finset I) (cc : C.Nonempty) (ce : C ⊆ E) (cd : C ⊆ D)
    (base U V W P : ℝ) (hu : 0 ≤ U) (hv : 0 ≤ V)
    (pos : ∀ S : Finset I, S.Nonempty → (A S).Nonempty)
    (join : ∀ S T : Finset I, S.Nonempty → T.Nonempty →
      ∀ J ∈ A S, ∀ K ∈ A T, J∪K ∈ A (S∪T))
    (pure : meanPerm (fun e : Equiv.Perm I => Real.log (A {e i₀}).card) = P)
    (cover : ∀ S : Finset I, S.Nonempty → Real.log (A S).card ≤ base +
      U*(if S ⊆ E then 1 else 0) + V*(if S ⊆ D then 1 else 0) -
      W*(if S ⊆ C then 1 else 0))
    (gap : base + iidTwo (Fintype.card I) E.card D.card C.card U V W < P)
    (rate : ∀ x, (t:ℝ) * (∑ u : I, (freq (A {u}) x : ℝ)/(A {u}).card) <
      (r:ℝ) * Fintype.card I) : Below r t := by
  classical
  have hm : 1 < Fintype.card I := Fintype.one_lt_card_iff.mpr ⟨i₀,j₀,hne⟩
  have posM : (0:ℝ)<Fintype.card I := by exact_mod_cast (by omega : 0<Fintype.card I)
  have one := moment_mean {i₀} E D C base U V W
  have upp : P ≤ base+moment (Fintype.card I) E.card D.card C.card U V W 1 := by
    rw [card_singleton] at one
    rw [← pure,← one]
    apply div_le_div_of_nonneg_right _ (by positivity)
    apply sum_le_sum
    intro e _
    simpa using cover ({e i₀}) (singleton_nonempty _)
  have g := lt_of_lt_of_le gap upp
  simp only [iidTwo,moment,Q,Nat.choose_one_right] at g
  field_simp at g
  apply four_trace_gate r t A i₀ j₀ hne E D C cc ce cd base U V W P hu hv pos join pure
    (fun S hs => cover S (card_pos.mp (by omega))) _ gap rate
  nlinarith only [g]

#print axioms four_trace_gap
#print axioms four_trace_gate
end TightEquality
