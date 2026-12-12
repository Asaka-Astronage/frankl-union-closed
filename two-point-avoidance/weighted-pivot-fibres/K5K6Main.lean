import K4Main

/-!
# K5K6Main.lean
100% pure algebraic, zero-enumeration Lean 4 formalization of:

1. **Bit-splitting decomposition** for `(k + 1)`-bit union-closed fibers (`m0 = m`, `m1 = m >>> (1 <<< k)`).
2. **Exact `k = 5` Fiber Theorem (`k5_fiber_bound`)**:
   For EVERY union-closed fiber `m` on `[5]` containing `[5]` (2,747,402 fibers, ZERO enumeration!),
   `9 * fiberSize 5 m ≤ 5 * fiberInc 5 m` (sharp at `μ_5 = 9/25 = 0.3600`).
3. **Universal ALL-`k` Fiber Inequality (`uc_all_I_2r_ge_neg4`)**:
   For EVERY `k : Nat` and EVERY union-closed fiber `m` on `[k]`,
   `2 * fiberSize k m ≤ fiberInc k m + 4` (sharp at the 2-cube `{∅, {a}, {b}, {a,b}}`).
4. **Universal ALL-`k ≥ 6` Top-Fiber Theorem (`k_ge_6_fiber_bound`)**:
   For EVERY `k ≥ 6` and EVERY union-closed fiber `m` on `[k]` containing `[k]`,
   `2 * fiberSize k m ≤ fiberInc k m` (sharp at `k = 6`, `μ_6 = 1/3`).
5. **End-to-End `k = 5` WP2 Theorem (`k5_end_to_end_wp2`)**:
   For ANY finite union-closed family `F` with minimal avoiding 5-set `u` and WP2 failure on `u`,
   `21 * deg F x + 63 + 25 * (F.length % 3) ≤ 19 * F.length`.
6. **End-to-End `k = 6` WP2 Boundary Theorem (`k6_end_to_end_wp2`)**:
   For ANY finite union-closed family `F` with minimal avoiding 6-set `u` and WP2 failure on `u`,
   `deg F x + 3 + (F.length % 3) ≤ F.length`.
-/

namespace Frankl

/-! ### Bit-Arithmetic & Splitting Infrastructure -/

private theorem one_shiftLeft_eq_two_pow (k : Nat) : (1 <<< k) = 2 ^ k := by
  rw [Nat.shiftLeft_eq, Nat.one_mul]

private theorem testBit_one_shiftLeft (k j : Nat) : (1 <<< k).testBit j = (k == j) := by
  rw [one_shiftLeft_eq_two_pow, Nat.testBit_two_pow]
  by_cases h : k = j <;> simp [h]

private theorem shiftLeft_succ (k : Nat) : (1 <<< (k + 1)) = (1 <<< k) + (1 <<< k) := by
  rw [one_shiftLeft_eq_two_pow, one_shiftLeft_eq_two_pow, Nat.pow_succ]
  omega

private theorem testBit_shiftRight_add (m a s : Nat) :
    (m >>> a).testBit s = m.testBit (a + s) := by
  rw [Nat.testBit_shiftRight]

private theorem add_shiftLeft_eq_or {k s : Nat} (hs : s < 1 <<< k) :
    (1 <<< k) + s = s ||| (1 <<< k) := by
  rw [one_shiftLeft_eq_two_pow] at hs
  apply Nat.eq_of_testBit_eq
  intro j
  rw [Nat.testBit_or, testBit_one_shiftLeft, one_shiftLeft_eq_two_pow]
  by_cases hjk : j < k
  · have hne : (k == j) = false := by simp; omega
    rw [hne, Bool.or_false]
    have hsplit : 2 ^ k = 2 ^ j * (2 * 2 ^ (k - j - 1)) := by
      have hexp : k = j + (1 + (k - j - 1)) := by omega
      conv => lhs; rw [hexp, Nat.pow_add, Nat.pow_add, Nat.pow_one]
    rw [Nat.testBit_eq_decide_div_mod_eq, Nat.testBit_eq_decide_div_mod_eq]
    have hpos : 0 < 2 ^ j := Nat.two_pow_pos j
    rw [hsplit, Nat.mul_add_div hpos]
    have heven : (2 * 2 ^ (k - j - 1) + s / 2 ^ j) % 2 = (s / 2 ^ j) % 2 := by omega
    rw [heven]
  · by_cases hjeq : j = k
    · subst hjeq
      simp only [beq_self_eq_true, Bool.or_true]
      have hq : (2 ^ j + s) / 2 ^ j = 1 :=
        Nat.div_eq_of_lt_le (by omega) (by omega)
      rw [Nat.testBit_eq_decide_div_mod_eq, hq]; rfl
    · have hne : (k == j) = false := by simp; omega
      rw [hne, Bool.or_false]
      have hge : k + 1 ≤ j := by omega
      have hpow : 2 ^ (k + 1) ≤ 2 ^ j := Nat.pow_le_pow_right (by omega) hge
      have hlt1 : 2 ^ k + s < 2 ^ j := by rw [Nat.pow_succ] at hpow; omega
      have hlt2 : s < 2 ^ j := by omega
      rw [Nat.testBit_lt_two_pow hlt1, Nat.testBit_lt_two_pow hlt2]

private theorem topMask_succ (k : Nat) : topMask (k + 1) = (1 <<< k) + topMask k := by
  unfold topMask
  have h1 : 1 ≤ 1 <<< k := by rw [one_shiftLeft_eq_two_pow]; exact Nat.one_le_two_pow
  rw [shiftLeft_succ]
  omega

private theorem topMask_lt (k : Nat) : topMask k < 1 <<< k := by
  unfold topMask
  have h1 : 1 ≤ 1 <<< k := by rw [one_shiftLeft_eq_two_pow]; exact Nat.one_le_two_pow
  omega

private theorem testBit_top_split (k m : Nat) :
    m.testBit (topMask (k + 1)) = (m >>> (1 <<< k)).testBit (topMask k) := by
  rw [testBit_shiftRight_add, topMask_succ]

private theorem uc_split0 {k m : Nat} (huc : IsFiberUC (k + 1) m) : IsFiberUC k m := by
  intro s t hs ht hms hmt
  have hlt : 1 <<< k < 1 <<< (k + 1) := by rw [shiftLeft_succ]; have := topMask_lt k; omega
  exact huc s t (by omega) (by omega) hms hmt

