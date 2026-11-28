import CyclicReduction

namespace FranklCyclic
open Finset

/-- Integer numbers of forcing modes producing the prescribed common numerator a/b. -/
theorem integer_mode_quotas {ι : Type*} (N a b : ℕ) (f : ι → ℕ)
    (hb : 0 < b) (hab : 2*a ≤ b)
    (hf : ∀ i, f i < N) (hlow : ∀ i, b*f i < a*N) :
    ∃ (t : ℕ) (l : ι → ℕ), 0 < t ∧ (∀ i, 0 < l i ∧ 2*l i ≤ t) ∧
      ∀ i, b*(l i*N+(t-l i)*f i) = a*t*N := by
  let t := (b*N).factorial
  let d := fun i => b*(N-f i)
  let e := fun i => a*N-b*f i
  let u := fun i => t / d i
  let l := fun i => e i * u i
  have ht : 0 < t := Nat.factorial_pos _
  have hd (i : ι) : 0 < d i := Nat.mul_pos hb (Nat.sub_pos_of_lt (hf i))
  have hu (i : ι) : d i * u i = t := by
    apply Nat.mul_div_cancel'
    apply Nat.dvd_factorial (hd i)
    exact Nat.mul_le_mul_left _ (Nat.sub_le _ _)
  have he (i : ι) : 0 < e i := Nat.sub_pos_of_lt (hlow i)
  have hup (i : ι) : 0 < u i := by
    by_contra! h
    have hz : u i = 0 := by omega
    have hm := hu i
    simp [hz] at hm
    omega
  have heq (i : ι) : e i + b*f i = a*N := Nat.sub_add_cancel (hlow i).le
  have hrange (i : ι) : 2*e i ≤ d i := by
    have hdN := Nat.sub_add_cancel (hf i).le
    have hn := Nat.mul_le_mul_right N hab
    have he' := heq i
    dsimp [d]
    nlinarith [congrArg (fun y => b*y) hdN]
  have hl (i : ι) : 0 < l i ∧ 2*l i ≤ t := by
    refine ⟨Nat.mul_pos (he i) (hup i), ?_⟩
    rw [← hu i]
    change 2*(e i*u i) ≤ d i*u i
    rw [← Nat.mul_assoc]
    exact Nat.mul_le_mul_right _ (hrange i)
  refine ⟨t, l, ht, hl, fun i => ?_⟩
  have hlt : l i ≤ t := by have := (hl i).2; omega
  have hde : b*l i*(N-f i) = e i*t := by
    conv_rhs => rw [← hu i]
    dsimp [d, l]
    ring
  have hdN := Nat.sub_add_cancel (hf i).le
  have hL := Nat.sub_add_cancel hlt
  calc
    b*(l i*N+(t-l i)*f i) = b*(l i*(N-f i) + t*f i) := by
      congr 1
      nlinarith [congrArg (fun x => l i*x) hdN, congrArg (fun x => x*f i) hL]
    _ = (e i + b*f i)*t := by nlinarith [hde]
    _ = a*t*N := by rw [heq i]; ring

private theorem disjoint_equal_groups {U : Type*} [Fintype U] [DecidableEq U] (k : ℕ)
    (h : 2*k ≤ Fintype.card U) :
    ∃ L R : Finset U, L.card = k ∧ R.card = k ∧ Disjoint L R := by
  obtain ⟨L, _, hL⟩ := exists_subset_card_eq (s := (univ : Finset U)) (n := k)
    (by rw [card_univ]; omega)
  have hr : k ≤ (univ \ L).card := by rw [card_sdiff_of_subset (subset_univ _), card_univ, hL]; omega
  obtain ⟨R, hR, hc⟩ := exists_subset_card_eq hr
  exact ⟨L, R, hL, hc, disjoint_left.mpr fun x hx hy => (mem_sdiff.mp (hR hy)).2 hx⟩

private theorem perm_two_points {U : Type*} [DecidableEq U] (u v x y : U)
    (huv : u ≠ v) (hxy : x ≠ y) : ∃ σ : Equiv.Perm U, σ u = x ∧ σ v = y := by
  let τ := Equiv.swap u x
  have hτ : τ u = x := Equiv.swap_apply_left u x
  have hv : τ v ≠ x := fun he => huv (τ.injective (hτ.trans he.symm))
  let μ := Equiv.swap (τ v) y
  refine ⟨τ.trans μ, ?_, ?_⟩
  · change μ (τ u) = x
    rw [hτ]
    exact Equiv.swap_apply_of_ne_of_ne hv.symm hxy
  · exact Equiv.swap_apply_left (τ v) y

/-- Permutation-indexed slots give incompatible distinct modes and balanced forcing
independently for every individual slot and every side of each twin pair. -/
theorem supply_balanced_masks {α : Type*} [Fintype α] [DecidableEq α] [Nonempty α]
    (t : ℕ) (l : α → ℕ) (hl : ∀ i, 0 < l i ∧ 2*l i ≤ t) :
    ∃ W : Fin t → Equiv.Perm (Fin t) → Finset (α × Bool),
      (∀ u σ x, ∃ b, (x,b) ∉ W u σ) ∧
      (∀ σ x b, (univ.filter fun u => (x,b) ∈ W u σ).card = l x) ∧
      (∀ u v : Fin t, u ≠ v → ∃ σ x, (x,false) ∈ W u σ ∧ (x,true) ∈ W v σ) := by
  classical
  choose L R hL hR hdis using fun x => disjoint_equal_groups (U := Fin t) (l x)
    (by simpa using (hl x).2)
  let W : Fin t → Equiv.Perm (Fin t) → Finset (α × Bool) := fun u σ =>
    univ.filter fun z => if z.2 then σ u ∈ R z.1 else σ u ∈ L z.1
  refine ⟨W, ?_, ?_, ?_⟩
  · intro u σ x
    by_cases h : σ u ∈ L x
    · exact ⟨true, by simpa [W] using (disjoint_left.mp (hdis x) h)⟩
    · exact ⟨false, by simpa [W] using h⟩
  · intro σ x side
    have hc (S : Finset (Fin t)) : (univ.filter fun u => σ u ∈ S).card = S.card := by
      have he : (univ.filter fun u => σ u ∈ S) = S.map σ.symm.toEmbedding := by
        ext u
        simp
      rw [he, card_map]
    cases side <;> simp [W, hc, hL, hR]
  · intro u v huv
    let x : α := Classical.choice inferInstance
    obtain ⟨xL, hxl⟩ := card_pos.mp (show 0 < (L x).card by rw [hL]; exact (hl x).1)
    obtain ⟨xR, hxr⟩ := card_pos.mp (show 0 < (R x).card by rw [hR]; exact (hl x).1)
    have hne : xL ≠ xR := fun he => disjoint_left.mp (hdis x) hxl (he ▸ hxr)
    obtain ⟨σ, hu, hv⟩ := perm_two_points u v xL xR huv hne
    exact ⟨σ, x, by simpa [W, hu] using hxl, by simpa [W, hv] using hxr⟩

#print axioms integer_mode_quotas
#print axioms supply_balanced_masks
end FranklCyclic
