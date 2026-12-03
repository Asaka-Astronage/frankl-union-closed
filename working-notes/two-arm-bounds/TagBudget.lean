import Mathlib

/-!
Finite tag-score bounds. The families and the probability weights are unweighted
finite sets; all arithmetic is exact in ℚ.
-/
namespace TagBudget

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def bit (x : Finset ι) (i : ι) : ℚ := if i ∈ x then 1 else 0

def score (g h x : Finset ι) : ℚ :=
  (∑ i ∈ g, bit x i) / g.card + (∑ i ∈ h, bit x i) / h.card

def coat (i : ι) : Finset ι := ({i} : Finset ι)ᶜ

omit [Fintype ι] in
lemma score_of_contains {g h x : Finset ι} (hg : g.Nonempty) (hh : h.Nonempty)
    (hxg : g ⊆ x) (hxh : h ⊆ x) : score g h x = 2 := by
  have E (s : Finset ι) (hs : s ⊆ x) :
      (∑ i ∈ s, bit x i) = (s.card : ℚ) := by
    simp [bit, Finset.inter_eq_left.mpr hs]
  have g0 : (g.card : ℚ) ≠ 0 := by exact_mod_cast hg.card_ne_zero
  have h0 : (h.card : ℚ) ≠ 0 := by exact_mod_cast hh.card_ne_zero
  rw [score, E g hxg, E h hxh, div_self g0, div_self h0]
  norm_num

omit [Fintype ι] in
lemma score_of_pure {g h x : Finset ι} (hg : g.Nonempty)
    (hxg : g ⊆ x) (hxh : Disjoint h x) : score g h x = 1 := by
  have E : (∑ i ∈ g, bit x i) = (g.card : ℚ) := by simp [bit, Finset.inter_eq_left.mpr hxg]
  have Z : (∑ i ∈ h, bit x i) = 0 := by
    apply Finset.sum_eq_zero
    intro i hi
    simp [bit, Finset.disjoint_left.mp hxh hi]
  rw [score, E, Z, zero_div, add_zero, div_self]
  exact_mod_cast (Finset.card_ne_zero.mpr hg)

omit [Fintype ι] in
lemma score_comm (g h x : Finset ι) : score h g x = score g h x := by
  simp only [score, add_comm]

omit [Fintype ι] in
lemma score_sum_le {F : Finset (Finset ι)} {g h : Finset ι}
    (hg : g.Nonempty) (hh : h.Nonempty)
    (hgr : 2 * (∑ i ∈ g, ∑ x ∈ F, bit x i) ≤ (g.card : ℚ) * F.card)
    (hhr : 2 * (∑ i ∈ h, ∑ x ∈ F, bit x i) ≤ (h.card : ℚ) * F.card) :
    (∑ x ∈ F, score g h x) ≤ (F.card : ℚ) := by
  have step (s : Finset ι) (hs : s.Nonempty)
      (H : 2 * (∑ i ∈ s, ∑ x ∈ F, bit x i) ≤ (s.card : ℚ) * F.card) :
      (∑ x ∈ F, (∑ i ∈ s, bit x i) / s.card) ≤ (F.card : ℚ) / 2 := by
    rw [← Finset.sum_div, Finset.sum_comm, div_le_iff₀ (by exact_mod_cast hs.card_pos)]
    linarith
  simp only [score, Finset.sum_add_distrib]
  linarith [step g hg hgr, step h hh hhr]

lemma coat_injective : Function.Injective (coat (ι := ι)) := by
  intro i j e
  by_contra hij
  have hi : i ∈ coat j := by simp [coat, hij]
  rw [← e] at hi
  simp [coat] at hi