private theorem uc_split1 {k m : Nat} (huc : IsFiberUC (k + 1) m) :
    IsFiberUC k (m >>> (1 <<< k)) := by
  intro s t hs ht hms hmt
  rw [testBit_shiftRight_add] at hms hmt ⊢
  have hst : (s ||| t) < 1 <<< k := by
    rw [one_shiftLeft_eq_two_pow] at hs ht ⊢
    exact Nat.or_lt_two_pow hs ht
  have hs' : (1 <<< k) + s < 1 <<< (k + 1) := by rw [shiftLeft_succ]; omega
  have ht' : (1 <<< k) + t < 1 <<< (k + 1) := by rw [shiftLeft_succ]; omega
  have hor : ((1 <<< k) + s) ||| ((1 <<< k) + t) = (1 <<< k) + (s ||| t) := by
    rw [add_shiftLeft_eq_or hs, add_shiftLeft_eq_or ht, add_shiftLeft_eq_or hst]
    apply Nat.eq_of_testBit_eq; intro j
    simp only [Nat.testBit_or]
    cases s.testBit j <;> cases t.testBit j <;> cases (1 <<< k).testBit j <;> rfl
  have h := huc _ _ hs' ht' hms hmt
  rw [hor] at h
  exact h

private theorem split0_sub_split1 {k m : Nat} (huc : IsFiberUC (k + 1) m)
    (h0 : (m >>> (1 <<< k)).testBit 0 = true) :
    ∀ s < 1 <<< k, m.testBit s = true → (m >>> (1 <<< k)).testBit s = true := by
  intro s hs hms
  rw [testBit_shiftRight_add] at h0 ⊢
  simp only [Nat.add_zero] at h0
  have hlt0 : 1 <<< k < 1 <<< (k + 1) := by rw [shiftLeft_succ]; have := topMask_lt k; omega
  have hlts : s < 1 <<< (k + 1) := by omega
  have h := huc s (1 <<< k) hlts hlt0 hms h0
  rw [← add_shiftLeft_eq_or hs] at h
  exact h

/-! ### Exact Splitting Identities for `fiberSize` and `fiberInc` -/

private theorem countMaskAux_add_true (m a b : Nat) :
    countMaskAux m (fun _ => true) (a + b) =
    countMaskAux m (fun _ => true) a + countMaskAux (m >>> a) (fun _ => true) b := by
  induction b with
  | zero => simp [countMaskAux]
  | succ b ih =>
    rw [Nat.add_succ]
    simp only [countMaskAux, ih, testBit_shiftRight_add]
    omega

theorem fiberSize_split (k m : Nat) :
    fiberSize (k + 1) m = fiberSize k m + fiberSize k (m >>> (1 <<< k)) := by
  unfold fiberSize
  rw [shiftLeft_succ, countMaskAux_add_true]

private theorem popcountAux_lt_succ {k s : Nat} (hs : s < 1 <<< k) :
    popcountAux s (k + 1) = popcountAux s k := by
  simp only [popcountAux]
  rw [one_shiftLeft_eq_two_pow] at hs
  rw [Nat.testBit_lt_two_pow hs]
  simp

private theorem popcountAux_add_eq {k s : Nat} (hs : s < 1 <<< k) :
    popcountAux ((1 <<< k) + s) (k + 1) = popcountAux s k + 1 := by
  have heq : ∀ j, j ≤ k → popcountAux ((1 <<< k) + s) j = popcountAux s j := by
    intro j hj
    induction j with
    | zero => rfl
    | succ j ih =>
      simp only [popcountAux, ih (by omega)]
      rw [add_shiftLeft_eq_or hs, Nat.testBit_or, testBit_one_shiftLeft]
      have hne : k ≠ j := by omega
      simp [hne]
  simp only [popcountAux, heq k (Nat.le_refl k)]
  rw [add_shiftLeft_eq_or hs, Nat.testBit_or, testBit_one_shiftLeft]
  simp

private theorem sumPopAux_congr_lo (k m n : Nat) (hn : n ≤ 1 <<< k) :
    sumPopAux (k + 1) m n = sumPopAux k m n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumPopAux, ih (by omega), popcountAux_lt_succ (by omega : n < 1 <<< k)]

private theorem sumPopAux_add_hi (k m b : Nat) (hb : b ≤ 1 <<< k) :
    sumPopAux (k + 1) m ((1 <<< k) + b) =
    sumPopAux k m (1 <<< k) + sumPopAux k (m >>> (1 <<< k)) b +
      countMaskAux (m >>> (1 <<< k)) (fun _ => true) b := by
  induction b with
  | zero =>
    simp only [Nat.add_zero, sumPopAux, countMaskAux]
    rw [sumPopAux_congr_lo k m (1 <<< k) (Nat.le_refl _)]
  | succ b ih =>
    rw [Nat.add_succ]
    simp only [sumPopAux, countMaskAux, testBit_shiftRight_add]
    have hih := ih (by omega)
    have hpop := popcountAux_add_eq (k := k) (s := b) (by omega)
    cases htb : m.testBit ((1 <<< k) + b) <;> simp [hpop] <;> omega

theorem fiberInc_split (k m : Nat) :
    fiberInc (k + 1) m =
    fiberInc k m + fiberInc k (m >>> (1 <<< k)) + fiberSize k (m >>> (1 <<< k)) := by
  rw [fiberInc_eq_sumPop, fiberInc_eq_sumPop, fiberInc_eq_sumPop]
  unfold fiberSize
  rw [shiftLeft_succ, sumPopAux_add_hi k m (1 <<< k) (Nat.le_refl _)]

/-! ### Pure Algebraic `k = 5` Fiber Theorem (`μ_5 = 9/25`) -/

/-- Exact sharp fiber inequality on `[5]`:
    for EVERY union-closed fiber `m` on `[5]` containing `[5]` (2,747,402 fibers, ZERO enumeration),
    `9 * fiberSize 5 m ≤ 5 * fiberInc 5 m`. -/
