import PermutationTemplate

namespace TightEquality
open Finset FranklCyclic

noncomputable def avg {Y : Type*} [Fintype Y] (f : Y → ℝ) : ℝ :=
  (∑ y, f y) / Fintype.card Y

private theorem avg_mono {Y : Type*} [Fintype Y] {f g : Y → ℝ} (h : ∀ y, f y ≤ g y) :
    avg f ≤ avg g := by
  exact div_le_div_of_nonneg_right (sum_le_sum fun y _ => h y) (by positivity)

private theorem single_avg {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]
    (E : Finset I) (i : I) :
    avg (fun e : Equiv.Perm I => if e i ∈ E then 1 else 0) =
      (E.card : ℝ) / Fintype.card I := by
  have eq := PermutationMoments.single E i
  rw [avg,sum_boole]
  have hI : (Fintype.card I : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero (α:=I)
  have hG : (Fintype.card (Equiv.Perm I) : ℝ) ≠ 0 := by positivity
  apply (div_eq_div_iff hG hI).mpr
  exact_mod_cast (by simpa [mul_comm] using eq :
    (univ.filter fun e : Equiv.Perm I => e i ∈ E).card * Fintype.card I =
    E.card * Fintype.card (Equiv.Perm I))

private theorem pair_avg {I : Type*} [Fintype I] [DecidableEq I] (E : Finset I)
    (i j : I) (hne : i ≠ j) (hn : 1 < Fintype.card I) :
    avg (fun e : Equiv.Perm I => if e i ∈ E ∧ e j ∈ E then 1 else 0) =
      ((E.card : ℝ)^2-E.card)/((Fintype.card I : ℝ)*((Fintype.card I : ℝ)-1)) := by
  have eq := PermutationMoments.pair E i j hne
  rw [offDiag_card,offDiag_card,card_univ] at eq
  have er := congrArg (fun n : ℕ => (n:ℝ)) eq
  push_cast [Nat.cast_sub (Nat.le_mul_self _)] at er
  have hn' : (1:ℝ) < Fintype.card I := by exact_mod_cast hn
  rw [avg,sum_boole]
  apply (div_eq_div_iff (by positivity) (by positivity)).mpr
  nlinarith only [er]

variable {I X J : Type} [Fintype I] [DecidableEq I] [Fintype X] [DecidableEq X]
  [Fintype J]

/-- The two-size test. Pure roles counted by Big have log-size base+gain;
erased roles counted by Blank pay base. A mixed role is large only if the first
two participating indices both lie in at least one of the absence sets. -/
theorem two_size_gate (A : Finset I → Finset (Finset X)) (i₀ j₀ : I) (hne : i₀ ≠ j₀)
    (Big Blank : Finset I) (miss : J → Finset I) (base gain : ℝ)
    (pos : ∀ S : Finset I, S.Nonempty → (A S).Nonempty)
    (join : ∀ S T : Finset I, S.Nonempty → T.Nonempty →
      ∀ U ∈ A S, ∀ V ∈ A T, U ∪ V ∈ A (S ∪ T))
    (pure : ∀ i, Real.log (A {i}).card =
      base + gain * (if i ∈ Big then 1 else 0) - base * (if i ∈ Blank then 1 else 0))
    (cover : ∀ S : Finset I, ∀ i ∈ S, ∀ j ∈ S, i ≠ j →
      Real.log (A S).card ≤ base + gain *
        ∑ u : J, if i ∈ miss u ∧ j ∈ miss u then 1 else 0)
    (gap : (∑ u : J, (((miss u).card : ℝ)^2-(miss u).card)) * gain +
      ((Fintype.card I : ℝ)-1) * Blank.card * base <
      ((Fintype.card I : ℝ)-1) * Big.card * gain)
    (rate : ∀ x, 2 * (∑ u : I, (freq (A {u}) x : ℝ) / (A {u}).card) < Fintype.card I) :
    Counterexample := by
  classical
  have : Nonempty I := ⟨i₀⟩
  have hn : 1 < Fintype.card I := Fintype.one_lt_card_iff.mpr ⟨i₀,j₀,hne⟩
  let n : ℝ := Fintype.card I
  let g : ℝ := Fintype.card (Equiv.Perm I)
  have hn' : 1 < n := by dsimp [n]; exact_mod_cast hn
  have ng : 0 < g := by dsimp [g]; positivity
  have avbound (S : Finset I) (i j : I) (hi : i ∈ S) (hj : j ∈ S) (hij : i ≠ j) :
      avg (fun e : Equiv.Perm I => Real.log (A (S.map e.toEmbedding)).card) ≤
        base + gain * ((∑ u : J, (((miss u).card : ℝ)^2-(miss u).card))/(n*(n-1))) := by
    apply (avg_mono (fun e : Equiv.Perm I => cover _ (e i) (mem_map.mpr ⟨_,hi,rfl⟩)
        (e j) (mem_map.mpr ⟨_,hj,rfl⟩) (e.injective.ne hij))).trans_eq
    have hs (u : J) := pair_avg (miss u) i j hij hn
    simp only [avg] at hs ⊢
    simp only [sum_add_distrib, sum_const, card_univ, nsmul_eq_mul, ← mul_sum]
    rw [sum_comm, add_div, mul_div_assoc gain, sum_div]
    simp_rw [hs]
    rw [← sum_div]
    dsimp [n]
    field_simp
  have avpure :
      avg (fun e : Equiv.Perm I => Real.log (A {e i₀}).card) =
      base + gain * (Big.card/n) - base * (Blank.card/n) := by
    simp_rw [pure]
    have h1 := single_avg Big i₀
    have h2 := single_avg Blank i₀
    simp only [avg] at h1 h2 ⊢
    simp only [sum_sub_distrib,sum_add_distrib,sum_const,card_univ,nsmul_eq_mul,← mul_sum]
    rw [sub_div,add_div,mul_div_assoc,mul_div_assoc gain,mul_div_assoc base,h1,h2]
    dsimp [n]
    field_simp
  apply perm_template A i₀ j₀ hne pos join _ rate
  intro S hS
  obtain ⟨i,hi,j,hj,hij⟩ := one_lt_card.mp hS
  have h := avbound S i j hi hj hij
  have strict : avg (fun e : Equiv.Perm I => Real.log (A (S.map e.toEmbedding)).card) <
      avg (fun e : Equiv.Perm I => Real.log (A {e i₀}).card) := by
    apply h.trans_lt
    rw [avpure]
    change (∑ u : J, (((miss u).card : ℝ)^2-(miss u).card)) * gain +
      (n-1) * Blank.card * base < (n-1) * Big.card * gain at gap
    generalize (∑ u : J, (((miss u).card : ℝ)^2-(miss u).card)) = total at gap ⊢
    field_simp [show 0 < n by linarith, show 0 < n-1 by linarith]
    linarith only [gap]
  exact (div_lt_div_iff_of_pos_right ng).mp strict

end TightEquality