lemma coat_sum (s : Finset ι) (i : ι) :
    (∑ j ∈ s, bit (coat i) j) = if i ∈ s then (s.card : ℚ)-1 else s.card := by
  by_cases hi : i ∈ s
  · rw [ite_eq_left hi, ← Finset.sum_erase_add _ _ hi]
    have E : ∑ j ∈ s.erase i, bit (coat i) j = ((s.erase i).card : ℚ) := by
      apply Eq.trans (b := ∑ _j ∈ s.erase i, (1:ℚ))
      · apply Finset.sum_congr rfl
        intro j hj
        simp [bit, coat, (Finset.mem_erase.mp hj).1]
      · simp
    rw [E, Finset.card_erase_of_mem hi]
    have hs : 1 ≤ s.card := Finset.card_pos.mpr ⟨i,hi⟩
    simp [bit, coat, Nat.cast_sub hs]
  · rw [ite_eq_right hi]
    apply Eq.trans (b := ∑ _j ∈ s, (1:ℚ))
    · apply Finset.sum_congr rfl
      intro j hj
      have hji : j ≠ i := fun e => hi (e ▸ hj)
      simp [bit, coat, hji]
    · simp

lemma score_coat_left {g h : Finset ι} (hg : g.Nonempty) (hh : h.Nonempty)
    (hd : Disjoint g h) {i : ι} (hi : i ∈ g) :
    score g h (coat i) = 2 - 1/(g.card : ℚ) := by
  have gnc : (g.card : ℚ) ≠ 0 := by exact_mod_cast hg.card_ne_zero
  have hnc : (h.card : ℚ) ≠ 0 := by exact_mod_cast hh.card_ne_zero
  have hin : i ∉ h := Finset.disjoint_left.mp hd hi
  rw [score, coat_sum, coat_sum, ite_eq_left hi, ite_eq_right hin, div_self hnc]
  field_simp
  ring

lemma score_coat_sum {g h : Finset ι} (hg : g.Nonempty) (hh : h.Nonempty)
    (hd : Disjoint g h) :
    let K := (g ∪ h).image coat
    (∑ x ∈ K, score g h x) = 2 * (K.card : ℚ) - 2 := by
  dsimp only
  rw [Finset.sum_image (fun _ _ _ _ e => coat_injective e),
      Finset.card_image_of_injective _ coat_injective,
      Finset.sum_union hd, Finset.card_union_of_disjoint hd, Nat.cast_add]
  have sg : (∑ i ∈ g, score g h (coat i)) =
      g.card * (2-1/(g.card : ℚ)) := by
    rw [Finset.sum_congr rfl (fun _ hi => score_coat_left hg hh hd hi)]
    simp [mul_sub]
  have sh : (∑ i ∈ h, score g h (coat i)) =
      h.card * (2-1/(h.card : ℚ)) := by
    rw [Finset.sum_congr rfl (fun i hi => (score_comm g h (coat i)).symm.trans
      (score_coat_left hh hg hd.symm hi))]
    simp [mul_sub]
  rw [sg,sh]
  have gnc : (g.card : ℚ) ≠ 0 := by exact_mod_cast hg.card_ne_zero
  have hnc : (h.card : ℚ) ≠ 0 := by exact_mod_cast hh.card_ne_zero
  field_simp
  ring