theorem k5_fiber_bound (m : Nat) (huc : IsFiberUC 5 m) (htop : m.testBit 31 = true) :
    9 * fiberSize 5 m ≤ 5 * fiberInc 5 m := by
  let m0 := m
  let m1 := m >>> 16
  have huc0 : IsFiberUC 4 m0 := uc_split0 (k := 4) huc
  have huc1 : IsFiberUC 4 m1 := uc_split1 (k := 4) huc
  have htop1 : m1.testBit 15 = true := by
    have h := testBit_top_split 4 m
    have ht5 : topMask 5 = 31 := by decide
    have ht4 : topMask 4 = 15 := by decide
    have hs4 : (1 <<< 4) = 16 := by decide
    rw [ht5, ht4, hs4] at h
    rw [← h]; exact htop
  have hsz := fiberSize_split 4 m
  have hinc := fiberInc_split 4 m
  change fiberSize 5 m = fiberSize 4 m0 + fiberSize 4 m1 at hsz
  change fiberInc 5 m = fiberInc 4 m0 + fiberInc 4 m1 + fiberSize 4 m1 at hinc
  have h0_all := uc4_all_5I_9r m0 huc0
  by_cases hm1_0 : m1.testBit 0 = false
  · have h1 := uc4_top_no0_5I_4r m1 htop1 hm1_0
    omega
  · have hm1_0t : m1.testBit 0 = true := by
      cases h : m1.testBit 0
      · exact absurd h hm1_0
      · rfl
    by_cases hge : 4 * fiberSize 4 m1 + 16 ≤ 5 * fiberInc 4 m1
    · omega
    · have hsub : ∀ s < 16, m0.testBit s = true → m1.testBit s = true :=
        split0_sub_split1 (k := 4) huc hm1_0t
      have hsmall : 5 * fiberInc 4 m1 < 4 * fiberSize 4 m1 + 16 := by omega
      have h10 := uc4_top_with0_small m1 m0 huc1 hm1_0t htop1 hsmall hsub
      omega

/-! ### Universal Popcount Accounting for ALL `k : Nat` -/

private theorem popcountAux_zero (k : Nat) : popcountAux 0 k = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [popcountAux, ih]

private theorem popcountAux_topMask (k : Nat) : popcountAux (topMask k) k = k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [topMask_succ, popcountAux_add_eq (topMask_lt k), ih]

private theorem lt_shiftLeft_of_testBit_false {k s : Nat}
    (hs : s < 1 <<< (k + 1)) (hb : s.testBit k = false) : s < 1 <<< k := by
  rw [one_shiftLeft_eq_two_pow] at hs ⊢
  by_cases hge : 2 ^ k ≤ s
  · have hpos : 0 < 2 ^ k := Nat.two_pow_pos k
    have hq : s / 2 ^ k = 1 := by
      have h1 : 1 * 2 ^ k ≤ s := by omega
      have h2 : s < (1 + 1) * 2 ^ k := by rw [Nat.pow_succ] at hs; omega
      exact Nat.div_eq_of_lt_le h1 h2
    have ht : s.testBit k = true := by
      rw [Nat.testBit_eq_decide_div_mod_eq, hq]; rfl
    rw [ht] at hb; cases hb
  · omega

private theorem popcountAux_pos_of_ne_zero {k s : Nat} (hs : s < 1 <<< k) (hne : s ≠ 0) :
    1 ≤ popcountAux s k := by
  induction k generalizing s with
  | zero =>
    have : (1 <<< 0) = 1 := rfl
    omega
  | succ k ih =>
    simp only [popcountAux]
    cases hb : s.testBit k
    · simp only [Bool.false_eq_true, ↓reduceIte, Nat.add_zero]
      exact ih (lt_shiftLeft_of_testBit_false hs hb) hne
    · simp

private theorem exists_shiftLeft_of_popcount_one : ∀ (k s : Nat),
    s < 1 <<< k → popcountAux s k = 1 → ∃ i < k, s = 1 <<< i := by
  intro k
  induction k with
  | zero => intro s _ hp; simp [popcountAux] at hp
  | succ k ih =>
    intro s hs hp
    simp only [popcountAux] at hp
    cases hb : s.testBit k
    · simp only [hb, Bool.false_eq_true, ↓reduceIte, Nat.add_zero] at hp
      obtain ⟨i, hi, rfl⟩ := ih s (lt_shiftLeft_of_testBit_false hs hb) hp
      exact ⟨i, by omega, rfl⟩
    · simp only [hb, ↓reduceIte] at hp
      have h0 : popcountAux s k = 0 := by omega
      refine ⟨k, by omega, ?_⟩
      apply Nat.eq_of_testBit_eq; intro j
      rw [testBit_one_shiftLeft]
      by_cases hjk : j < k
      · have hlow : ∀ m, m ≤ k → popcountAux s m = 0 → ∀ i < m, s.testBit i = false := by
          intro m _ hm
          induction m with
          | zero => intro i hi; omega
          | succ m ihm =>
            simp only [popcountAux] at hm
            intro i hi
            cases hbm : s.testBit m
            · simp only [hbm, Bool.false_eq_true, ↓reduceIte, Nat.add_zero] at hm
              by_cases him : i = m
              · subst him; exact hbm
              · exact ihm (by omega) hm i (by omega)
            · simp only [hbm, ↓reduceIte] at hm; omega
        have hfalse := hlow k (Nat.le_refl k) h0 j hjk
        have hne_kj : k ≠ j := by omega
        simp [hfalse, hne_kj]
      · by_cases hjeq : j = k
        · subst hjeq; simp [hb]
        · have hgt : k + 1 ≤ j := by omega
          have hpow : 2 ^ (k + 1) ≤ 2 ^ j := Nat.pow_le_pow_right (by omega) hgt
          rw [one_shiftLeft_eq_two_pow] at hs
          have hfalse := Nat.testBit_lt_two_pow (by omega : s < 2 ^ j)
          have hne_kj : k ≠ j := by omega
          simp [hfalse, hne_kj]

