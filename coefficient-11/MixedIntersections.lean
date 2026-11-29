import TenLocal

namespace MixedIntersections
open Finset ExactHalfTen

set_option maxRecDepth 40000
set_option maxHeartbeats 15000000

def emptyFlag (H : Fiber) : ℤ := ind (∅ ∈ H)
def extra (H : Fiber) : ℤ := ind (H.Nonempty ∧ ∅ ∉ H)
def marked (H : Fiber) (i : Fin 3) : ℤ := ind (∅ ∈ H ∧ ({i} : Trace) ∈ H)
def two (H : Fiber) (i : Fin 3) : ℤ := ind ((univ : Trace).erase i ∈ H)
def missing (H : Fiber) (i : Fin 3) : ℤ := ind (H.Nonempty ∧ ∅ ∉ H ∧ ({i} : Trace) ∉ H)
def both (H : Fiber) (i : Fin 3) : ℤ :=
  ind (∅ ∈ H ∧ ∀ j : Fin 3, j ≠ i → ({j} : Trace) ∈ H)

theorem trace_accounts : ∀ H : Fiber, (valid H ∨ H = ∅) →
    (∀ i, marked H i = -bias H i + two H i + missing H i) ∧
    (H.card : ℤ) = 2 * emptyFlag H + 4 * extra H + (∑ i, -bias H i) + 2 * ∑ i, two H i ∧
    (∀ i, both H i ≤ two H i) ∧
    5 * (if ∅ ∈ H then 0 else (H.card : ℤ)) ≤
      14 * extra H + 7 * ∑ i, (two H i - both H i) := by
  decide

open scoped FinsetFamily

theorem joins_of_filters {L : Type*} [SemilatticeSup L] [DecidableEq L]
    (A B : Finset L) (ha : ∀ ⦃x y⦄, x ∈ A → x ≤ y → y ∈ A)
    (hb : ∀ ⦃x y⦄, x ∈ B → x ≤ y → y ∈ B) : A ⊻ B = A ∩ B := by
  ext c
  constructor
  · intro hc
    obtain ⟨a, hA, b, hB, rfl⟩ := mem_sups.mp hc
    exact mem_inter.mpr ⟨ha hA le_sup_left, hb hB le_sup_right⟩
  · intro hc
    obtain ⟨hA, hB⟩ := mem_inter.mp hc
    exact mem_sups.mpr ⟨c, hA, c, hB, sup_idem _⟩

theorem meet_product {Y : Type*} [DecidableEq Y] (A B : Finset (Finset Y)) :
    A.card * B.card ≤ (A ⊼ B).card * (A ⊻ B).card :=
  Finset.le_card_infs_mul_card_sups A B

theorem distributive_product {L : Type*} [DistribLattice L] [DecidableEq L] (A B : Finset L) :
    A.card * B.card ≤ (A ⊼ B).card * (A ⊻ B).card :=
  Finset.le_card_infs_mul_card_sups A B

theorem filter_association {L : Type*} [DistribLattice L] [DecidableEq L] [Fintype L]
    (A B : Finset L) (ha : ∀ ⦃x y⦄, x ∈ A → x ≤ y → y ∈ A)
    (hb : ∀ ⦃x y⦄, x ∈ B → x ≤ y → y ∈ B) :
    A.card * B.card ≤ Fintype.card L * (A ∩ B).card := by
  have h := distributive_product A B
  rw [joins_of_filters A B ha hb] at h
  exact h.trans (Nat.mul_le_mul_right _ (Finset.card_le_univ _))

theorem atom_avoid_join {L : Type*} [DistribLattice L] [OrderBot L]
    {D A B : L} (hd : IsAtom D) (ha : ¬ D ≤ A) (hb : ¬ D ≤ B) : ¬ D ≤ A ⊔ B := by
  exact hd.not_le_iff_disjoint.mpr
    (disjoint_sup_right.mpr ⟨hd.not_le_iff_disjoint.mp ha, hd.not_le_iff_disjoint.mp hb⟩)