theorem deficit_partition_signed {α : Type*} [DecidableEq α]
    (F T J K : Finset α) (s : α → ℚ) (d : ℚ)
    (hsub : T ∪ J ∪ K ⊆ F)
    (htj : Disjoint T J) (htk : Disjoint T K) (hjk : Disjoint J K)
    (gap : ℚ) (hs : ∑ x ∈ F, s x ≤ (F.card : ℚ) - gap)
    (hlo : ∀ x ∈ F, 1-d ≤ s x)
    (hT : ∀ x ∈ T, s x = 1) (hJ : ∀ x ∈ J, s x = 2)
    (hK : ∑ x ∈ K, s x = 2*(K.card : ℚ)-2) :
    gap + (1+d) * ((J.card : ℚ) + K.card) ≤ d * ((F.card : ℚ) - T.card) + 2 := by
  let f (x : α) := s x - (1-d)
  have sum_f (I : Finset α) : ∑ x ∈ I, f x =
       (∑ x ∈ I, s x) - I.card * (1-d) := by simp [f, Finset.sum_sub_distrib, mul_sub]
  have sub : (∑ x ∈ T ∪ J ∪ K, f x) ≤ ∑ x ∈ F, f x := by
    apply Finset.sum_le_sum_of_subset_of_nonneg hsub
    exact fun x hx _ => sub_nonneg.mpr (hlo x hx)
  have hu : Disjoint (T ∪ J) K := Finset.disjoint_union_left.mpr ⟨htk,hjk⟩
  have st : (∑ x ∈ T, s x) = (T.card : ℚ) := by
    rw [Finset.sum_congr rfl hT]
    simp
  have sj : (∑ x ∈ J, s x) = 2*(J.card : ℚ) := by
    rw [Finset.sum_congr rfl hJ]
    simp [mul_comm]
  rw [Finset.sum_union hu, Finset.sum_union htj, sum_f, sum_f, sum_f, sum_f, st, sj, hK] at sub
  linarith

def mixed (A B : Finset (Finset ι)) : Finset (Finset ι) :=
  A.biUnion (fun x => B.image (fun y => x ∪ y))

