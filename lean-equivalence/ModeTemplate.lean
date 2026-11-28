import ModeAlphabet
import Preparing

namespace FranklCyclic
open Finset
universe u

structure ModeTemplate (α : Type u) (U : Type*) [Fintype α] [DecidableEq α]
    [Fintype U] [DecidableEq U] (a b : ℕ) where
  base : Finset (Finset α)
  masks : U → Finset (α × Bool)
  closed : Closed base
  empty : ∅ ∈ base
  full : univ ∈ base
  hasCoatoms : coatoms α ⊆ base
  twoModes : 2 ≤ Fintype.card U
  single : ∀ u x, ∃ side, (x,side) ∉ masks u
  conflict : ∀ u v, u ≠ v → ∃ x, (x,false) ∈ masks u ∧ (x,true) ∈ masks v
  model : ∀ y, b*(∑ u, freq (modeAlphabet base (masks u)) y) =
    a * Fintype.card U * base.card

private theorem coatom_in_power {α : Type*} [Fintype α] [DecidableEq α]
    (F : Finset (Finset α)) (k : ℕ) (hTop : univ ∈ F) (hC : coatoms α ⊆ F) :
    coatoms (Fin k × α) ⊆ powerFamily F k := by
  classical
  intro S hS
  obtain ⟨⟨j,x⟩, _, rfl⟩ := mem_image.mp hS
  let w : Fin k → Finset α := fun i => if i = j then coatom x else univ
  have hw : w ∈ repeatRows F k := by
    apply Fintype.mem_piFinset.mpr
    intro i
    by_cases hi : i = j
    · simpa [w, hi] using hC (mem_image.mpr ⟨x, mem_univ _, rfl⟩)
    · simpa [w, hi] using hTop
  refine mem_image.mpr ⟨w, hw, ?_⟩
  ext ⟨i,y⟩
  simp only [flattenRow, mem_filter, mem_univ, true_and, coatom, mem_erase, and_true]
  by_cases hi : i = j <;> simp [w, coatom, hi]

/-- Every strict subtarget family with all coatoms admits a balanced separated
system of masking modes on a finite power. -/
theorem make_mode_template {α : Type u} [Fintype α] [DecidableEq α] [Nonempty α]
    (F : Finset (Finset α)) (a b : ℕ) (hb : 0 < b) (hab : 2*a ≤ b)
    (hF : Closed F) (h0 : ∅ ∈ F) (htop : univ ∈ F) (hC : coatoms α ⊆ F)
    (hbound : ∀ x, b*freq F x < a*F.card) :
    ∃ (V : Type u) (_ : Fintype V) (_ : DecidableEq V) (_ : Nonempty V) (t : ℕ),
      Nonempty (ModeTemplate V (Fin t) a b) := by
  classical
  have hf (x : α) : freq F x < F.card := by
    have h := hbound x
    have hle : a ≤ b := by omega
    by_contra! hge
    exact (not_le_of_gt h) ((Nat.mul_le_mul_right _ hle).trans (Nat.mul_le_mul_left _ hge))
  obtain ⟨t, l, ht, hl, hq⟩ := integer_mode_quotas F.card a b (freq F) hb hab hf hbound
  obtain ⟨W, hW, hcard, hconf⟩ := supply_balanced_masks t l hl
  let k := Fintype.card (Equiv.Perm (Fin t)) - 1
  have heq : k+1 = Fintype.card (Equiv.Perm (Fin t)) := by
    have h : 0 < Fintype.card (Equiv.Perm (Fin t)) := Fintype.card_pos
    dsimp [k]
    omega
  let pos : Fin (k+1) ≃ Equiv.Perm (Fin t) := Fintype.equivOfCardEq (by simpa using heq)
  let V := Fin (k+1) × α
  let A := powerFamily F (k+1)
  let Mask : Fin t → Finset (V × Bool) := fun u =>
    univ.filter fun y => (y.1.2, y.2) ∈ W u (pos y.1.1)
  have hsingle (u : Fin t) (v : V) : ∃ s, (v,s) ∉ Mask u := by
    obtain ⟨s, hs⟩ := hW u (pos v.1) v.2
    exact ⟨s, by simpa [Mask] using hs⟩
  obtain ⟨hA0, hAt⟩ := powerFamily_has_bounds F (k+1) h0 htop
  have h2t : 2 ≤ t := by
    have hx := hl (Classical.choice (inferInstance : Nonempty α))
    omega
  refine ⟨V, inferInstance, inferInstance, inferInstance, t, ⟨{
    base := A
    masks := Mask
    closed := powerFamily_closed F _ hF
    empty := hA0
    full := hAt
    hasCoatoms := coatom_in_power F _ htop hC
    twoModes := by simpa using h2t
    single := hsingle
    conflict := ?_
    model := ?_
  }⟩⟩
  · intro u v huv
    obtain ⟨σ, x, hu, hv⟩ := hconf u v huv
    refine ⟨(pos.symm σ,x), ?_, ?_⟩ <;> simpa [Mask]
  · rintro ⟨⟨j,x⟩,s⟩
    rw [dominant_freq_sum A Mask hsingle]
    have hc : (univ.filter fun u => (((j,x),s) : V × Bool) ∈ Mask u).card = l x := by
      simpa [Mask] using hcard (pos j) x s
    dsimp only
    rw [hc, Fintype.card_fin, show A.card = F.card^(k+1) from powerFamily_card _ _,
      show freq A (j,x) = freq F x * F.card^k from powerFamily_freq _ _ _ _]
    calc
      _ = (b*(l x*F.card + (t-l x)*freq F x))*F.card^k := by ring
      _ = _ := by rw [hq]; ring

#print axioms make_mode_template
end FranklCyclic