theorem recover_avoiding {L : Type*} [DistribLattice L] [OrderBot L]
    {D A K : L} (hd : IsAtom D) (hk : ¬ D ≤ K) (ha : A ≤ K) :
    (A ⊔ D) ⊓ K = A := by
  rw [inf_sup_right, inf_eq_left.mpr ha, disjoint_iff.mp (hd.not_le_iff_disjoint.mp hk), sup_bot_eq]

theorem nonpure_cost : ∀ H : Fiber, (valid H ∨ H = ∅) →
    8 * (if ∅ ∈ H then 0 else (H.card : ℤ)) ≤
      14 * extra H + 14 * ∑ i, (two H i - both H i) + 7 * ∑ i, missing H i := by
  decide

theorem linearized {u t l : ℤ} (ht : 0 < t)
    (h : (u + t)^2 ≤ l*t) : 6*u ≤ l+3*t ∧ 14*u ≤ l+35*t := by
  constructor
  · apply le_of_mul_le_mul_right (a := t) _ ht
    nlinarith [sq_nonneg (u-2*t)]
  · apply le_of_mul_le_mul_right (a := t) _ ht
    nlinarith [sq_nonneg (u-6*t)]

theorem holes {n b E l t M z : ℤ} (ht : 0 < t) (h : (n-2+t)^2 ≤ l*t)
    (he : E + 3*t ≤ 3*n+b-1) (hz : l ≤ E+z) (hm : M=10*n+2*b-12) :
    16*n-34 ≤ M+2*z ∧ (M ≤ 11*n → 3*t ≤ b+3 → 31*n-774 ≤ 6*z) := by
  obtain ⟨ha,hb⟩ := linearized ht h
  constructor
  · omega
  · intro hc hd
    omega

theorem closed_pure {n b m l t M W : ℤ} (ht : 0 < t) (h : (n-2+t)^2 ≤ l*t)
    (hl : l ≤ m) (he : 7*m+21*t+5*W ≤ 7*(3*n+b-1))
    (hw : n-4 ≤ W) (hm : M=10*n+2*b-12) : 122*n-278 ≤ 7*M := by
  obtain ⟨ha,_⟩ := linearized ht h
  omega

theorem defect {n b m l t M W R J : ℤ} (ht : 0 < t) (h : (n-2+t)^2 ≤ l*t)
    (hl : l ≤ m+J) (he : 7*m+21*t+5*W ≤ 7*(3*n+b-1))
    (hw : n-4 ≤ W+R) (hm : M=10*n+2*b-12) :
    122*n-278 ≤ 7*M+14*J+10*R := by
  obtain ⟨ha,_⟩ := linearized ht h
  omega

theorem distributive_deletions {n b m r t : ℤ} (ht : 0 < t)
    (hm : m+3*t ≤ 3*n+b-1) (hb : 2*b ≤ n+12) (htb : 3*t ≤ b+3)
    (hr : r ≤ m) (h : n-2+t-r > 0 → (n-2+t-r)^2 ≤ (m-r)*t) :
    11*n-108 ≤ 21*r := by
  have hh : 8*(n-2-r) ≤ m-r+8*t := by
    by_cases hp : n-2+t-r > 0
    · apply le_of_mul_le_mul_right (a := t) _ ht
      nlinarith [h hp, sq_nonneg (n-2-r-3*t)]
    · omega
  omega

theorem section_deficit {n M b W T Q k : ℤ} (hm : M = 10*n+2*b-12)
    (hc : 8*W ≤ 7*(b+5-T-Q)) (ht : 3 ≤ T) (hq : 1 ≤ Q)
    (hk : n-4-W ≤ 8*k) :
    (M ≤ 11*n → 9*n-162 ≤ 128*k) ∧ (k = 0 → 86*n-162 ≤ 7*M) := by
  constructor <;> intro h <;> omega

theorem fewer_than_half_the_independent_pairs {n t : ℤ} (hn : 40 ≤ n)
    (ht : 6*t ≤ n+18) : t*(7*n+10-6*t) < (n-2+t)^2 := by
  have h₁ : 0 ≤ (n+18-6*t)*(30*n+84-7*(6*t+n+18)) := mul_nonneg (by omega) (by omega)
  have h₂ : 0 ≤ (n-40)*(13*n+4) := mul_nonneg (by omega) (by omega)
  nlinarith

end MixedIntersections