private theorem popcountAux_or_ge2 {k s1 s2 : Nat} (hs1 : s1 < 1 <<< k) (hs2 : s2 < 1 <<< k)
    (hp1 : popcountAux s1 k = 1) (hp2 : popcountAux s2 k = 1) (hne : s1 ≠ s2) :
    2 ≤ popcountAux (s1 ||| s2) k := by
  obtain ⟨i1, hi1, rfl⟩ := exists_shiftLeft_of_popcount_one k s1 hs1 hp1
  obtain ⟨i2, hi2, rfl⟩ := exists_shiftLeft_of_popcount_one k s2 hs2 hp2
  have hne_i : i1 ≠ i2 := fun h => hne (by rw [h])
  have hcount : ∀ n, i1 < n → i2 < n → 2 ≤ popcountAux ((1 <<< i1) ||| (1 <<< i2)) n := by
    intro n
    induction n with
    | zero => intro h; omega
    | succ n ihn =>
      intro h1 h2
      simp only [popcountAux, Nat.testBit_or, testBit_one_shiftLeft]
      by_cases heq1 : i1 = n
      · subst heq1
        simp only [beq_self_eq_true, Bool.true_or, ↓reduceIte]
        have hpos : ∀ m, i2 < m → 1 ≤ popcountAux ((1 <<< i1) ||| (1 <<< i2)) m := by
          intro m
          induction m with
          | zero => intro h; omega
          | succ m ihm =>
            intro hlt
            simp only [popcountAux, Nat.testBit_or, testBit_one_shiftLeft]
            by_cases hm : i2 = m
            · subst hm; simp
            · have := ihm (by omega); cases ((i1 == m) || (i2 == m)) <;> simp <;> omega
        have := hpos i1 (by omega)
        omega
      · by_cases heq2 : i2 = n
        · subst heq2
          simp only [beq_self_eq_true, Bool.or_true, ↓reduceIte]
          have hpos : ∀ m, i1 < m → 1 ≤ popcountAux ((1 <<< i1) ||| (1 <<< i2)) m := by
            intro m
            induction m with
            | zero => intro h; omega
            | succ m ihm =>
              intro hlt
              simp only [popcountAux, Nat.testBit_or, testBit_one_shiftLeft]
              by_cases hm : i1 = m
              · subst hm; simp
              · have := ihm (by omega); cases ((i1 == m) || (i2 == m)) <;> simp <;> omega
          have := hpos i2 (by omega)
          omega
        · have := ihn (by omega) (by omega)
          cases ((i1 == n) || (i2 == n)) <;> simp <;> omega
  exact hcount k hi1 hi2

/-- Core popcount accounting on `[0, n)` for any `k`-bit mask `m`:
    `sumPopAux k m n + fbit m 0 ≥ countMaskAux m (fun _ => true) n + excess`
    where we express directly:
    1. If `m` has NO element `s < n` with `popcountAux s k ≥ 2`, then
       `countMaskAux m (fun _ => true) n ≤ sumPopAux k m n + 1` AND
       if `sumPopAux k m n < countMaskAux m (fun _ => true) n`, then `m.testBit 0 = true` and
       no `s < n` in `m` has `popcountAux s k ≥ 2`! -/
private theorem sumPopAux_ge_countMaskAux_sub (k m n : Nat) (hn : n ≤ 1 <<< k) :
    countMaskAux m (fun _ => true) n ≤ sumPopAux k m n + fbit m 0 := by
  induction n with
  | zero => simp [countMaskAux, sumPopAux]
  | succ n ih =>
    simp only [countMaskAux, sumPopAux]
    cases hb : m.testBit n
    · simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte, Nat.add_zero]
      exact ih (by omega)
    · simp only [Bool.and_true, ↓reduceIte]
      by_cases hn0 : n = 0
      · subst hn0
        have hf0 : fbit m 0 = 1 := (fbit_eq_one_iff m 0).2 hb
        simp only [countMaskAux, sumPopAux]
        omega
      · have hp := popcountAux_pos_of_ne_zero (k := k) (s := n) (by omega) hn0
        have := ih (by omega)
        omega

/-- Strict surplus: if some `s < n` in `m` has `2 ≤ popcountAux s k`, then
    `countMaskAux m (fun _ => true) n + (popcountAux s k - 1) ≤ sumPopAux k m n + fbit m 0`. -/
private theorem sumPopAux_surplus_one (k m n s0 : Nat) (hn : n ≤ 1 <<< k)
    (hs0 : s0 < n) (hm0 : m.testBit s0 = true) (hp0 : 2 ≤ popcountAux s0 k) :
    countMaskAux m (fun _ => true) n + (popcountAux s0 k - 1) ≤ sumPopAux k m n + fbit m 0 := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [countMaskAux, sumPopAux]
    by_cases hsn : s0 = n
    · subst hsn
      simp only [hm0, Bool.and_true, ↓reduceIte]
      have hbase := sumPopAux_ge_countMaskAux_sub k m s0 (by omega)
      omega
    · have hlt : s0 < n := by omega
      have hih := ih (by omega) hlt
      cases hb : m.testBit n
      · simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte, Nat.add_zero]
        exact hih
      · simp only [Bool.and_true, ↓reduceIte]
        have hne0 : n ≠ 0 := by omega
        have hp := popcountAux_pos_of_ne_zero (k := k) (s := n) (by omega) hne0
        omega

/-- Two distinct surplus elements `s0 < s1 < n` give additive surplus. -/
private theorem sumPopAux_surplus_two (k m n s0 s1 : Nat) (hn : n ≤ 1 <<< k)
    (hs0 : s0 < s1) (hs1 : s1 < n) (hm0 : m.testBit s0 = true) (hm1 : m.testBit s1 = true)
    (hp0 : 2 ≤ popcountAux s0 k) (hp1 : 2 ≤ popcountAux s1 k) :
    countMaskAux m (fun _ => true) n + (popcountAux s0 k - 1) + (popcountAux s1 k - 1) ≤
      sumPopAux k m n + fbit m 0 := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [countMaskAux, sumPopAux]
    by_cases hsn : s1 = n
    · subst hsn
      simp only [hm1, Bool.and_true, ↓reduceIte]
      have hbase := sumPopAux_surplus_one k m s1 s0 (by omega) hs0 hm0 hp0
      omega
    · have hlt : s1 < n := by omega
      have hih := ih (by omega) hlt
      cases hb : m.testBit n
      · simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte, Nat.add_zero]
        exact hih
      · simp only [Bool.and_true, ↓reduceIte]
        have hne0 : n ≠ 0 := by omega
        have hp := popcountAux_pos_of_ne_zero (k := k) (s := n) (by omega) hne0
        omega

/-- If `m` has at most ONE element of `popcountAux s k = 1` below `n`, then
    `2 * countMaskAux m (fun _ => true) n ≤ sumPopAux k m n + 3`. -/