theorem tag_budget_signed
    (F A B : Finset (Finset ι)) (g h : Finset ι) (d : ℚ)
    (hg2 : 2 ≤ g.card) (hh2 : 2 ≤ h.card) (hd : Disjoint g h)
    (Ain : A ⊆ F) (Bin : B ⊆ F)
    (uc : ∀ x ∈ F, ∀ y ∈ F, x ∪ y ∈ F)
    (co : ∀ i ∈ g ∪ h, coat i ∈ F)
    (left : ∀ x ∈ A, g ⊆ x ∧ Disjoint h x)
    (right : ∀ x ∈ B, h ⊆ x ∧ Disjoint g x)
    (gap : ℚ) (gap_bound : ∑ x ∈ F, score g h x ≤ (F.card : ℚ) - gap)
    (lower : ∀ x ∈ F, 1-d ≤ score g h x) :
    gap + (1+d)*(((mixed A B).card : ℚ) + g.card + h.card)
      ≤ d*((F.card : ℚ) - A.card - B.card) + 2 := by
  have hg : g.Nonempty := Finset.card_pos.mp (by omega)
  have hh : h.Nonempty := Finset.card_pos.mp (by omega)
  have dd : Disjoint A B := by
    apply Finset.disjoint_left.mpr
    intro x ha hb
    obtain ⟨i,hi⟩ := hg
    exact Finset.disjoint_left.mp (right x hb).2 hi ((left x ha).1 hi)
  let T := A ∪ B
  let J := mixed A B
  let K := (g ∪ h).image coat
  let s := score g h
  have tin : T ⊆ F := Finset.union_subset Ain Bin
  have ti : ∀ x ∈ T, s x = 1 := by
    intro x hx
    rcases Finset.mem_union.mp hx with ha | hb
    · exact score_of_pure hg (left x ha).1 (left x ha).2
    · exact (score_comm g h x).symm.trans (score_of_pure hh (right x hb).1 (right x hb).2)
  have ji : ∀ z ∈ J, z ∈ F ∧ s z = 2 := by
    intro z hz
    obtain ⟨x,hx,himage⟩ := Finset.mem_biUnion.mp hz
    obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp himage
    exact ⟨uc x (Ain hx) y (Bin hy),
      score_of_contains hg hh ((left x hx).1.trans Finset.subset_union_left)
        ((right y hy).1.trans Finset.subset_union_right)⟩
  have step (w : ℚ) (hw : 2 ≤ w) : 1 < 2-1/w ∧ 2-1/w < 2 := by
    have hp : 0 < w := by linarith
    have p0 : 0 < 1/w := by positivity
    have p1 : 1/w < 1 := (div_lt_iff₀ hp).mpr (by linarith)
    constructor <;> linarith
  have ki : ∀ x ∈ K, x ∈ F ∧ 1 < s x ∧ s x < 2 := by
    intro x hx
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hx
    refine ⟨co i hi,?_⟩
    change 1 < score g h (coat i) ∧ score g h (coat i) < 2
    rcases Finset.mem_union.mp hi with hg' | hh'
    · rw [score_coat_left hg hh hd hg']
      exact step _ (by exact_mod_cast hg2)
    · rw [← score_comm g h, score_coat_left hh hg hd.symm hh']
      exact step _ (by exact_mod_cast hh2)
  have allin : T ∪ J ∪ K ⊆ F :=
    Finset.union_subset (Finset.union_subset tin (fun x hx => (ji x hx).1))
      (fun x hx => (ki x hx).1)
  have tj : Disjoint T J := by
    apply Finset.disjoint_left.mpr
    intro x tx jx
    linarith [ti x tx, (ji x jx).2]
  have tk : Disjoint T K := by
    apply Finset.disjoint_left.mpr
    intro x tx kx
    linarith [ti x tx, (ki x kx).2.1]
  have jk : Disjoint J K := by
    apply Finset.disjoint_left.mpr
    intro x jx kx
    linarith [(ji x jx).2, (ki x kx).2.2]
  have budget := deficit_partition_signed F T J K s d allin tj tk jk
    gap gap_bound lower ti (fun x hx => (ji x hx).2)
    (score_coat_sum hg hh hd)
  have kcard : K.card = g.card + h.card := by
    change ((g ∪ h).image coat).card = _
    rw [Finset.card_image_of_injective _ coat_injective, Finset.card_union_of_disjoint hd]
  have tcard : T.card = A.card + B.card := Finset.card_union_of_disjoint dd
  rw [kcard,tcard] at budget
  dsimp only [J] at budget
  push_cast at budget
  linarith

theorem tag_budget
    (F A B : Finset (Finset ι)) (g h : Finset ι) (d : ℚ)
    (hg2 : 2 ≤ g.card) (hh2 : 2 ≤ h.card) (hd : Disjoint g h)
    (Ain : A ⊆ F) (Bin : B ⊆ F)
    (uc : ∀ x ∈ F, ∀ y ∈ F, x ∪ y ∈ F)
    (co : ∀ i ∈ g ∪ h, coat i ∈ F)
    (left : ∀ x ∈ A, g ⊆ x ∧ Disjoint h x)
    (right : ∀ x ∈ B, h ⊆ x ∧ Disjoint g x)
    (reg_g : 2 * (∑ i ∈ g, ∑ x ∈ F, bit x i) ≤ (g.card : ℚ) * F.card)
    (reg_h : 2 * (∑ i ∈ h, ∑ x ∈ F, bit x i) ≤ (h.card : ℚ) * F.card)
    (lower : ∀ x ∈ F, 1-d ≤ score g h x) :
    (1+d)*(((mixed A B).card : ℚ) + g.card + h.card)
      ≤ d*((F.card : ℚ) - A.card - B.card) + 2 := by
  have hg : g.Nonempty := Finset.card_pos.mp (by omega)
  have hh : h.Nonempty := Finset.card_pos.mp (by omega)
  have gap_bound : ∑ x ∈ F, score g h x ≤ (F.card : ℚ) - 0 := by
    simpa using score_sum_le hg hh reg_g reg_h
  simpa using tag_budget_signed F A B g h d hg2 hh2 hd Ain Bin uc co left right
    0 gap_bound lower

end TagBudget

namespace PairStatistic

/-- The excess of the 00 fibre over the 11 fibre counts the total degree deficit. -/
theorem diagonal_counts {α : Type*} [DecidableEq α] (F : Finset α)
    (p q : α → Prop) [DecidablePred p] [DecidablePred q] :
    ((F.filter (fun x => ¬p x ∧ ¬q x)).card : ℤ) - (F.filter (fun x => p x ∧ q x)).card =
      (F.card : ℤ) - (F.filter p).card - (F.filter q).card := by
  classical
  have eqn (x : α) :
      (if ¬p x ∧ ¬q x then (1:ℤ) else 0) - (if p x ∧ q x then 1 else 0)
       = 1 - (if p x then 1 else 0) - (if q x then 1 else 0) := by
    by_cases h : p x <;> by_cases k : q x <;> simp [h,k]
  have aux := Finset.sum_congr (s₁ := F) rfl (fun i _ => eqn i)
  simpa [Finset.sum_sub_distrib, Finset.sum_boole] using aux

/-- Exact polynomial Markov bound before optimizing the rational tilt.
Here p and q are the numbers of one- and zero-letters. -/
theorem binomial_tail (n k : ℕ) (p q z : ℚ) (hp : 0 ≤ p) (hq : 0 ≤ q) (hz : 1 ≤ z) :
    (∑ j ∈ (Finset.range (n+1)).filter (fun j => k ≤ j),
      p^j * q^(n-j) * n.choose j) * z^k ≤ (p*z+q)^n := by
  classical
  rw [Finset.sum_mul,add_pow]
  calc
    _ ≤ ∑ j ∈ (Finset.range (n+1)).filter (fun j => k ≤ j),
            ((p*z)^j*q^(n-j)*n.choose j) := by
      apply Finset.sum_le_sum
      intro j hj
      have hjk := (Finset.mem_filter.mp hj).2
      have mono : z^k ≤ z^j := pow_le_pow_right₀ hz hjk
      have nn : 0 ≤ p^j * q^(n-j) * n.choose j := by positivity
      simpa only [mul_pow] using
        (mul_le_mul_of_nonneg_left mono nn).trans_eq (by ring)
    _ ≤ _ := by
      apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
      intro j _ _
      positivity

end PairStatistic

namespace PairStatistic

/-- Strict separation of the two-parent exponent and the three-letter
upper bounds in the four-fibre construction. -/
theorem four_cell_gaps (d e : ℚ) (hd : 0 < d) (hq : d ≤ 1/4)
    (he : 0 < e) (hsmall : e < 1/2 - d) :
    let x := 1-d-e
    let y := d+e
    x^2+y^2-2*d^2 < 1-2*d ∧
    x^3+y^3-d^3 < 1-2*d ∧
    x*y-d^3 < 2*x*y-2*d^2 := by
  dsimp
  have hprod : 0 < e*(1-2*d-e) := mul_pos he (by linarith)
  have hgap : 0 < d*(1-3*d+d^2) :=
    mul_pos hd (by nlinarith [sq_nonneg d])
  constructor
  · nlinarith
  constructor <;> nlinarith

/-- In the limiting code the excess of the large-cell probability over the
mixed probability is the square of the off-diagonal fraction. -/
theorem four_cell_limit (r : ℚ) :
    (1-r)-(2*(1-r/2)*(r/2)-2*(r/2)^2) = (1-r)^2 := by ring

end PairStatistic

namespace PairStatistic

/-- Probability that the bitwise union of two letters is off the diagonal;
the unused letter has pattern 11. -/
def off (d a b d' a' b' : ℚ) : ℚ :=
  (d+a)*(d'+a')+(d+b)*(d'+b')-2*d*d'

theorem four_cell_optimal (d a b d' a' b' r : ℚ)
    (hd : d + d' = r) (ha : a+a' = 1-r) (hb : b+b' = 1-r)
    (left : off d a b d a b ≤ a+b)
    (right : off d' a' b' d' a' b' ≤ a'+b') :
    r*(1-r) ≤ off d a b d' a' b' := by
  have sumid : off d a b d a b + 2*off d a b d' a' b' +
      off d' a' b' d' a' b' =
      ((d+d')+(a+a'))^2+((d+d')+(b+b'))^2-2*(d+d')^2 := by
    unfold off
    ring
  rw [hd,ha,hb] at sumid
  nlinarith only [left, right, sumid, ha, hb]

end PairStatistic
