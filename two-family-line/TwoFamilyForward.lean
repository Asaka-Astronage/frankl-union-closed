import ProductTemplate
import TwoFamilyLine

/-!
# Forward implication of the two-family line inequality (equal sizes)

A strict violation `2 (p_A(x) + p_B(x)) + R < 3` for every point `x`, by two
union-closed families of equal size `s ≥ 2`, is turned into a genuine finite
union-closed family in which every point lies in strictly fewer than half of
the members.  Positions are the permutations of `n = 2c + j` labels; a label
is sent to one of `c` slots of colour `A`, `c` slots of colour `B`, or `j`
neutral slots, so all counts are exact sampling without replacement.
-/

open Finset

namespace TwoFamilyForward

open Nat in
/-! ## Sampling without replacement -/
section Counting
variable {α : Type*} [Fintype α] [DecidableEq α]

/-- Restriction of a permutation to the labels of `S`. -/
def restrict (S : Finset α) (σ : Equiv.Perm α) : {i // i ∈ S} ↪ α :=
  (Function.Embedding.subtype _).trans σ.toEmbedding

theorem exists_perm_restrict (S : Finset α) (e : {i // i ∈ S} ↪ α) :
    ∃ g : Equiv.Perm α, restrict S g = e := by
  classical
  let e' : {i // i ∈ S} ≃ {x // x ∈ Set.range e} := e.toEquivRange
  refine ⟨e'.extendSubtype, ?_⟩
  ext ⟨i, hi⟩
  have := Equiv.extendSubtype_apply_of_mem e' i hi
  simpa [restrict, e'] using this

theorem card_fixing (S : Finset α) :
    (univ.filter fun τ : Equiv.Perm α => ∀ a ∈ S, τ a = a).card
      = Nat.factorial (Fintype.card α - S.card) := by
  classical
  rw [← Fintype.card_subtype]
  have e := Equiv.Perm.subtypeEquivSubtypePerm (fun a : α => a ∉ S)
  have h : Fintype.card {τ : Equiv.Perm α // ∀ a ∈ S, τ a = a}
      = Fintype.card (Equiv.Perm {a // a ∉ S}) := by
    apply Fintype.card_congr
    exact (Equiv.subtypeEquivRight (by intro τ; simp)).trans e.symm
  rw [h, Fintype.card_perm, Fintype.card_subtype_compl, Fintype.card_coe]

theorem card_embedding_into (S T : Finset α) :
    (univ.filter fun e : {i // i ∈ S} ↪ α => ∀ i, e i ∈ T).card
      = T.card.descFactorial S.card := by
  classical
  rw [← Fintype.card_subtype]
  have h : Fintype.card {e : {i // i ∈ S} ↪ α // ∀ i, e i ∈ T}
      = Fintype.card ({i // i ∈ S} ↪ {x // x ∈ T}) := by
    apply Fintype.card_congr
    refine ⟨fun e => ⟨fun i => ⟨e.1 i, e.2 i⟩, fun i k h => e.1.injective (by simpa using h)⟩,
      fun f => ⟨f.trans (Function.Embedding.subtype _), fun i => (f i).2⟩, ?_, ?_⟩
    · intro e; ext i; rfl
    · intro f; ext i; rfl
  rw [h, Fintype.card_embedding_eq, Fintype.card_coe, Fintype.card_coe]

/-- The number of permutations sending all labels of `S` into the bucket `T`. -/
theorem card_perm_maps (S T : Finset α) :
    (univ.filter fun σ : Equiv.Perm α => ∀ i ∈ S, σ i ∈ T).card
      = T.card.descFactorial S.card * Nat.factorial (Fintype.card α - S.card) := by
  classical
  let P : ({i // i ∈ S} ↪ α) → Prop := fun e => ∀ i, e i ∈ T
  have h1 : (univ.filter fun σ : Equiv.Perm α => ∀ i ∈ S, σ i ∈ T)
      = univ.filter fun σ => P (restrict S σ) := by
    ext σ; simp [P, restrict]
  rw [h1, card_eq_sum_card_fiberwise (f := restrict S) (t := univ.filter P)
    (by intro σ hσ; simpa using hσ)]
  have hf : ∀ e ∈ univ.filter P,
      ((univ.filter fun σ => P (restrict S σ)).filter fun σ => restrict S σ = e).card
        = Nat.factorial (Fintype.card α - S.card) := by
    intro e he
    have hPe : P e := (mem_filter.mp he).2
    obtain ⟨g, hg⟩ := exists_perm_restrict S e
    rw [← card_fixing S]
    have key : ∀ τ : Equiv.Perm α, restrict S (g * τ) = e ↔ ∀ a ∈ S, τ a = a := by
      intro τ
      constructor
      · intro h a ha
        have h2 := congrArg (fun f => f ⟨a, ha⟩) (h.trans hg.symm)
        simpa [restrict] using h2
      · intro h
        rw [← hg]
        ext ⟨a, ha⟩
        simp [restrict, h a ha]
    refine card_bij' (fun σ _ => g⁻¹ * σ) (fun τ _ => g * τ) ?_ ?_ ?_ ?_
    · intro σ hσ
      have hσ' : restrict S σ = e := (mem_filter.mp hσ).2
      refine mem_filter.mpr ⟨mem_univ _, (key _).mp ?_⟩
      simpa using hσ'
    · intro τ hτ
      have hτ' := (key τ).mpr (mem_filter.mp hτ).2
      exact mem_filter.mpr ⟨mem_filter.mpr ⟨mem_univ _, by rw [hτ']; exact hPe⟩, hτ'⟩
    · intro σ _; simp
    · intro τ _; simp
  rw [sum_congr rfl hf, sum_const, smul_eq_mul, card_embedding_into]

end Counting

/-! ## Falling factorial arithmetic -/
section Numerics

theorem desc_cast (b k : ℕ) :
    ((b.descFactorial (k+1) : ℕ) : ℝ) = ((b : ℝ) - k) * (b.descFactorial k : ℕ) := by
  rw [Nat.descFactorial_succ]
  by_cases h : k ≤ b
  · push_cast [Nat.cast_sub h]; ring
  · have : b.descFactorial k = 0 := Nat.descFactorial_eq_zero_iff_lt.mpr (by omega)
    simp [this]

theorem desc_one (b : ℕ) : ((b.descFactorial 1 : ℕ) : ℝ) = b := by simp

theorem desc_two (b : ℕ) : ((b.descFactorial 2 : ℕ) : ℝ) = ((b : ℝ) - 1) * b := by
  rw [desc_cast, desc_one]; norm_num

/-- The small bucket loses at least the first-step ratio against the large one. -/
theorem desc_ratio (c j : ℕ) : ∀ k, 1 ≤ k →
    (c+j) * j.descFactorial k ≤ j * (c+j).descFactorial k := by
  intro k hk
  induction k, hk using Nat.le_induction with
  | base => simp [Nat.mul_comm]
  | succ m _ ih =>
    rw [Nat.descFactorial_succ, Nat.descFactorial_succ]
    calc (c+j) * ((j-m) * j.descFactorial m)
        = (j-m) * ((c+j) * j.descFactorial m) := by ring
      _ ≤ (c+j-m) * (j * (c+j).descFactorial m) :=
          Nat.mul_le_mul (by omega) ih
      _ = _ := by ring

/-- Branch `R < 1`: the exact mixed exponent is strictly below the pure one. -/
theorem small_key (c j n : ℕ) (hn : n = c + (c + j)) (R : ℝ) (hR : R < 1)
    (hc : 0 < c) (hmargin : (2 - R) * j < (1 - R) * (c + j)) :
    ∀ k, 2 ≤ k → k ≤ n →
      (n : ℝ) * (R * (n.descFactorial k : ℕ) + 2 * (1 - R) * ((c+j).descFactorial k : ℕ)
        - (2 - R) * (j.descFactorial k : ℕ)) < 2 * c * (n.descFactorial k : ℕ) := by
  have hnR : (n : ℝ) = 2 * c + j := by rw [hn]; push_cast; ring
  have hcR : (0 : ℝ) < c := by exact_mod_cast hc
  have hjR : (0 : ℝ) ≤ j := by positivity
  have hnpos : (0 : ℝ) < n := by rw [hnR]; positivity
  intro k hk
  induction k, hk using Nat.le_induction with
  | base =>
    intro _
    rw [desc_two, desc_two, desc_two]
    have hcj : (((c + j : ℕ) : ℝ)) = c + j := by push_cast; ring
    rw [hcj]
    have : (2 : ℝ) * c * (((n : ℝ) - 1) * n) - n * (R * (((n : ℝ) - 1) * n)
        + 2 * (1 - R) * (((c : ℝ) + j - 1) * (c + j)) - (2 - R) * (((j : ℝ) - 1) * j))
        = 2 * c * n * ((1 - R) * (c + j) - (2 - R) * j) := by
      rw [hnR]; ring
    have hpos : 0 < 2 * (c : ℝ) * n * ((1 - R) * (c + j) - (2 - R) * j) := by
      have : 0 < (1 - R) * ((c : ℝ) + j) - (2 - R) * j := by linarith
      positivity
    linarith
  | succ m hm ih =>
    intro hle
    have ih' := ih (by omega)
    have hmn : (0 : ℝ) < (n : ℝ) - m := by
      have : (m : ℝ) + 1 ≤ n := by exact_mod_cast hle
      linarith
    have hratio : (((c : ℝ) + j)) * (j.descFactorial m : ℕ)
        ≤ j * ((c+j).descFactorial m : ℕ) := by
      exact_mod_cast desc_ratio c j m (by omega)
    have hgv : (0 : ℝ) ≤ ((c+j).descFactorial m : ℕ) := by positivity
    have hgj : (0 : ℝ) ≤ (j.descFactorial m : ℕ) := by positivity
    -- `W_m ≥ 0`
    have hW : 0 ≤ (1 - R) * ((c+j).descFactorial m : ℕ) - (2 - R) * (j.descFactorial m : ℕ) := by
      have h1 : 0 ≤ ((1 - R) * ((c : ℝ) + j) - (2 - R) * j) * ((c+j).descFactorial m : ℕ) :=
        mul_nonneg (by linarith) hgv
      have h2 : 0 ≤ (2 - R) * (j * ((c+j).descFactorial m : ℕ)
          - ((c : ℝ) + j) * (j.descFactorial m : ℕ)) :=
        mul_nonneg (by linarith) (by linarith)
      have h3 : 0 ≤ ((c : ℝ) + j) * ((1 - R) * ((c+j).descFactorial m : ℕ)
          - (2 - R) * (j.descFactorial m : ℕ)) := by nlinarith
      have hcj : (0 : ℝ) < (c : ℝ) + j := by linarith
      exact nonneg_of_mul_nonneg_right h3 hcj
    rw [desc_cast n m, desc_cast (c+j) m, desc_cast j m]
    have hcj : (((c + j : ℕ) : ℝ)) = c + j := by push_cast; ring
    rw [hcj]
    have hstep : (2 : ℝ) * c * (((n : ℝ) - m) * (n.descFactorial m : ℕ))
        - n * (R * (((n : ℝ) - m) * (n.descFactorial m : ℕ))
          + 2 * (1 - R) * (((c : ℝ) + j - m) * ((c+j).descFactorial m : ℕ))
          - (2 - R) * (((j : ℝ) - m) * (j.descFactorial m : ℕ)))
        = ((n : ℝ) - m) * (2 * c * (n.descFactorial m : ℕ)
            - n * (R * (n.descFactorial m : ℕ) + 2 * (1 - R) * ((c+j).descFactorial m : ℕ)
              - (2 - R) * (j.descFactorial m : ℕ)))
          + 2 * c * n * ((1 - R) * ((c+j).descFactorial m : ℕ)
              - (2 - R) * (j.descFactorial m : ℕ)) := by
      rw [hnR]; ring
    have hA : 0 < ((n : ℝ) - m) * (2 * c * (n.descFactorial m : ℕ)
            - n * (R * (n.descFactorial m : ℕ) + 2 * (1 - R) * ((c+j).descFactorial m : ℕ)
              - (2 - R) * (j.descFactorial m : ℕ))) :=
      mul_pos hmn (by linarith)
    have hB : 0 ≤ 2 * (c : ℝ) * n * ((1 - R) * ((c+j).descFactorial m : ℕ)
              - (2 - R) * (j.descFactorial m : ℕ)) :=
      mul_nonneg (by positivity) hW
    linarith

/-- Monotone comparison of falling factorials once two steps have been taken. -/
theorem desc_dominate (w N : ℕ) (hwN : w ≤ N) (R : ℝ) (hR : 0 ≤ R)
    (hbase : R * (((w : ℝ) - 1) * w) < ((N : ℝ) - 1) * N) :
    ∀ m, 2 ≤ m → m ≤ N → R * (w.descFactorial m : ℕ) < (N.descFactorial m : ℕ) := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => intro _; rw [desc_two, desc_two]; exact hbase
  | succ m hm ih =>
    intro hle
    have ih' := ih (by omega)
    rw [Nat.descFactorial_succ, Nat.descFactorial_succ]
    push_cast
    have h1 : ((w - m : ℕ) : ℝ) ≤ ((N - m : ℕ) : ℝ) := by exact_mod_cast (by omega : w - m ≤ N - m)
    have h2 : (0 : ℝ) < ((N - m : ℕ) : ℝ) := by exact_mod_cast (by omega : 0 < N - m)
    have h3 : (0 : ℝ) ≤ ((w - m : ℕ) : ℝ) := by positivity
    have h4 : (0 : ℝ) ≤ R * (w.descFactorial m : ℕ) := by positivity
    calc R * (((w - m : ℕ) : ℝ) * (w.descFactorial m : ℕ))
        = ((w - m : ℕ) : ℝ) * (R * (w.descFactorial m : ℕ)) := by ring
      _ ≤ ((N - m : ℕ) : ℝ) * (R * (w.descFactorial m : ℕ)) :=
          mul_le_mul_of_nonneg_right h1 h4
      _ < ((N - m : ℕ) : ℝ) * (N.descFactorial m : ℕ) := mul_lt_mul_of_pos_left ih' h2

/-- Branch `R ≥ 1`: the exact mixed exponent is strictly below the pure one. -/
theorem large_key (c j n : ℕ) (hn : n = c + (c + j)) (R : ℝ) (hR : 1 ≤ R)
    (hc : 0 < c) (hmargin : (c : ℝ) * (1 + R) < n) :
    ∀ k, 2 ≤ k → k ≤ n →
      (n : ℝ) * (R * ((c+c).descFactorial k : ℕ) + 2 * (1 - R) * (c.descFactorial k : ℕ))
        < 2 * c * (n.descFactorial k : ℕ) := by
  have hcR : (1 : ℝ) ≤ c := by exact_mod_cast hc
  have hnpos : (0 : ℝ) < n := by nlinarith
  have hcc : (((c + c : ℕ) : ℝ)) = 2 * c := by push_cast; ring
  intro k hk hkn
  rcases Nat.lt_or_ge k 3 with hk3 | hk3
  · obtain rfl : k = 2 := by omega
    rw [desc_two, desc_two, desc_two, hcc]
    have : (2 : ℝ) * c * (((n : ℝ) - 1) * n) - n * (R * ((2 * (c : ℝ) - 1) * (2 * c))
        + 2 * (1 - R) * (((c : ℝ) - 1) * c)) = 2 * c * n * (n - c * (1 + R)) := by ring
    have hpos : 0 < 2 * (c : ℝ) * n * (n - c * (1 + R)) := by
      have : (0 : ℝ) < n - c * (1 + R) := by linarith
      positivity
    linarith
  · -- three or more labels: discard the one-colour term
    obtain ⟨c', rfl⟩ : ∃ c', c = c' + 1 := ⟨c - 1, by omega⟩
    obtain ⟨N, rfl⟩ : ∃ N, n = N + 1 := ⟨n - 1, by omega⟩
    obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
    have hw : c' + 1 + (c' + 1) = (2 * c' + 1) + 1 := by ring
    rw [hw, Nat.succ_descFactorial_succ (2 * c' + 1) m, Nat.succ_descFactorial_succ N m]
    have hNR : ((N + 1 : ℕ) : ℝ) = N + 1 := by push_cast; ring
    have hc'R : ((c' + 1 : ℕ) : ℝ) = c' + 1 := by push_cast; ring
    rw [hNR, hc'R] at hmargin
    have hNnat : 2 * c' + 2 ≤ N := by
      have h : (2 : ℝ) * c' + 2 < N + 1 := by
        have hc0 : (0 : ℝ) ≤ c' := by positivity
        nlinarith
      have h' : 2 * c' + 2 < N + 1 := by exact_mod_cast h
      omega
    have hNge : (2 : ℝ) * c' + 2 ≤ N := by exact_mod_cast hNnat
    have hbase : R * (((((2 * c' + 1 : ℕ)) : ℝ) - 1) * ((2 * c' + 1 : ℕ) : ℝ))
        < ((N : ℝ) - 1) * N := by
      push_cast
      have hc0 : (0 : ℝ) ≤ c' := by positivity
      -- `(c'+1) R ≤ N - c'` and the polynomial comparison
      have hRc : ((c' : ℝ) + 1) * R < N - c' := by linarith
      have hprod : 0 ≤ (2 * (c' : ℝ)) * (2 * c' + 1) := by positivity
      have h1 : ((c' : ℝ) + 1) * R * ((2 * c') * (2 * c' + 1))
          ≤ (N - c') * ((2 * c') * (2 * c' + 1)) :=
        mul_le_mul_of_nonneg_right hRc.le hprod
      have h2 : ((N : ℝ) - c') * ((2 * c') * (2 * c' + 1))
          < (c' + 1) * ((N - 1) * N) := by
        have he : (0 : ℝ) ≤ N - (2 * c' + 2) := by linarith
        nlinarith [mul_nonneg he he, mul_nonneg hc0 he, mul_nonneg hc0 (mul_nonneg he he),
          mul_nonneg hc0 hc0]
      have h3 : ((c' : ℝ) + 1) * (R * ((2 * c' + 1 - 1) * (2 * c' + 1)))
          < (c' + 1) * ((N - 1) * N) := by
        calc ((c' : ℝ) + 1) * (R * ((2 * c' + 1 - 1) * (2 * c' + 1)))
            = (c' + 1) * R * ((2 * c') * (2 * c' + 1)) := by ring
          _ ≤ _ := h1
          _ < _ := h2
      exact lt_of_mul_lt_mul_left h3 (by positivity)
    have hwN : 2 * c' + 1 ≤ N := by omega
    have hm2 : 2 ≤ m := by omega
    have hmN : m ≤ N := by omega
    have hdom := desc_dominate (2 * c' + 1) N hwN R (by linarith) hbase m hm2 hmN
    have hdrop : 2 * (1 - R) * (((c' + 1).descFactorial (m + 1) : ℕ) : ℝ) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (by linarith) (by positivity)
    push_cast at hdom hdrop ⊢
    have hNp : (0 : ℝ) < (N : ℝ) + 1 := by positivity
    have hcp : (0 : ℝ) < 2 * ((c' : ℝ) + 1) := by positivity
    have hmul := mul_lt_mul_of_pos_left hdom (mul_pos hNp hcp)
    have h5 := mul_nonneg hNp.le (neg_nonneg.mpr hdrop)
    linarith

end Numerics

/-! ## Slots, roles and tiles -/
section Construction
universe u
variable {X : Type u} [DecidableEq X]
open TwoFamilyLine (Family crossUnion mem_crossUnion)

/-- Colour `A`, colour `B`, or neutral. -/
inductive Role | a | b | n
  deriving DecidableEq

/-- `c` slots of colour `A`, `c` slots of colour `B`, `j` neutral slots.  The same
type serves as the set of labels; a position is a permutation of it. -/
abbrev Slot (c j : ℕ) := Fin c ⊕ (Fin c ⊕ Fin j)

def role {c j : ℕ} : Slot c j → Role
  | .inl _ => .a
  | .inr (.inl _) => .b
  | .inr (.inr _) => .n

def bucket (c j : ℕ) (P : Role → Prop) [DecidablePred P] : Finset (Slot c j) :=
  univ.filter fun m => P (role m)

theorem card_bucket (c j : ℕ) (P : Role → Prop) [DecidablePred P] :
    (bucket c j P).card
      = (if P .a then c else 0) + ((if P .b then c else 0) + (if P .n then j else 0)) := by
  unfold bucket
  rw [Finset.card_filter, Fintype.sum_sum_type, Fintype.sum_sum_type]
  by_cases ha : P .a <;> by_cases hb : P .b <;> by_cases hn : P .n <;> simp [role, ha, hb, hn]

theorem cnt_eq (c j : ℕ) (P : Role → Prop) [DecidablePred P] (S : Finset (Slot c j)) :
    (univ.filter fun σ : Equiv.Perm (Slot c j) => ∀ i ∈ S, P (role (σ i))).card
      = (bucket c j P).card.descFactorial S.card * Nat.factorial (c + (c + j) - S.card) := by
  have h := card_perm_maps S (bucket c j P)
  simpa [bucket] using h

/-- Some label of `S` receives the role `r` at the position `σ`. -/
def hasR {c j : ℕ} (r : Role) (S : Finset (Slot c j)) (σ : Equiv.Perm (Slot c j)) : Prop :=
  ∃ i ∈ S, role (σ i) = r

instance {c j : ℕ} (r : Role) (S : Finset (Slot c j)) (σ : Equiv.Perm (Slot c j)) :
    Decidable (hasR r S σ) := by unfold hasR; infer_instance

theorem hasR_union {c j : ℕ} (r : Role) (S T : Finset (Slot c j)) (σ : Equiv.Perm (Slot c j)) :
    hasR r (S ∪ T) σ ↔ hasR r S σ ∨ hasR r T σ := by
  simp only [hasR, mem_union]
  constructor
  · rintro ⟨i, hi | hi, h⟩
    · exact Or.inl ⟨i, hi, h⟩
    · exact Or.inr ⟨i, hi, h⟩
  · rintro (⟨i, hi, h⟩ | ⟨i, hi, h⟩)
    · exact ⟨i, Or.inl hi, h⟩
    · exact ⟨i, Or.inr hi, h⟩

section Joins
variable {A B : Family X}

theorem d_ab {U V : Finset X} (hU : U ∈ A) (hV : V ∈ B) : U ∪ V ∈ crossUnion A B :=
  mem_crossUnion.mpr ⟨U, hU, V, hV, rfl⟩

theorem d_ba {U V : Finset X} (hU : U ∈ B) (hV : V ∈ A) : U ∪ V ∈ crossUnion A B :=
  mem_crossUnion.mpr ⟨V, hV, U, hU, union_comm _ _⟩

theorem d_ad (hA : TwoFamilyLine.Closed A) {U V : Finset X} (hU : U ∈ A)
    (hV : V ∈ crossUnion A B) : U ∪ V ∈ crossUnion A B := by
  obtain ⟨P, hP, Q, hQ, rfl⟩ := mem_crossUnion.mp hV
  exact mem_crossUnion.mpr ⟨U ∪ P, hA hU hP, Q, hQ, by rw [union_assoc]⟩

theorem d_bd (hB : TwoFamilyLine.Closed B) {U V : Finset X} (hU : U ∈ B)
    (hV : V ∈ crossUnion A B) : U ∪ V ∈ crossUnion A B := by
  obtain ⟨P, hP, Q, hQ, rfl⟩ := mem_crossUnion.mp hV
  exact mem_crossUnion.mpr ⟨P, hP, U ∪ Q, hB hU hQ, by
    rw [← union_assoc, ← union_assoc, union_comm P U]⟩

theorem d_da (hA : TwoFamilyLine.Closed A) {U V : Finset X} (hU : U ∈ crossUnion A B)
    (hV : V ∈ A) : U ∪ V ∈ crossUnion A B := by
  rw [union_comm]; exact d_ad hA hV hU

theorem d_db (hB : TwoFamilyLine.Closed B) {U V : Finset X} (hU : U ∈ crossUnion A B)
    (hV : V ∈ B) : U ∪ V ∈ crossUnion A B := by
  rw [union_comm]; exact d_bd hB hV hU

theorem d_dd (hA : TwoFamilyLine.Closed A) (hB : TwoFamilyLine.Closed B) {U V : Finset X}
    (hU : U ∈ crossUnion A B) (hV : V ∈ crossUnion A B) : U ∪ V ∈ crossUnion A B := by
  obtain ⟨P, hP, Q, hQ, rfl⟩ := mem_crossUnion.mp hU
  rw [union_assoc]
  exact d_ad hA hP (d_bd hB hQ hV)

variable [Fintype X]

/-- The family placed at one position, from the roles that occur there:
neutral (only in the branch with a full neutral row), colour `A`, colour `B`. -/
def tile (A B : Family X) : Bool → Bool → Bool → Family X
  | true, _, _ => {univ}
  | false, true, true => crossUnion A B
  | false, true, false => A
  | false, false, true => B
  | false, false, false => {∅}

theorem tile_join (hA : TwoFamilyLine.Closed A) (hB : TwoFamilyLine.Closed B)
    (n a b n' a' b' : Bool) {U V : Finset X}
    (hU : U ∈ tile A B n a b) (hV : V ∈ tile A B n' a' b') :
    U ∪ V ∈ tile A B (n || n') (a || a') (b || b') := by
  cases n <;> cases a <;> cases b <;> cases n' <;> cases a' <;> cases b' <;>
    simp only [tile, Bool.or_true, Bool.or_false, Bool.or_self, mem_singleton] at hU hV ⊢ <;>
    first
    | (subst hU; simp; done)
    | (subst hV; simp; done)
    | (subst hU; simpa using hV)
    | (subst hV; simpa using hU)
    | exact hA hU hV
    | exact hB hU hV
    | exact d_ab hU hV
    | exact d_ba hU hV
    | exact d_ad hA hU hV
    | exact d_bd hB hU hV
    | exact d_da hA hU hV
    | exact d_db hB hU hV
    | exact d_dd hA hB hU hV

theorem card_tile {s d : ℕ} (hsA : A.card = s) (hsB : B.card = s)
    (hd : (crossUnion A B).card = d) (n a b : Bool) :
    (tile A B n a b).card
      = if n then 1 else if a then (if b then d else s) else (if b then s else 1) := by
  cases n <;> cases a <;> cases b <;> simp [tile, hsA, hsB, hd]

end Joins

variable [Fintype X]

/-- The family at position `σ` for the set `S` of labels.  With `big = false` the
neutral row is `∅`; with `big = true` it is the whole ground set. -/
def fam (big : Bool) (A B : Family X) {c j : ℕ} (S : Finset (Slot c j))
    (σ : Equiv.Perm (Slot c j)) : Family X :=
  tile A B (big && decide (hasR .n S σ)) (decide (hasR .a S σ)) (decide (hasR .b S σ))

variable {A B : Family X} {c j : ℕ}

theorem fam_join (big : Bool) (hA : TwoFamilyLine.Closed A) (hB : TwoFamilyLine.Closed B)
    (S T : Finset (Slot c j)) (σ : Equiv.Perm (Slot c j)) {U V : Finset X}
    (hU : U ∈ fam big A B S σ) (hV : V ∈ fam big A B T σ) :
    U ∪ V ∈ fam big A B (S ∪ T) σ := by
  have e : ∀ r, decide (hasR r (S ∪ T) σ) = (decide (hasR r S σ) || decide (hasR r T σ)) := by
    intro r; simp [hasR_union]
  unfold fam
  rw [e, e, e, Bool.and_or_distrib_left]
  exact tile_join hA hB _ _ _ _ _ _ hU hV

theorem fam_single (big : Bool) (A B : Family X) (i : Slot c j) (σ : Equiv.Perm (Slot c j)) :
    fam big A B {i} σ = match role (σ i) with
      | .a => A
      | .b => B
      | .n => if big then {univ} else {∅} := by
  cases h : role (σ i) <;> cases big <;> simp [fam, tile, hasR, h]

theorem card_fam_single (big : Bool) {s : ℕ} (hsA : A.card = s) (hsB : B.card = s)
    (i : Slot c j) (σ : Equiv.Perm (Slot c j)) :
    (fam big A B {i} σ).card = if role (σ i) = .n then 1 else s := by
  rw [fam_single]
  cases h : role (σ i) <;> cases big <;> simp [hsA, hsB]

/-- The pure exponent: positions at which a fixed label is not neutral. -/
def pureExp (c j : ℕ) : ℕ := (c + c) * Nat.factorial (c + (c + j) - 1)

theorem single_prod (big : Bool) {s : ℕ} (hsA : A.card = s) (hsB : B.card = s)
    (i : Slot c j) :
    ∏ σ : Equiv.Perm (Slot c j), (fam big A B {i} σ).card = s ^ pureExp c j := by
  simp_rw [card_fam_single big hsA hsB]
  rw [prod_ite, prod_const_one, one_mul, prod_const]
  congr 1
  have h := cnt_eq c j (fun r => r ≠ .n) {i}
  simpa [card_bucket, pureExp] using h

end Construction

/-! ## Mixed layers are strictly smaller than pure layers -/
section Mixed
universe u
variable {X : Type u} [DecidableEq X] [Fintype X]
open TwoFamilyLine (Family crossUnion mem_crossUnion)
variable {A B : Family X} {c j : ℕ}

theorem prod_lt_of_log {ι : Type*} [Fintype ι] (f : ι → ℕ) (hf : ∀ i, 0 < f i) (s M : ℕ)
    (hs : 0 < s) (h : ∑ i, Real.log (f i) < M * Real.log s) : ∏ i, f i < s ^ M := by
  have hpos : (0 : ℝ) < ∏ i, (f i : ℝ) := prod_pos fun i _ => by exact_mod_cast hf i
  have hs' : (0 : ℝ) < (s : ℝ) ^ M := pow_pos (by exact_mod_cast hs) M
  have hlog : Real.log (∏ i, (f i : ℝ)) < Real.log ((s : ℝ) ^ M) := by
    rw [Real.log_prod (fun i _ => by exact_mod_cast (hf i).ne'), Real.log_pow]
    exact h
  have h2 := (Real.log_lt_log_iff hpos hs').mp hlog
  exact_mod_cast h2

theorem exp_arith (c j n k : ℕ) (hn : n = c + (c + j)) (hk : k ≤ n) (hn0 : 0 < n)
    (ls Q : ℝ) (hls : 0 < ls)
    (hQ : (n : ℝ) * Q < 2 * c * (n.descFactorial k : ℕ)) :
    ls * (Nat.factorial (n - k) : ℕ) * Q < (pureExp c j : ℕ) * ls := by
  have hfac : ((Nat.factorial (n - k) : ℕ) : ℝ) * (n.descFactorial k : ℕ)
      = (Nat.factorial n : ℕ) := by
    exact_mod_cast Nat.factorial_mul_descFactorial hk
  have hpe : (n : ℝ) * (pureExp c j : ℕ) = 2 * c * (Nat.factorial n : ℕ) := by
    have h1 : n * pureExp c j = (c + c) * Nat.factorial n := by
      unfold pureExp
      rw [← hn, ← Nat.mul_factorial_pred (by omega : n ≠ 0)]
      ring
    have h2 : ((n * pureExp c j : ℕ) : ℝ) = (((c + c) * Nat.factorial n : ℕ) : ℝ) := by rw [h1]
    push_cast at h2
    linarith
  have hfpos : (0 : ℝ) < (Nat.factorial (n - k) : ℕ) := by exact_mod_cast Nat.factorial_pos _
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn0
  have h1 : (n : ℝ) * (ls * (Nat.factorial (n - k) : ℕ) * Q)
      < n * ((pureExp c j : ℕ) * ls) := by
    calc (n : ℝ) * (ls * (Nat.factorial (n - k) : ℕ) * Q)
        = ls * (Nat.factorial (n - k) : ℕ) * (n * Q) := by ring
      _ < ls * (Nat.factorial (n - k) : ℕ) * (2 * c * (n.descFactorial k : ℕ)) :=
          mul_lt_mul_of_pos_left hQ (by positivity)
      _ = ls * (2 * c * (((Nat.factorial (n - k) : ℕ) : ℝ) * (n.descFactorial k : ℕ))) := by ring
      _ = n * ((pureExp c j : ℕ) * ls) := by rw [hfac, ← hpe]; ring
  exact lt_of_mul_lt_mul_left h1 hnR.le

theorem cnt_filter (P : Role → Prop) [DecidablePred P] (S : Finset (Slot c j))
    (Q : Equiv.Perm (Slot c j) → Prop) [DecidablePred Q]
    (h : ∀ σ, Q σ ↔ ∀ i ∈ S, P (role (σ i))) :
    (univ.filter Q).card
      = (bucket c j P).card.descFactorial S.card * Nat.factorial (c + (c + j) - S.card) := by
  rw [← cnt_eq]
  exact congrArg card (filter_congr fun σ _ => h σ)

theorem card_fam_pos (big : Bool) {s d : ℕ} (hsA : A.card = s) (hsB : B.card = s)
    (hd : (crossUnion A B).card = d) (hs : 0 < s) (hd0 : 0 < d)
    (S : Finset (Slot c j)) (σ : Equiv.Perm (Slot c j)) : 0 < (fam big A B S σ).card := by
  rw [fam, card_tile hsA hsB hd]
  split_ifs <;> omega

theorem mixed_small {s d : ℕ} (hsA : A.card = s) (hsB : B.card = s)
    (hd : (crossUnion A B).card = d) (hs : 2 ≤ s) (hd0 : 0 < d)
    (R : ℝ) (hR : R < 1) (hRd : Real.log d = R * Real.log s)
    (hc : 0 < c) (hmargin : (2 - R) * j < (1 - R) * (c + j))
    (S : Finset (Slot c j)) (hS : 1 < S.card) :
    ∏ σ : Equiv.Perm (Slot c j), (fam false A B S σ).card < s ^ pureExp c j := by
  have hk : S.card ≤ c + (c + j) := by simpa using card_le_univ S
  have hls : 0 < Real.log s := Real.log_pos (by exact_mod_cast (by omega : 1 < s))
  refine prod_lt_of_log _ (fun σ => card_fam_pos false hsA hsB hd (by omega) hd0 S σ) s _
    (by omega) ?_
  have hpt : ∀ σ : Equiv.Perm (Slot c j), Real.log ((fam false A B S σ).card : ℕ) =
      Real.log d + (Real.log s - Real.log d) *
          ((if ¬ hasR .a S σ then 1 else 0) + (if ¬ hasR .b S σ then 1 else 0))
        + (Real.log d - 2 * Real.log s) *
          (if (¬ hasR .a S σ ∧ ¬ hasR .b S σ) then 1 else 0) := by
    intro σ
    rw [fam, card_tile hsA hsB hd]
    by_cases ha : hasR .a S σ <;> by_cases hb : hasR .b S σ <;> simp [ha, hb]
    ring
  have hNa : (univ.filter fun σ : Equiv.Perm (Slot c j) => ¬ hasR .a S σ).card
      = (c + j).descFactorial S.card * Nat.factorial (c + (c + j) - S.card) := by
    rw [cnt_filter (fun r => r ≠ .a) S _ (fun σ => by simp [hasR]), card_bucket]
    simp
  have hNb : (univ.filter fun σ : Equiv.Perm (Slot c j) => ¬ hasR .b S σ).card
      = (c + j).descFactorial S.card * Nat.factorial (c + (c + j) - S.card) := by
    rw [cnt_filter (fun r => r ≠ .b) S _ (fun σ => by simp [hasR]), card_bucket]
    simp
  have hNab : (univ.filter fun σ : Equiv.Perm (Slot c j) =>
        ¬ hasR .a S σ ∧ ¬ hasR .b S σ).card
      = j.descFactorial S.card * Nat.factorial (c + (c + j) - S.card) := by
    rw [cnt_filter (fun r => r ≠ .a ∧ r ≠ .b) S _
      (fun σ => by simp [hasR, forall_and]), card_bucket]
    simp
  have hsum : ∑ σ : Equiv.Perm (Slot c j), Real.log ((fam false A B S σ).card : ℕ)
      = Real.log s * (Nat.factorial (c + (c + j) - S.card) : ℕ) *
        (R * ((c + (c + j)).descFactorial S.card : ℕ)
          + 2 * (1 - R) * ((c + j).descFactorial S.card : ℕ)
          - (2 - R) * (j.descFactorial S.card : ℕ)) := by
    simp_rw [hpt]
    rw [sum_add_distrib, sum_add_distrib, ← mul_sum, ← mul_sum, sum_add_distrib,
      sum_boole, sum_boole, sum_boole, sum_const, card_univ, Fintype.card_perm,
      hNa, hNb, hNab, hRd]
    simp only [nsmul_eq_mul, Fintype.card_sum, Fintype.card_fin]
    rw [← Nat.factorial_mul_descFactorial hk]
    push_cast
    ring
  rw [hsum]
  exact exp_arith c j _ _ rfl hk (by omega) _ _ hls
    (small_key c j _ rfl R hR hc hmargin _ hS hk)

theorem mixed_large {s d : ℕ} (hsA : A.card = s) (hsB : B.card = s)
    (hd : (crossUnion A B).card = d) (hs : 2 ≤ s) (hd0 : 0 < d)
    (R : ℝ) (hR : 1 ≤ R) (hRd : Real.log d = R * Real.log s)
    (hc : 0 < c) (hmargin : (c : ℝ) * (1 + R) < ((c + (c + j) : ℕ) : ℝ))
    (S : Finset (Slot c j)) (hS : 1 < S.card) :
    ∏ σ : Equiv.Perm (Slot c j), (fam true A B S σ).card < s ^ pureExp c j := by
  have hk : S.card ≤ c + (c + j) := by simpa using card_le_univ S
  have hls : 0 < Real.log s := Real.log_pos (by exact_mod_cast (by omega : 1 < s))
  refine prod_lt_of_log _ (fun σ => card_fam_pos true hsA hsB hd (by omega) hd0 S σ) s _
    (by omega) ?_
  have hpt : ∀ σ : Equiv.Perm (Slot c j), Real.log ((fam true A B S σ).card : ℕ) =
      Real.log d * (if ¬ hasR .n S σ then 1 else 0)
        + (Real.log s - Real.log d) *
          ((if (¬ hasR .n S σ ∧ ¬ hasR .b S σ) then 1 else 0)
            + (if (¬ hasR .n S σ ∧ ¬ hasR .a S σ) then 1 else 0)) := by
    intro σ
    have hne : hasR .n S σ ∨ hasR .a S σ ∨ hasR .b S σ := by
      obtain ⟨i, hi⟩ : S.Nonempty := card_pos.mp (by omega)
      cases h : role (σ i)
      · exact Or.inr (Or.inl ⟨i, hi, h⟩)
      · exact Or.inr (Or.inr ⟨i, hi, h⟩)
      · exact Or.inl ⟨i, hi, h⟩
    rw [fam, card_tile hsA hsB hd]
    by_cases hn : hasR .n S σ <;> by_cases ha : hasR .a S σ <;> by_cases hb : hasR .b S σ <;>
      simp [hn, ha, hb] at hne ⊢
  have hN0 : (univ.filter fun σ : Equiv.Perm (Slot c j) => ¬ hasR .n S σ).card
      = (c + c).descFactorial S.card * Nat.factorial (c + (c + j) - S.card) := by
    rw [cnt_filter (fun r => r ≠ .n) S _ (fun σ => by simp [hasR]), card_bucket]
    simp
  have hNb : (univ.filter fun σ : Equiv.Perm (Slot c j) =>
        ¬ hasR .n S σ ∧ ¬ hasR .b S σ).card
      = c.descFactorial S.card * Nat.factorial (c + (c + j) - S.card) := by
    rw [cnt_filter (fun r => r ≠ .n ∧ r ≠ .b) S _
      (fun σ => by simp [hasR, forall_and]), card_bucket]
    simp
  have hNa : (univ.filter fun σ : Equiv.Perm (Slot c j) =>
        ¬ hasR .n S σ ∧ ¬ hasR .a S σ).card
      = c.descFactorial S.card * Nat.factorial (c + (c + j) - S.card) := by
    rw [cnt_filter (fun r => r ≠ .n ∧ r ≠ .a) S _
      (fun σ => by simp [hasR, forall_and]), card_bucket]
    simp
  have hsum : ∑ σ : Equiv.Perm (Slot c j), Real.log ((fam true A B S σ).card : ℕ)
      = Real.log s * (Nat.factorial (c + (c + j) - S.card) : ℕ) *
        (R * ((c + c).descFactorial S.card : ℕ)
          + 2 * (1 - R) * (c.descFactorial S.card : ℕ)) := by
    simp_rw [hpt]
    rw [sum_add_distrib, ← mul_sum, ← mul_sum, sum_add_distrib,
      sum_boole, sum_boole, sum_boole, hN0, hNb, hNa, hRd]
    push_cast
    ring
  rw [hsum]
  exact exp_arith c j _ _ rfl hk (by omega) _ _ hls
    (large_key c j _ rfl R hR hc hmargin _ hS hk)

/-! ## The frequency test at one position -/

theorem rate_ok (big : Bool) {s : ℕ} (hsA : A.card = s) (hsB : B.card = s) (hs : 0 < s)
    (σ : Equiv.Perm (Slot c j)) (x : X)
    (hrate : 2 * (c * (FranklCyclic.freq A x + FranklCyclic.freq B x)
        + (if big then j * s else 0)) < (c + (c + j)) * s) :
    2 * (∑ i : Slot c j, FranklCyclic.freq (fam big A B {i} σ) x *
        ∏ τ ∈ univ.erase σ, (fam big A B {i} τ).card)
      < (c + (c + j)) * s ^ pureExp c j := by
  let w : Role → ℕ := fun r => match r with
    | .a => FranklCyclic.freq A x
    | .b => FranklCyclic.freq B x
    | .n => if big then s else 0
  have hper : ∀ i : Slot c j,
      s * (FranklCyclic.freq (fam big A B {i} σ) x *
          ∏ τ ∈ univ.erase σ, (fam big A B {i} τ).card)
        = s ^ pureExp c j * w (role (σ i)) := by
    intro i
    have hP : (fam big A B {i} σ).card * ∏ τ ∈ univ.erase σ, (fam big A B {i} τ).card
        = s ^ pureExp c j := by
      rw [mul_prod_erase univ (fun τ => (fam big A B {i} τ).card) (mem_univ σ)]
      exact single_prod big hsA hsB i
    have hfs := fam_single big A B i σ
    rw [card_fam_single big hsA hsB] at hP
    rw [hfs]
    cases h : role (σ i) with
    | a =>
      have hP' : s * ∏ τ ∈ univ.erase σ, (fam big A B {i} τ).card = s ^ pureExp c j := by
        simpa [h] using hP
      show s * (FranklCyclic.freq A x * _) = _ * FranklCyclic.freq A x
      rw [← hP']; ring
    | b =>
      have hP' : s * ∏ τ ∈ univ.erase σ, (fam big A B {i} τ).card = s ^ pureExp c j := by
        simpa [h] using hP
      show s * (FranklCyclic.freq B x * _) = _ * FranklCyclic.freq B x
      rw [← hP']; ring
    | n =>
      have hP' : ∏ τ ∈ univ.erase σ, (fam big A B {i} τ).card = s ^ pureExp c j := by
        simpa [h] using hP
      rw [hP']
      cases big
      · simp [FranklCyclic.freq, w]
      · have h1 : FranklCyclic.freq ({univ} : Finset (Finset X)) x = 1 := by
          simp [FranklCyclic.freq, filter_singleton]
        simp [h1, w, mul_comm]
  have hw : ∑ m : Slot c j, w (role m)
      = c * FranklCyclic.freq A x + (c * FranklCyclic.freq B x
          + j * (if big then s else 0)) := by
    rw [Fintype.sum_sum_type, Fintype.sum_sum_type]
    simp [role, w]
  have hsum : s * (2 * ∑ i : Slot c j, FranklCyclic.freq (fam big A B {i} σ) x *
        ∏ τ ∈ univ.erase σ, (fam big A B {i} τ).card)
      = s ^ pureExp c j * (2 * (c * (FranklCyclic.freq A x + FranklCyclic.freq B x)
          + (if big then j * s else 0))) := by
    rw [mul_left_comm, mul_sum]
    simp_rw [hper]
    rw [← mul_sum, Equiv.sum_comp σ (fun m => w (role m)), hw]
    cases big <;> simp <;> ring
  apply Nat.lt_of_mul_lt_mul_left (a := s)
  rw [hsum]
  calc s ^ pureExp c j * (2 * (c * (FranklCyclic.freq A x + FranklCyclic.freq B x)
          + (if big then j * s else 0)))
      < s ^ pureExp c j * ((c + (c + j)) * s) :=
        Nat.mul_lt_mul_of_pos_left hrate (pow_pos hs _)
    _ = s * ((c + (c + j)) * s ^ pureExp c j) := by ring

/-- All tests of the product template hold, so a genuine finite union-closed family
with every point frequency strictly below one half exists. -/
theorem witness (big : Bool) (hc : 0 < c) (hA : TwoFamilyLine.Closed A)
    (hB : TwoFamilyLine.Closed B) {s : ℕ} (hsA : A.card = s) (hsB : B.card = s) (hs : 2 ≤ s)
    (hmixed : ∀ S : Finset (Slot c j), 1 < S.card →
      ∏ σ : Equiv.Perm (Slot c j), (fam big A B S σ).card < s ^ pureExp c j)
    (hrate : ∀ x, 2 * (c * (FranklCyclic.freq A x + FranklCyclic.freq B x)
        + (if big then j * s else 0)) < (c + (c + j)) * s) :
    ∃ k : ℕ, ∃ F : Finset (Finset (Fin (k+1) × (Equiv.Perm (Slot c j) × X))),
      FranklCyclic.Closed F ∧ (∃ R ∈ F, R.Nonempty) ∧
        ∀ y, 2 * FranklCyclic.freq F y < F.card := by
  have : Nonempty (Slot c j) := ⟨.inl ⟨0, hc⟩⟩
  have hM : 0 < pureExp c j := Nat.mul_pos (by omega) (Nat.factorial_pos _)
  have hq : 2 ≤ s ^ pureExp c j :=
    le_trans hs (Nat.le_self_pow (by omega) s)
  have h := ProductTemplate.exists_witness (I := Slot c j) (L := Equiv.Perm (Slot c j))
    (X := X) (fun S σ => fam big A B S σ) (s ^ pureExp c j - 1) 1 2 (by omega)
    (fun i => by rw [single_prod big hsA hsB i]; omega)
    (fun S hS => by have := hmixed S hS; omega)
    (fun S T _ _ σ U hU V hV => fam_join big hA hB S T σ hU hV)
    (fun σ x => by
      have h1 := rate_ok big hsA hsB (by omega) σ x (hrate x)
      have h2 : s ^ pureExp c j - 1 + 1 = s ^ pureExp c j := by omega
      rw [h2]
      simpa using h1)
  simpa using h

end Mixed

/-! ## From a strict violation to a counterexample family -/
section Main
universe u
open TwoFamilyLine

/-- A rational proportion `0 < z < 1` is realised exactly as `2c / (2c + j)`. -/
theorem rat_slots (z : ℚ) (h0 : 0 < (z : ℝ)) (h1 : (z : ℝ) < 1) :
    ∃ c j : ℕ, 0 < c ∧ (z : ℝ) * ((c + (c + j) : ℕ) : ℝ) = 2 * c := by
  have hz0 : 0 < z := by exact_mod_cast h0
  have hz1 : z < 1 := by exact_mod_cast h1
  have hnum : 0 < z.num := Rat.num_pos.mpr hz0
  have hlt : z.num < z.den := by
    have hd : (0 : ℚ) < z.den := by exact_mod_cast z.den_pos
    have h : (z.num : ℚ) < z.den := by
      rw [← Rat.mul_den_eq_num z]
      nlinarith
    exact_mod_cast h
  have hcz : ((z.num.toNat : ℕ) : ℤ) = z.num := Int.toNat_of_nonneg hnum.le
  refine ⟨z.num.toNat, 2 * (z.den - z.num.toNat), by omega, ?_⟩
  have hsum : z.num.toNat + (z.num.toNat + 2 * (z.den - z.num.toNat)) = 2 * z.den := by omega
  rw [hsum]
  have h3 : (z : ℝ) * (z.den : ℝ) = (z.num : ℝ) := by exact_mod_cast Rat.mul_den_eq_num z
  have h4 : ((z.num.toNat : ℕ) : ℝ) = (z.num : ℝ) := by exact_mod_cast hcz
  push_cast
  rw [h4, ← h3]
  ring

/-- **Counterexample family from a strict violation.**  If two union-closed
families of the same size `≥ 2` violate the line inequality strictly at every
point, there is a genuine finite union-closed family, with a nonempty member, in
which every point lies in strictly fewer than half of the members. -/
theorem witness_of_violation (X : Type u) [Fintype X] [DecidableEq X] (A B : Family X)
    (hA : Closed A) (hB : Closed B) (h2 : 2 ≤ A.card) (heq : A.card = B.card)
    (hbad : ∀ x : X, 2 * (frequency A x + frequency B x) + growth A B < 3) :
    ∃ (c j k : ℕ) (F : Finset (Finset (Fin (k+1) × (Equiv.Perm (Slot c j) × X)))),
      FranklCyclic.Closed F ∧ (∃ R ∈ F, R.Nonempty) ∧
        ∀ y, 2 * FranklCyclic.freq F y < F.card := by
  classical
  obtain ⟨s, hsA⟩ : ∃ s, A.card = s := ⟨_, rfl⟩
  have hsB : B.card = s := by rw [← heq, hsA]
  have hs : 2 ≤ s := by rw [← hsA]; exact h2
  obtain ⟨d, hd⟩ : ∃ d, (crossUnion A B).card = d := ⟨_, rfl⟩
  have hd0 : 0 < d := by
    obtain ⟨U, hU⟩ : A.Nonempty := card_pos.mp (by omega)
    obtain ⟨V, hV⟩ : B.Nonempty := card_pos.mp (by omega)
    rw [← hd]
    exact card_pos.mpr ⟨U ∪ V, d_ab hU hV⟩
  have hsR : (0 : ℝ) < s := by exact_mod_cast (by omega : 0 < s)
  have hls : 0 < Real.log s := Real.log_pos (by exact_mod_cast (by omega : 1 < s))
  set R := growth A B with hRdef
  have hRd : Real.log d = R * Real.log s := by
    rw [hRdef, growth, hd, hsA, hsB]
    field_simp
    ring
  -- the ground set is nonempty
  have hX : Nonempty X := by
    by_contra hne
    have hem : IsEmpty X := not_nonempty_iff.mp hne
    have h1 : A.card ≤ Fintype.card (Finset X) := card_le_univ A
    rw [Fintype.card_finset, Fintype.card_eq_zero] at h1
    omega
  -- frequencies in integer form
  have hfA : ∀ x, frequency A x = (FranklCyclic.freq A x : ℝ) / s := by
    intro x; rw [frequency, hsA]; rfl
  have hfB : ∀ x, frequency B x = (FranklCyclic.freq B x : ℝ) / s := by
    intro x; rw [frequency, hsB]; rfl
  obtain ⟨x0, -, hmax⟩ := Finset.exists_max_image (univ : Finset X)
    (fun x => frequency A x + frequency B x) univ_nonempty
  set l := (frequency A x0 + frequency B x0) / 2 with hl
  have hl0 : 0 ≤ l := by
    rw [hl, hfA, hfB]; positivity
  have hbadl : 4 * l + R < 3 := by have := hbad x0; rw [hl]; linarith
  -- integer comparison at every point: `f_A + f_B ≤ 2 l s`
  have hpoint : ∀ x, ((FranklCyclic.freq A x : ℝ) + FranklCyclic.freq B x) ≤ 2 * l * s := by
    intro x
    have h1 := hmax x (mem_univ x)
    have h3 : frequency A x + frequency B x ≤ 2 * l := by rw [hl]; linarith
    rw [hfA, hfB, ← add_div, div_le_iff₀ hsR] at h3
    exact h3
  by_cases hR : R < 1
  · -- small cross-union: neutral row `∅`
    obtain ⟨z, hz0, hz1, hzlow, hzl⟩ := small_growth_parameters hR hl0 hbadl
    obtain ⟨c, j, hc, hz⟩ := rat_slots z hz0 hz1
    have hn : (((c + (c + j) : ℕ)) : ℝ) = 2 * c + j := by push_cast; ring
    rw [hn] at hz
    have hcR : (0 : ℝ) < c := by exact_mod_cast hc
    have hnpos : (0 : ℝ) < 2 * (c : ℝ) + j := by positivity
    have hmargin : (2 - R) * (j : ℝ) < (1 - R) * (c + j) := by
      have h1 := mul_lt_mul_of_pos_right hzlow hnpos
      have h2 : (z : ℝ) * (3 - R) * (2 * c + j) = ((z : ℝ) * (2 * c + j)) * (3 - R) := by ring
      rw [h2, hz] at h1
      nlinarith
    have hcl : 4 * (c : ℝ) * l < 2 * c + j := by
      have h1 := mul_lt_mul_of_pos_right hzl hnpos
      have h2 : (z : ℝ) * l * (2 * c + j) = ((z : ℝ) * (2 * c + j)) * l := by ring
      rw [h2, hz] at h1
      linarith
    obtain ⟨k, F, hF⟩ := witness (c := c) (j := j) false hc hA hB hsA hsB hs
      (fun S hS => mixed_small hsA hsB hd hs hd0 R hR hRd hc hmargin S hS)
      (fun x => by
        have h1 := hpoint x
        have h2 : (2 : ℝ) * (c * ((FranklCyclic.freq A x : ℝ) + FranklCyclic.freq B x))
            < (2 * c + j) * s := by
          have h3 : (2 : ℝ) * (c * ((FranklCyclic.freq A x : ℝ) + FranklCyclic.freq B x))
              ≤ 2 * (c * (2 * l * s)) :=
            mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h1 hcR.le) (by norm_num)
          have h4 : 4 * (c : ℝ) * l * s < (2 * c + j) * s := mul_lt_mul_of_pos_right hcl hsR
          linarith
        have h5 : ((2 * (c * (FranklCyclic.freq A x + FranklCyclic.freq B x)
            + (if false = true then j * s else 0)) : ℕ) : ℝ)
            < (((c + (c + j)) * s : ℕ) : ℝ) := by
          push_cast
          linarith
        exact_mod_cast h5)
    exact ⟨c, j, k, F, hF⟩
  · -- large cross-union: neutral row is the whole ground set
    have hR1 : 1 ≤ R := not_lt.mp hR
    obtain ⟨z, hz0, hz1, hzlow, hzl⟩ := large_growth_parameters hR1 hbadl
    obtain ⟨c, j, hc, hz⟩ := rat_slots z hz0 hz1
    have hn : (((c + (c + j) : ℕ)) : ℝ) = 2 * c + j := by push_cast; ring
    have hz' := hz
    rw [hn] at hz'
    have hcR : (0 : ℝ) < c := by exact_mod_cast hc
    have hnpos : (0 : ℝ) < 2 * (c : ℝ) + j := by positivity
    have hmargin : (c : ℝ) * (1 + R) < ((c + (c + j) : ℕ) : ℝ) := by
      rw [hn]
      have h1 := mul_lt_mul_of_pos_right hzlow hnpos
      have h2 : (z : ℝ) * (1 + R) * (2 * c + j) = ((z : ℝ) * (2 * c + j)) * (1 + R) := by ring
      rw [h2, hz'] at h1
      linarith
    have hcl : 2 * (j : ℝ) + 4 * c * l < 2 * c + j := by
      have h1 := mul_lt_mul_of_pos_right hzl hnpos
      have h2 : (1 - (z : ℝ) + z * l) * (2 * c + j)
          = (2 * c + j) - (z : ℝ) * (2 * c + j) + ((z : ℝ) * (2 * c + j)) * l := by ring
      rw [h2, hz'] at h1
      linarith
    obtain ⟨k, F, hF⟩ := witness (c := c) (j := j) true hc hA hB hsA hsB hs
      (fun S hS => mixed_large hsA hsB hd hs hd0 R hR1 hRd hc hmargin S hS)
      (fun x => by
        have h1 := hpoint x
        have h2 : (2 : ℝ) * (c * ((FranklCyclic.freq A x : ℝ) + FranklCyclic.freq B x)
            + j * s) < (2 * c + j) * s := by
          have h3 : (2 : ℝ) * (c * ((FranklCyclic.freq A x : ℝ) + FranklCyclic.freq B x))
              ≤ 2 * (c * (2 * l * s)) :=
            mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h1 hcR.le) (by norm_num)
          have h4 : (2 * (j : ℝ) + 4 * c * l) * s < (2 * c + j) * s :=
            mul_lt_mul_of_pos_right hcl hsR
          linarith
        have h5 : ((2 * (c * (FranklCyclic.freq A x + FranklCyclic.freq B x)
            + (if true = true then j * s else 0)) : ℕ) : ℝ)
            < (((c + (c + j)) * s : ℕ) : ℝ) := by
          simp only [↓reduceIte]
          push_cast
          linarith
        exact_mod_cast h5)
    exact ⟨c, j, k, F, hF⟩

/-- The line inequality restricted to two families of the same size. -/
def EqualSizeLine : Prop :=
  ∀ (X : Type u) [Fintype X] [DecidableEq X] (A B : Family X),
    Closed A → Closed B → 2 ≤ A.card → A.card = B.card →
      ∃ x : X, 2 * (frequency A x + frequency B x) + growth A B ≥ 3

/-- **Forward implication for equal sizes.**  Frankl's conjecture implies the
two-family line inequality `4λ + R ≥ 3` for union-closed families of equal size. -/
theorem equalSizeLine_of_frankl (hF : FranklConjecture.{u}) : EqualSizeLine.{u} := by
  intro X fintypeX decidableEqX A B hA hB h2 heq
  by_contra hcon
  push Not at hcon
  obtain ⟨c, j, k, F, hcl, hne, hfreq⟩ := witness_of_violation X A B hA hB h2 heq hcon
  let _ : DecidableEq (Equiv.Perm (Slot c j)) := Fintype.decidableEqEquivFintype
  obtain ⟨y, hy⟩ := hF (Fin (k + 1) × Equiv.Perm (Slot c j) × X) F
    (fun S T hS hT => hcl S hS T hT) hne
  have hlt := hfreq y
  have hpos : (0 : ℝ) < F.card := by
    have : 0 < F.card := by omega
    exact_mod_cast this
  have hy' : (1 : ℝ) ≤ 2 * ((FranklCyclic.freq F y : ℝ) / F.card) := hy
  rw [← mul_div_assoc, le_div_iff₀ hpos] at hy'
  have hlt' : (2 : ℝ) * (FranklCyclic.freq F y : ℝ) < F.card := by exact_mod_cast hlt
  linarith

#print axioms card_perm_maps
#print axioms small_key
#print axioms large_key
#print axioms witness
#print axioms witness_of_violation
#print axioms equalSizeLine_of_frankl

end Main

end TwoFamilyForward