private theorem two_count_le_sumPop_add3 (k m n : Nat) (hn : n ≤ 1 <<< k)
    (h1 : ∀ s1 s2, s1 < n → s2 < n → m.testBit s1 = true → m.testBit s2 = true →
      popcountAux s1 k = 1 → popcountAux s2 k = 1 → s1 = s2) :
    2 * countMaskAux m (fun _ => true) n ≤ sumPopAux k m n + 3 := by
  -- Track whether a `popcount = 1` element appears below `n`:
  have hgen : ∀ j, j ≤ n →
      2 * countMaskAux m (fun _ => true) j ≤
        sumPopAux k m j + 2 * fbit m 0 +
          (if ∃ s < j, m.testBit s = true ∧ popcountAux s k = 1 then 1 else 0) := by
    intro j hj
    induction j with
    | zero => simp [countMaskAux, sumPopAux]
    | succ j ih =>
      simp only [countMaskAux, sumPopAux]
      cases hb : m.testBit j
      · simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte, Nat.add_zero]
        have hprev := ih (by omega)
        by_cases hex : ∃ s < j, m.testBit s = true ∧ popcountAux s k = 1
        · have hex' : ∃ s < j + 1, m.testBit s = true ∧ popcountAux s k = 1 := by
            obtain ⟨s, hs, hm, hp⟩ := hex; exact ⟨s, by omega, hm, hp⟩
          simp only [hex, hex', ↓reduceIte] at hprev ⊢; omega
        · simp only [hex, ↓reduceIte] at hprev
          by_cases hex' : ∃ s < j + 1, m.testBit s = true ∧ popcountAux s k = 1
          · simp only [hex', ↓reduceIte]; omega
          · simp only [hex', ↓reduceIte]; omega
      · simp only [Bool.and_true, ↓reduceIte]
        by_cases hj0 : j = 0
        · subst hj0
          have hf0 : fbit m 0 = 1 := (fbit_eq_one_iff m 0).2 hb
          simp only [countMaskAux, sumPopAux]
          omega
        · have hp_pos := popcountAux_pos_of_ne_zero (k := k) (s := j) (by omega) hj0
          have hprev := ih (by omega)
          by_cases hp1 : popcountAux j k = 1
          · have hno_prev : ¬ ∃ s < j, m.testBit s = true ∧ popcountAux s k = 1 := by
              intro ⟨s, hs, hms, hps⟩
              have heq := h1 s j (by omega) (by omega) hms hb hps hp1
              omega
            have hex' : ∃ s < j + 1, m.testBit s = true ∧ popcountAux s k = 1 :=
              ⟨j, by omega, hb, hp1⟩
            simp only [hno_prev, ↓reduceIte] at hprev
            simp only [hex', ↓reduceIte, hp1]
            omega
          · have hp2 : 2 ≤ popcountAux j k := by omega
            by_cases hex : ∃ s < j, m.testBit s = true ∧ popcountAux s k = 1
            · have hex' : ∃ s < j + 1, m.testBit s = true ∧ popcountAux s k = 1 := by
                obtain ⟨s, hs, hm, hp⟩ := hex; exact ⟨s, by omega, hm, hp⟩
              simp only [hex, hex', ↓reduceIte] at hprev ⊢; omega
            · simp only [hex, ↓reduceIte] at hprev
              by_cases hex' : ∃ s < j + 1, m.testBit s = true ∧ popcountAux s k = 1
              · simp only [hex', ↓reduceIte]; omega
              · simp only [hex', ↓reduceIte]; omega
  have h := hgen n (Nat.le_refl n)
  have hf0 := fbit_le_one m 0
  split at h <;> omega

/-! ### Universal ALL-`k` Fiber Inequality (`2 * r ≤ I + 4`) -/

/-- For EVERY `k : Nat` and EVERY union-closed fiber `m` on `[k]` (with or without `[k]`),
    `2 * fiberSize k m ≤ fiberInc k m + 4`.
    Sharp at the 2-cube `{∅, {a}, {b}, {a,b}}` (`r = 4, I = 4`). -/
theorem uc_all_I_2r_ge_neg4 : ∀ (k m : Nat), IsFiberUC k m →
    2 * fiberSize k m ≤ fiberInc k m + 4 := by
  intro k
  induction k with
  | zero =>
    intro m _
    unfold fiberSize countMaskAux
    rw [fiberInc_eq_sumPop]
    simp only [Nat.shiftLeft_zero, countMaskAux, sumPopAux, popcountAux]
    cases m.testBit 0 <;> simp
  | succ k ih =>
    intro m huc
    let m0 := m
    let m1 := m >>> (1 <<< k)
    have huc0 : IsFiberUC k m0 := uc_split0 huc
    have huc1 : IsFiberUC k m1 := uc_split1 huc
    have hsz := fiberSize_split k m
    have hinc := fiberInc_split k m
    change fiberSize (k + 1) m = fiberSize k m0 + fiberSize k m1 at hsz
    change fiberInc (k + 1) m = fiberInc k m0 + fiberInc k m1 + fiberSize k m1 at hinc
    by_cases h1 : fiberSize k m1 ≤ fiberInc k m1
    · have h0 := ih m0 huc0
      omega
    · -- `fiberInc k m1 < fiberSize k m1`:
      -- Then `m1.testBit 0 = true` AND `m1` has NO element with `popcount ≥ 2`!
      have hbase := sumPopAux_ge_countMaskAux_sub k m1 (1 <<< k) (Nat.le_refl _)
      rw [← fiberInc_eq_sumPop] at hbase
      change fiberSize k m1 ≤ fiberInc k m1 + fbit m1 0 at hbase
      have hf0 : fbit m1 0 = 1 := by have := fbit_le_one m1 0; omega
      have hm1_0 : m1.testBit 0 = true := (fbit_eq_one_iff m1 0).1 hf0
      have hno2 : ∀ s < 1 <<< k, m1.testBit s = true → popcountAux s k < 2 := by
        intro s hs hms
        by_cases h2 : 2 ≤ popcountAux s k
        · have hsur := sumPopAux_surplus_one k m1 (1 <<< k) s (Nat.le_refl _) hs hms h2
          rw [← fiberInc_eq_sumPop] at hsur
          change fiberSize k m1 + (popcountAux s k - 1) ≤ fiberInc k m1 + fbit m1 0 at hsur
          omega
        · omega
      -- Since `m1` is UC and has no `popcount ≥ 2`, `m1` has at most ONE `popcount = 1` element!
      have hsub : ∀ s < 1 <<< k, m0.testBit s = true → m1.testBit s = true :=
        split0_sub_split1 huc hm1_0
      have hone0 : ∀ s1 s2, s1 < 1 <<< k → s2 < 1 <<< k →
          m0.testBit s1 = true → m0.testBit s2 = true →
          popcountAux s1 k = 1 → popcountAux s2 k = 1 → s1 = s2 := by
        intro s1 s2 hs1 hs2 hm01 hm02 hp1 hp2
        by_cases hne : s1 = s2
        · exact hne
        · have h11 := hsub s1 hs1 hm01
          have h12 := hsub s2 hs2 hm02
          have hor_mem := huc1 s1 s2 hs1 hs2 h11 h12
          have hor_lt : (s1 ||| s2) < 1 <<< k := by
            rw [one_shiftLeft_eq_two_pow] at hs1 hs2 ⊢
            exact Nat.or_lt_two_pow hs1 hs2
          have hlt2 := hno2 (s1 ||| s2) hor_lt hor_mem
          have hge2 := popcountAux_or_ge2 hs1 hs2 hp1 hp2 hne
          omega
      have h0_le3 := two_count_le_sumPop_add3 k m0 (1 <<< k) (Nat.le_refl _) hone0
      rw [← fiberInc_eq_sumPop] at h0_le3
      change 2 * fiberSize k m0 ≤ fiberInc k m0 + 3 at h0_le3
      omega

/-! ### Universal ALL-`k ≥ 6` Top-Fiber Theorem (`μ_6 = 1/3`) -/

/-- For EVERY `k ≥ 6` and EVERY union-closed fiber `m` on `[k]` containing `[k]`,
    `2 * fiberSize k m ≤ fiberInc k m`.
    Sharp at `k = 6` (`2^{{a,b}} ∪ {[6]}` has `r = 5, I = 10`, `μ_6 = 1/3`). -/
theorem k_ge_6_fiber_bound (k m : Nat) (hk : 6 ≤ k)
    (huc : IsFiberUC k m) (htop : m.testBit (topMask k) = true) :
    2 * fiberSize k m ≤ fiberInc k m := by
  cases k with
  | zero => omega
  | succ n =>
    have hn5 : 5 ≤ n := by omega
    let m0 := m
    let m1 := m >>> (1 <<< n)
    have huc0 : IsFiberUC n m0 := uc_split0 huc
    have huc1 : IsFiberUC n m1 := uc_split1 huc
    have htop1 : m1.testBit (topMask n) = true := by
      rw [← testBit_top_split n m]; exact htop
    have hsz := fiberSize_split n m
    have hinc := fiberInc_split n m
    change fiberSize (n + 1) m = fiberSize n m0 + fiberSize n m1 at hsz
    change fiberInc (n + 1) m = fiberInc n m0 + fiberInc n m1 + fiberSize n m1 at hinc
    -- `topMask n ∈ m1` has `popcountAux (topMask n) n = n ≥ 5`!
    have hsur_top := sumPopAux_surplus_one n m1 (1 <<< n) (topMask n)
      (Nat.le_refl _) (topMask_lt n) htop1 (by rw [popcountAux_topMask]; omega)
    rw [popcountAux_topMask, ← fiberInc_eq_sumPop] at hsur_top
    change fiberSize n m1 + (n - 1) ≤ fiberInc n m1 + fbit m1 0 at hsur_top
    by_cases hge4 : fiberSize n m1 + 4 ≤ fiberInc n m1
    · have h0 := uc_all_I_2r_ge_neg4 n m0 huc0
      omega
    · -- `fiberInc n m1 < fiberSize n m1 + 4`, while `fiberSize n m1 + (n - 1) ≤ fiberInc n m1 + fbit m1 0`
      -- and `n ≥ 5`: therefore `fbit m1 0 = 1`, `fiberSize n m1 + 3 ≤ fiberInc n m1`,
      -- AND `m1` has NO element `s < topMask n` with `2 ≤ popcountAux s n`!
      have hf0 : fbit m1 0 = 1 := by have := fbit_le_one m1 0; omega
      have hm1_0 : m1.testBit 0 = true := (fbit_eq_one_iff m1 0).1 hf0
      have hge3 : fiberSize n m1 + 3 ≤ fiberInc n m1 := by omega
      have hno_mid : ∀ s < topMask n, m1.testBit s = true → popcountAux s n < 2 := by
        intro s hs hms
        by_cases h2 : 2 ≤ popcountAux s n
        · have hsur2 := sumPopAux_surplus_two n m1 (1 <<< n) s (topMask n)
            (Nat.le_refl _) hs (topMask_lt n) hms htop1 h2 (by rw [popcountAux_topMask]; omega)
          rw [popcountAux_topMask, ← fiberInc_eq_sumPop] at hsur2
          change fiberSize n m1 + (popcountAux s n - 1) + (n - 1) ≤ fiberInc n m1 + fbit m1 0 at hsur2
          omega
        · omega
      -- Since `m1` is UC and has no `s < topMask n` with `popcount ≥ 2`, `m1` has at most ONE `popcount = 1`!
      -- (Any two distinct singletons OR to `s1 ||| s2` with `popcount = 2 < 5 ≤ n`, so `s1 ||| s2 < topMask n`!)
      have hsub : ∀ s < 1 <<< n, m0.testBit s = true → m1.testBit s = true :=
        split0_sub_split1 huc hm1_0
      have hone0 : ∀ s1 s2, s1 < 1 <<< n → s2 < 1 <<< n →
          m0.testBit s1 = true → m0.testBit s2 = true →
          popcountAux s1 n = 1 → popcountAux s2 n = 1 → s1 = s2 := by
        intro s1 s2 hs1 hs2 hm01 hm02 hp1 hp2
        by_cases hne : s1 = s2
        · exact hne
        · have h11 := hsub s1 hs1 hm01
          have h12 := hsub s2 hs2 hm02
          have hor_mem := huc1 s1 s2 hs1 hs2 h11 h12
          have hor_lt : (s1 ||| s2) < 1 <<< n := by
            rw [one_shiftLeft_eq_two_pow] at hs1 hs2 ⊢
            exact Nat.or_lt_two_pow hs1 hs2
          have hge2 := popcountAux_or_ge2 hs1 hs2 hp1 hp2 hne
          -- Check `s1 ||| s2 ≠ topMask n` because `popcount (s1 ||| s2) ≤ 2 < 5 ≤ n`:
          have hor_ne_top : (s1 ||| s2) ≠ topMask n := by
            intro heq
            -- `popcountAux (s1 ||| s2) n ≤ popcountAux s1 n + popcountAux s2 n = 2`!
            have hle_add : ∀ j, popcountAux (s1 ||| s2) j ≤ popcountAux s1 j + popcountAux s2 j := by
              intro j
              induction j with
              | zero => simp [popcountAux]
              | succ j ihj =>
                simp only [popcountAux, Nat.testBit_or]
                cases s1.testBit j <;> cases s2.testBit j <;> simp <;> omega
            have hle2 := hle_add n
            rw [heq, popcountAux_topMask] at hle2
            omega
          have hor_lt_top : (s1 ||| s2) < topMask n := by
            unfold topMask at hor_ne_top ⊢
            omega
          have hlt2 := hno_mid (s1 ||| s2) hor_lt_top hor_mem
          omega
      have h0_le3 := two_count_le_sumPop_add3 n m0 (1 <<< n) (Nat.le_refl _) hone0
      rw [← fiberInc_eq_sumPop] at h0_le3
      change 2 * fiberSize n m0 ≤ fiberInc n m0 + 3 at h0_le3
      omega

/-! ### Generic End-to-End Global WP2 Inequalities for Arbitrary `k ≥ 1` -/

/-- General global WP2 inequality over ANY minimal avoiding `k`-set `u`:
    `3 * (∑_{w ∈ rest} keyWeight x w * fiberInc k F_w) + 3 * k * b + 9 * k + k * (N % 3) ≤ 4 * k * N`,
    and `3 * N ≤ 2 * b + 6 + ∑_{w ∈ rest} keyWeight x w * fiberSize k F_w`. -/
theorem global_wp2_k_bounds (F : List Nat) (x : Nat) (u : List Nat)
    (hnd : F.Nodup) (huc : UnionClosed F) (hk : 1 ≤ u.length)
    (hx : x ∉ u) (hU : maskOfList u ∈ F)
    (hmin : ∀ r, r ∈ F → r.testBit x = false → r ≠ 0 →
      (r &&& maskOfList u) = r → r = maskOfList u)
    (hmax : ∀ y, y ∈ u → deg F x ≥ deg F y)
    (hfail : ∀ y, y ∈ u → 3 * wp2Loss2N F x y ≥ 2 * F.length) :
    (3 * F.length ≤ 2 * deg F x + 6 +
      ((nonzeroKeys F u).map (fun w =>
        keyWeight x w * fiberSize u.length (fiberMask F (maskOfList u) u w))).sum) ∧
    (3 * ((nonzeroKeys F u).map (fun w =>
        keyWeight x w * fiberInc u.length (fiberMask F (maskOfList u) u w))).sum +
      3 * u.length * deg F x + 9 * u.length + u.length * (F.length % 3) ≤
      4 * u.length * F.length) := by
  let keys := dedup (F.map (outsideKey (maskOfList u)))
  have hk_nd : keys.Nodup := nodup_dedup _
  have hcov : ∀ r, r ∈ F → outsideKey (maskOfList u) r ∈ keys := by
    intro r hr
    exact (mem_dedup _ _).2 (List.mem_map.2 ⟨r, hr, rfl⟩)
  have h0_mem : 0 ∈ keys := by
    have := hcov (maskOfList u) hU
    rw [outsideKey_self] at this
    exact this
  have h0_top : (fiberMask F (maskOfList u) u 0).testBit (topMask u.length) = true :=
    fiberMask_hasTop F u huc hU 0 ⟨maskOfList u, hU, outsideKey_self _⟩
  have h0_bds := bottom_fiber_bounds u.length (fiberMask F (maskOfList u) u 0) hk h0_top
    (fiberMask_bottom_minimal F x u hx hmin)
  have hsz := sum_weight_fiberSize F keys x u hnd hk_nd hx hcov
  have hinc := sum_weight_fiberInc F keys x u hnd hk_nd hx hcov
  have hsz_split := sum_map_extract keys 0 hk_nd h0_mem
    (fun w => keyWeight x w * fiberSize u.length (fiberMask F (maskOfList u) u w))
  have hinc_split := sum_map_extract keys 0 hk_nd h0_mem
    (fun w => keyWeight x w * fiberInc u.length (fiberMask F (maskOfList u) u w))
  have hw0 : keyWeight x 0 = 3 := by unfold keyWeight; simp
  have hrest_def : keys.filter (fun w => decide (w ≠ 0)) = nonzeroKeys F u := rfl
  rw [hw0, hrest_def] at hsz_split hinc_split
  rw [h0_bds.2] at hinc_split
  -- Upper bound on `∑_{y ∈ u} weightedScore F x y` with exact `N % 3` tightening:
  have hsum_ws : ∀ (l : List Nat), (∀ y, y ∈ l → y ∈ u) →
      3 * (l.map (weightedScore F x)).sum + 3 * l.length * deg F x + l.length * (F.length % 3) ≤
        4 * l.length * F.length := by
    intro l hl
    induction l with
    | nil => simp
    | cons y t iht =>
      have hy : y ∈ u := hl y List.mem_cons_self
      have hws : 3 * (deg F x + weightedScore F x y) ≤ 4 * F.length :=
        (wp2_ge_third_iff F x y (hmax y hy)).1 (hfail y hy)
      have htight : 3 * (deg F x + weightedScore F x y) + F.length % 3 ≤ 4 * F.length := by omega
      have ht := iht (fun z hz => hl z (List.mem_cons_of_mem y hz))
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      have h1 : 3 * (t.length + 1) * deg F x = 3 * t.length * deg F x + 3 * deg F x := by
        rw [Nat.mul_add, Nat.add_mul]
      have h2 : (t.length + 1) * (F.length % 3) = t.length * (F.length % 3) + F.length % 3 := by
        rw [Nat.add_mul]; omega
      have h3 : 4 * (t.length + 1) * F.length = 4 * t.length * F.length + 4 * F.length := by
        rw [Nat.mul_add, Nat.add_mul]
      omega
  have hu_ws := hsum_ws u (fun _ h => h)
  change (keys.map (fun w => keyWeight x w * fiberInc u.length (fiberMask F (maskOfList u) u w))).sum =
      (u.map (weightedScore F x)).sum at hinc
  rw [hsz_split] at hsz
  rw [hinc_split] at hinc
  constructor
  · omega
  · omega

/-! ### End-to-End `k = 5` WP2 Theorem (`21*b + 63 + 25*(N%3) ≤ 19*N`) -/

/-- End-to-End `k = 5` Weighted P2 Theorem:
    For ANY finite union-closed family `F` with minimal nonempty avoiding set `u` of size `5`,
    if `x ∉ u` maximizes degree on `u` and fails WP2 on `u`, then
    `21 * deg F x + 63 + 25 * (F.length % 3) ≤ 19 * F.length`. -/
theorem k5_end_to_end_wp2 (F : List Nat) (x : Nat) (u : List Nat)
    (hnd : F.Nodup) (huc : UnionClosed F) (hu_len : u.length = 5)
    (hx : x ∉ u) (hU : maskOfList u ∈ F)
    (hmin : ∀ r, r ∈ F → r.testBit x = false → r ≠ 0 →
      (r &&& maskOfList u) = r → r = maskOfList u)
    (hmax : ∀ y, y ∈ u → deg F x ≥ deg F y)
    (hfail : ∀ y, y ∈ u → 3 * wp2Loss2N F x y ≥ 2 * F.length) :
    21 * deg F x + 63 + 25 * (F.length % 3) ≤ 19 * F.length := by
  have ⟨hsz, hinc⟩ := global_wp2_k_bounds F x u hnd huc (by omega) hx hU hmin hmax hfail
  rw [hu_len] at hsz hinc
  have hfib : 9 * ((nonzeroKeys F u).map (fun w =>
        keyWeight x w * fiberSize 5 (fiberMask F (maskOfList u) u w))).sum ≤
      5 * ((nonzeroKeys F u).map (fun w =>
        keyWeight x w * fiberInc 5 (fiberMask F (maskOfList u) u w))).sum := by
    rw [← sum_map_mul_left, ← sum_map_mul_left]
    apply sum_map_le
    intro w hw
    have hw_keys : w ∈ dedup (F.map (outsideKey (maskOfList u))) := (List.mem_filter.1 hw).1
    have hne : ∃ r, r ∈ F ∧ outsideKey (maskOfList u) r = w :=
      List.mem_map.1 ((mem_dedup _ _).1 hw_keys)
    have huc_w : IsFiberUC 5 (fiberMask F (maskOfList u) u w) := by
      rw [← hu_len]; exact fiberMask_uc F u huc w
    have htop_w : (fiberMask F (maskOfList u) u w).testBit 31 = true := by
      have ht := fiberMask_hasTop F u huc hU w hne
      rw [hu_len] at ht
      exact ht
    have h5 := k5_fiber_bound (fiberMask F (maskOfList u) u w) huc_w htop_w
    have := Nat.mul_le_mul_left (keyWeight x w) h5
    rw [← Nat.mul_assoc, ← Nat.mul_assoc, Nat.mul_comm (keyWeight x w) 9,
        Nat.mul_comm (keyWeight x w) 5, Nat.mul_assoc, Nat.mul_assoc] at this
    exact this
  omega

/-! ### End-to-End `k = 6` WP2 Boundary Theorem (`b + 3 + (N%3) ≤ N`) -/

/-- End-to-End `k = 6` Weighted P2 Boundary Theorem:
    For ANY finite union-closed family `F` with minimal nonempty avoiding set `u` of size `6`,
    if `x ∉ u` maximizes degree on `u` and fails WP2 on `u`, then
    `deg F x + 3 + (F.length % 3) ≤ F.length`. -/
theorem k6_end_to_end_wp2 (F : List Nat) (x : Nat) (u : List Nat)
    (hnd : F.Nodup) (huc : UnionClosed F) (hu_len : u.length = 6)
    (hx : x ∉ u) (hU : maskOfList u ∈ F)
    (hmin : ∀ r, r ∈ F → r.testBit x = false → r ≠ 0 →
      (r &&& maskOfList u) = r → r = maskOfList u)
    (hmax : ∀ y, y ∈ u → deg F x ≥ deg F y)
    (hfail : ∀ y, y ∈ u → 3 * wp2Loss2N F x y ≥ 2 * F.length) :
    deg F x + 3 + (F.length % 3) ≤ F.length := by
  have ⟨hsz, hinc⟩ := global_wp2_k_bounds F x u hnd huc (by omega) hx hU hmin hmax hfail
  rw [hu_len] at hsz hinc
  have hfib : 2 * ((nonzeroKeys F u).map (fun w =>
        keyWeight x w * fiberSize 6 (fiberMask F (maskOfList u) u w))).sum ≤
      ((nonzeroKeys F u).map (fun w =>
        keyWeight x w * fiberInc 6 (fiberMask F (maskOfList u) u w))).sum := by
    rw [← sum_map_mul_left]
    apply sum_map_le
    intro w hw
    have hw_keys : w ∈ dedup (F.map (outsideKey (maskOfList u))) := (List.mem_filter.1 hw).1
    have hne : ∃ r, r ∈ F ∧ outsideKey (maskOfList u) r = w :=
      List.mem_map.1 ((mem_dedup _ _).1 hw_keys)
    have huc_w : IsFiberUC 6 (fiberMask F (maskOfList u) u w) := by
      rw [← hu_len]; exact fiberMask_uc F u huc w
    have htop_w : (fiberMask F (maskOfList u) u w).testBit (topMask 6) = true := by
      have ht := fiberMask_hasTop F u huc hU w hne
      rw [hu_len] at ht
      exact ht
    have h6 := k_ge_6_fiber_bound 6 (fiberMask F (maskOfList u) u w) (by omega) huc_w htop_w
    have := Nat.mul_le_mul_left (keyWeight x w) h6
    rw [← Nat.mul_assoc, Nat.mul_comm (keyWeight x w) 2, Nat.mul_assoc] at this
    exact this
  omega

end Frankl
