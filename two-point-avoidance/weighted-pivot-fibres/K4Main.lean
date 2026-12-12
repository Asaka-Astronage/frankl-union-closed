import K4Fibers

/-!
# K4Main.lean
End-to-end formal theorems on arbitrary finite union-closed families `F : List Nat`
with minimal nonempty avoiding row `U = maskOfList u` of size `4`:

1. `k4_global_slack_identity`:
   Exact global slack identity connecting `totalSlack` to `2 * N - 3 * b` and `N % 3`,
   using ONLY `∀ y ∈ u, 3 * wp2Loss2N F x y ≥ 2 * N`.
2. `k4_end_to_end_researchV2`:
   Closes all 3 formalization gaps of `ResearchV2` on arbitrary general UC families:
   `3 * deg F x + 12 + 5 * (F.length % 3) ≤ 2 * F.length`.
3. `k4_end_to_end_27`:
   Using the full Weighted P2 failure hypothesis `∀ v, v ≠ x → 3 * wp2Loss2N F x v ≥ 2 * N`
   and our zero-entropy inter-fiber join exclusion (`|G_join| ≤ 2` contradiction), proves
   for ALL `F.length ≥ 877`:
   `3 * deg F x + 27 + 5 * (F.length % 3) ≤ 2 * F.length`.
-/

namespace Frankl

/-! ### Generic List & Deduplication Helpers -/

def dedup : List Nat → List Nat
  | [] => []
  | a :: t => if a ∈ t then dedup t else a :: dedup t

theorem mem_dedup (l : List Nat) (a : Nat) : a ∈ dedup l ↔ a ∈ l := by
  induction l with
  | nil => simp [dedup]
  | cons x t ih =>
    simp only [dedup]
    by_cases h : x ∈ t
    · rw [ite_eq_left h, ih]
      constructor
      · intro ha; exact List.mem_cons_of_mem x ha
      · intro ha
        rcases List.mem_cons.1 ha with rfl | ht
        · exact h
        · exact ht
    · rw [ite_eq_right h, List.mem_cons, List.mem_cons, ih]

theorem nodup_dedup (l : List Nat) : (dedup l).Nodup := by
  induction l with
  | nil => simp [dedup]
  | cons x t ih =>
    simp only [dedup]
    by_cases h : x ∈ t
    · rw [ite_eq_left h]; exact ih
    · rw [ite_eq_right h, List.nodup_cons]
      exact ⟨fun hmem => h ((mem_dedup t x).1 hmem), ih⟩

theorem sum_map_add (l : List Nat) (f g : Nat → Nat) :
    (l.map (fun w => f w + g w)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a t ih => simp [ih]; omega

theorem sum_map_mul_left (l : List Nat) (c : Nat) (f : Nat → Nat) :
    (l.map (fun w => c * f w)).sum = c * (l.map f).sum := by
  induction l with
  | nil => simp
  | cons a t ih => simp [ih, Nat.mul_add]

theorem sum_map_le (l : List Nat) (f g : Nat → Nat) (h : ∀ w, w ∈ l → f w ≤ g w) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons]
    have ha := h a List.mem_cons_self
    have ht := ih (fun w hw => h w (List.mem_cons_of_mem a hw))
    omega

theorem sum_map_congr (l : List Nat) (f g : Nat → Nat) (h : ∀ w, w ∈ l → f w = g w) :
    (l.map f).sum = (l.map g).sum := by
  rw [List.map_congr_left h]

theorem sum_map_filter_split (l : List Nat) (p : Nat → Bool) (f : Nat → Nat) :
    (l.map f).sum = ((l.filter p).map f).sum + ((l.filter (fun w => !p w)).map f).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    cases hp : p a <;> simp [List.filter, hp, ih] <;> omega

theorem sum_map_filter_le (l : List Nat) (p : Nat → Bool) (f : Nat → Nat) :
    ((l.filter p).map f).sum ≤ (l.map f).sum := by
  have h := sum_map_filter_split l p f
  omega

theorem sum_map_extract (l : List Nat) (a : Nat) (hnd : l.Nodup) (ha : a ∈ l) (f : Nat → Nat) :
    (l.map f).sum = f a + ((l.filter (fun w => decide (w ≠ a))).map f).sum := by
  induction l with
  | nil => cases ha
  | cons x t ih =>
    rw [List.nodup_cons] at hnd
    rcases List.mem_cons.1 ha with rfl | ht
    · have hfilt : t.filter (fun w => decide (w ≠ a)) = t := by
        rw [List.filter_eq_self]
        intro w hw
        have hne : w ≠ a := fun h => hnd.1 (h ▸ hw)
        simp [hne]
      simp only [List.map_cons, List.sum_cons, List.filter]
      have hff : decide (a ≠ a) = false := by simp
      rw [hff, hfilt]
    · have hne : x ≠ a := fun h => hnd.1 (h ▸ ht)
      simp only [List.map_cons, List.sum_cons, List.filter, decide_eq_true hne, ih hnd.2 ht]
      omega

theorem sum_map_ge_mem (l : List Nat) (a : Nat) (ha : a ∈ l) (f : Nat → Nat) :
    f a ≤ (l.map f).sum := by
  induction l with
  | nil => cases ha
  | cons x t ih =>
    rcases List.mem_cons.1 ha with rfl | ht
    · simp
    · have := ih ht; simp; omega

theorem sum_map_const (l : List Nat) (c : Nat) :
    (l.map (fun _ => c)).sum = c * l.length := by
  induction l with
  | nil => simp
  | cons a t ih => simp [ih, Nat.mul_succ]; omega

/-! ### Boolean Test for Tight `[4]` Fibers & Fiber Slack -/

@[inline] def eqMask4b (m t : Nat) : Bool := (m % 65536) == t

theorem eqMask4b_iff (m t : Nat) (ht : t < 65536) :
    eqMask4b m t = true ↔ eqMask4 m t := by
  unfold eqMask4b eqMask4
  simp only [beq_iff_eq]
  constructor
  · intro h s hs
    have h1 : (m % 65536).testBit s = m.testBit s := by
      have h6 : (65536 : Nat) = 2 ^ 16 := rfl
      rw [h6, Nat.testBit_mod_two_pow]
      simp [hs]
    rw [← h1, h]
  · intro h
    apply Nat.eq_of_testBit_eq
    intro s
    have h6 : (65536 : Nat) = 2 ^ 16 := rfl
    rw [h6, Nat.testBit_mod_two_pow]
    by_cases hs : s < 16
    · simp [hs, h s hs]
    · have ht0 : t.testBit s = false := by
        apply Nat.testBit_lt_two_pow
        have hpow : 2 ^ 16 ≤ 2 ^ s := Nat.pow_le_pow_right (by omega) (by omega)
        omega
      simp [hs, ht0]

@[inline] def isTight4b (m : Nat) : Bool :=
  eqMask4b m T01 || eqMask4b m T02 || eqMask4b m T03 ||
  eqMask4b m T12 || eqMask4b m T13 || eqMask4b m T23

theorem isTight4b_iff (m : Nat) : isTight4b m = true ↔ isTight4 m := by
  unfold isTight4b isTight4
  simp only [Bool.or_eq_true,
    eqMask4b_iff m T01 (by decide), eqMask4b_iff m T02 (by decide),
    eqMask4b_iff m T03 (by decide), eqMask4b_iff m T12 (by decide),
    eqMask4b_iff m T13 (by decide), eqMask4b_iff m T23 (by decide), or_assoc]

@[inline] def fiberSlack4 (m : Nat) : Nat := 5 * fiberInc 4 m - 8 * fiberSize 4 m

theorem fiberSlack4_eq_zero_iff (m : Nat) (huc : IsFiberUC 4 m) (htop : m.testBit 15 = true) :
    fiberSlack4 m = 0 ↔ isTight4 m := by
  have hge := uc4_top_slack_nonneg m huc htop
  unfold fiberSlack4
  constructor
  · intro h0
    have heq : 8 * fiberSize 4 m = 5 * fiberInc 4 m := by omega
    exact (uc4_tight_iff m huc htop).1 heq
  · intro ht
    have heq := (uc4_tight_iff m huc htop).2 ht
    omega

theorem fiberSize4_tight (m : Nat) (ht : isTight4 m) : fiberSize 4 m = 5 := by
  have hf : ∀ t, eqMask4 m t → fiberSize 4 m = fiberSize 4 t := by
    intro t heq
    rw [fiberSize4_eq, fiberSize4_eq]
    have hb : ∀ s < 16, fbit m s = fbit t s := fun s hs => by unfold fbit; rw [heq s hs]
    rw [hb 0 (by omega), hb 1 (by omega), hb 2 (by omega), hb 3 (by omega),
        hb 4 (by omega), hb 5 (by omega), hb 6 (by omega), hb 7 (by omega),
        hb 8 (by omega), hb 9 (by omega), hb 10 (by omega), hb 11 (by omega),
        hb 12 (by omega), hb 13 (by omega), hb 14 (by omega), hb 15 (by omega)]
  rcases ht with h | h | h | h | h | h <;> rw [hf _ h] <;> decide

theorem fiberBitInc4_tight_val (m t : Nat) (i : Nat) (heq : eqMask4 m t) (hi : i < 4) :
    fiberBitInc 4 m i = fiberBitInc 4 t i := by
  have hb : ∀ s < 16, fbit m s = fbit t s := fun s hs => by unfold fbit; rw [heq s hs]
  match i with
  | 0 =>
    rw [fiberBitInc4_0, fiberBitInc4_0,
        hb 1 (by omega), hb 3 (by omega), hb 5 (by omega), hb 7 (by omega),
        hb 9 (by omega), hb 11 (by omega), hb 13 (by omega), hb 15 (by omega)]
  | 1 =>
    rw [fiberBitInc4_1, fiberBitInc4_1,
        hb 2 (by omega), hb 3 (by omega), hb 6 (by omega), hb 7 (by omega),
        hb 10 (by omega), hb 11 (by omega), hb 14 (by omega), hb 15 (by omega)]
  | 2 =>
    rw [fiberBitInc4_2, fiberBitInc4_2,
        hb 4 (by omega), hb 5 (by omega), hb 6 (by omega), hb 7 (by omega),
        hb 12 (by omega), hb 13 (by omega), hb 14 (by omega), hb 15 (by omega)]
  | 3 =>
    rw [fiberBitInc4_3, fiberBitInc4_3,
        hb 8 (by omega), hb 9 (by omega), hb 10 (by omega), hb 11 (by omega),
        hb 12 (by omega), hb 13 (by omega), hb 14 (by omega), hb 15 (by omega)]
  | n + 4 => omega

/-- Tight pair-fiber `m` has `m.testBit 0 = true`. -/
theorem tight4_has_zero (m : Nat) (ht : isTight4 m) : m.testBit 0 = true := by
  rcases ht with h | h | h | h | h | h <;> rw [h 0 (by omega)] <;> decide

/-! ### Outside Bit Weight Bound (for arbitrary `v ∉ u`) -/

/-- Sum of `keyWeight x w * fiberSize k F_w` over keys with `w.testBit v = true`
    is bounded by `weightedScore F x v` (for `v ≠ x`, `v ∉ u`) and by `deg F x` (for `v = x`). -/
theorem sum_weight_fiberSize_bit_le (F keys : List Nat) (x : Nat) (u : List Nat)
    (hnd : F.Nodup) (hk_nd : keys.Nodup) (hx : x ∉ u)
    (v : Nat) (hv : v ∉ u) :
    let keys_v := keys.filter (fun w => w.testBit v)
    (keys_v.map (fun w => keyWeight x w * fiberSize u.length (fiberMask F (maskOfList u) u w))).sum ≤
      if v = x then deg F x else weightedScore F x v := by
  -- Every key `w` with `w.testBit v = true` represents rows `r` with `r.testBit v = true`
  have hterm : ∀ w, w.testBit v = true →
      keyWeight x w * fiberSize u.length (fiberMask F (maskOfList u) u w) =
      (if w.testBit x then 1 else 3) *
        (F.filter (fun r => decide (outsideKey (maskOfList u) r = w) && r.testBit v)).length := by
    intro w hwv
    rw [fiberSize_fiberMask F u hnd w]
    unfold keyWeight
    congr 1
    have hfilt : F.filter (fun r => outsideKey (maskOfList u) r == w) =
        F.filter (fun r => decide (outsideKey (maskOfList u) r = w) && r.testBit v) := by
      apply List.filter_congr
      intro r _
      by_cases heq : outsideKey (maskOfList u) r = w
      · have hrv : r.testBit v = true := by
          have := congrArg (fun m => m.testBit v) heq
          rw [outsideKey_testBit_of_not_mem u r v hv, hwv] at this
          exact this
        simp [heq, hrv]
      · simp [heq]
    rw [hfilt]
  -- Now prove by induction on `keys` that for any `L` with `L.Nodup`,
  -- `∑_{w ∈ L} keyWeight x w * |{r ∈ F | key r = w ∧ r.testBit v}| ≤ ...`
  -- Easier: compare directly with `F_v := F.filter (fun r => r.testBit v)`!
  have hsum_le : ∀ (L : List Nat), L.Nodup →
      (∀ w, w ∈ L → w.testBit v = true) →
      (L.map (fun w => (if w.testBit x then 1 else 3) *
        (F.filter (fun r => decide (outsideKey (maskOfList u) r = w) && r.testBit v)).length)).sum ≤
      if v = x then deg F x else weightedScore F x v := by
    intro L hL_nd hL_v
    -- Define `rowW r = if r.testBit v then (if r.testBit x then 1 else 3) else 0`
    -- if `v = x`, `rowW r = if r.testBit x then 1 else 0`, sum over F is `deg F x`!
    -- If `v ≠ x`, `rowW r = if r.testBit v then (if r.testBit x then 1 else 3) else 0`,
    --   sum over F is `3 * avoidHit F x v + pivotHit F x v = weightedScore F x v`!
    have hrow : ∀ (xs : List Nat),
        (L.map (fun w => (if w.testBit x then 1 else 3) *
          (xs.filter (fun r => decide (outsideKey (maskOfList u) r = w) && r.testBit v)).length)).sum ≤
        (xs.map (fun r => if r.testBit v then (if r.testBit x then 1 else 3) else 0)).sum := by
      intro xs
      induction xs with
      | nil =>
        simp only [List.filter_nil, List.length_nil, Nat.mul_zero, List.map_nil, List.sum_nil]
        have hz : (L.map (fun _ => 0)).sum = 0 := by rw [sum_map_const]; omega
        rw [hz]; exact Nat.le_refl 0
      | cons r t iht =>
        simp only [List.map_cons, List.sum_cons]
        have hstep :
            (L.map (fun w => (if w.testBit x then 1 else 3) *
              ((r :: t).filter (fun r' => decide (outsideKey (maskOfList u) r' = w) && r'.testBit v)).length)).sum =
            (L.map (fun w => (if w.testBit x then 1 else 3) *
              (t.filter (fun r' => decide (outsideKey (maskOfList u) r' = w) && r'.testBit v)).length)).sum +
            (L.map (fun w => if decide (outsideKey (maskOfList u) r = w) && r.testBit v then
              (if w.testBit x then 1 else 3) else 0)).sum := by
          rw [← sum_map_add]
          apply sum_map_congr
          intro w _
          cases hcond : (decide (outsideKey (maskOfList u) r = w) && r.testBit v)
          · simp [List.filter, hcond]
          · simp [List.filter, hcond, Nat.mul_succ]
        rw [hstep]
        -- Second sum hits at most ONE `w ∈ L` (namely `w = outsideKey (maskOfList u) r`),
        -- because `L.Nodup`!
        have hone :
            (L.map (fun w => if decide (outsideKey (maskOfList u) r = w) && r.testBit v then
              (if w.testBit x then 1 else 3) else 0)).sum ≤
            (if r.testBit v then (if r.testBit x then 1 else 3) else 0) := by
          cases hrv : r.testBit v
          · simp only [Bool.and_false, Bool.false_eq_true, ↓reduceIte]
            have hz : (L.map (fun _ => 0)).sum = 0 := by rw [sum_map_const]; omega
            rw [hz]; omega
          · simp only [Bool.and_true, ↓reduceIte]
            by_cases hmem : outsideKey (maskOfList u) r ∈ L
            · rw [sum_map_extract L (outsideKey (maskOfList u) r) hL_nd hmem]
              have hrest0 : ((L.filter (fun w => decide (w ≠ outsideKey (maskOfList u) r))).map
                  (fun w => if decide (outsideKey (maskOfList u) r = w) then
                    (if w.testBit x then 1 else 3) else 0)).sum = 0 := by
                have hcon : ((L.filter (fun w => decide (w ≠ outsideKey (maskOfList u) r))).map
                    (fun w => if decide (outsideKey (maskOfList u) r = w) then
                      (if w.testBit x then 1 else 3) else 0)) =
                    (L.filter (fun w => decide (w ≠ outsideKey (maskOfList u) r))).map (fun _ => 0) := by
                  apply List.map_congr_left
                  intro w hw
                  rw [List.mem_filter] at hw
                  have hne : outsideKey (maskOfList u) r ≠ w := by
                    have : w ≠ outsideKey (maskOfList u) r := of_decide_eq_true hw.2
                    exact fun h => this h.symm
                  simp [hne]
                rw [hcon, sum_map_const]; omega
              rw [hrest0, Nat.add_zero]
              simp only [decide_true, ↓reduceIte, outsideKey_testBit_of_not_mem u r x hx]
              exact Nat.le_refl _
            · have hcon : (L.map (fun w => if decide (outsideKey (maskOfList u) r = w) then
                  (if w.testBit x then 1 else 3) else 0)) = L.map (fun _ => 0) := by
                apply List.map_congr_left
                intro w hw
                have hne : outsideKey (maskOfList u) r ≠ w := fun h => hmem (h ▸ hw)
                simp [hne]
              rw [hcon, sum_map_const]; omega
        omega
    have hF := hrow F
    -- Identify the RHS sum over `F` with `deg F x` (if `v = x`) or `weightedScore F x v` (if `v ≠ x`)!
    have hrhs :
        (F.map (fun r => if r.testBit v then (if r.testBit x then 1 else 3) else 0)).sum =
        if v = x then deg F x else weightedScore F x v := by
      have hgen : ∀ (xs : List Nat),
          (xs.map (fun r => if r.testBit v then (if r.testBit x then 1 else 3) else 0)).sum =
          if v = x then deg xs x else weightedScore xs x v := by
        intro xs
        by_cases hvx : v = x
        · subst hvx
          rw [ite_eq_left rfl]
          unfold deg
          induction xs with
          | nil => simp
          | cons a t ih =>
            cases ha : a.testBit v <;> simp [List.filter, ha, ih] <;> omega
        · rw [ite_eq_right hvx]
          unfold weightedScore avoidHit pivotHit
          induction xs with
          | nil => simp
          | cons a t ih =>
            cases hax : a.testBit x <;> cases hav : a.testBit v <;>
              simp [List.filter, hax, hav, ih] <;> omega
      exact hgen F
    omega
  have hfilt_nd : (keys.filter (fun w => w.testBit v)).Nodup :=
    nodup_filter (fun w => w.testBit v) keys hk_nd
  have h1 := hsum_le (keys.filter (fun w => w.testBit v)) hfilt_nd
    (fun w hw => (List.mem_filter.1 hw).2)
  have hcon :
      ((keys.filter (fun w => w.testBit v)).map
        (fun w => keyWeight x w * fiberSize u.length (fiberMask F (maskOfList u) u w))).sum =
      ((keys.filter (fun w => w.testBit v)).map
        (fun w => (if w.testBit x then 1 else 3) *
          (F.filter (fun r => decide (outsideKey (maskOfList u) r = w) && r.testBit v)).length)).sum := by
    apply sum_map_congr
    intro w hw
    exact hterm w (List.mem_filter.1 hw).2
  dsimp only
  rw [hcon]
  exact h1

/-! ### Global Identities & Theorem 1 (`k4_global_slack_identity`) -/

/-- Canonical list of nonzero outside keys of `F` relative to `u`. -/
def nonzeroKeys (F u : List Nat) : List Nat :=
  (dedup (F.map (outsideKey (maskOfList u)))).filter (fun w => decide (w ≠ 0))

/-- Total weighted fiber slack over all nonzero outside keys. -/
def totalSlack4 (F u : List Nat) (x : Nat) : Nat :=
  ((nonzeroKeys F u).map (fun w =>
    keyWeight x w * fiberSlack4 (fiberMask F (maskOfList u) u w))).sum

/-- Integer tightening of `3 * weightedScore ≤ 4 * N - 3 * b` using `N % 3`. -/
theorem weightedScore_mod3_bound (F : List Nat) (x y : Nat)
    (hmax : deg F x ≥ deg F y)
    (hfail : 3 * wp2Loss2N F x y ≥ 2 * F.length) :
    3 * (deg F x + weightedScore F x y) + F.length % 3 ≤ 4 * F.length := by
  have h := (wp2_ge_third_iff F x y hmax).1 hfail
  omega

/-- Theorem 1 (Global Slack Identity for `k = 4`):
    Using ONLY `∀ y ∈ u, deg F x ≥ deg F y ∧ 3 * wp2Loss2N F x y ≥ 2 * F.length`:
    `3 * totalSlack4 F u x + 12 * deg F x + 36 + 20 * (F.length % 3) ≤ 8 * F.length`. -/
theorem k4_global_slack_identity (F : List Nat) (x : Nat) (u : List Nat)
    (hnd : F.Nodup) (huc : UnionClosed F)
    (hu_len : u.length = 4) (hx : x ∉ u)
    (hU : maskOfList u ∈ F)
    (hmin : ∀ r, r ∈ F → r.testBit x = false → r ≠ 0 →
      (r &&& maskOfList u) = r → r = maskOfList u)
    (hmax : ∀ y, y ∈ u → deg F x ≥ deg F y)
    (hfail : ∀ y, y ∈ u → 3 * wp2Loss2N F x y ≥ 2 * F.length) :
    3 * totalSlack4 F u x + 12 * deg F x + 36 + 20 * (F.length % 3) ≤ 8 * F.length ∧
    ((nonzeroKeys F u).map (fun w =>
      keyWeight x w * fiberSize 4 (fiberMask F (maskOfList u) u w))).sum + 2 * deg F x + 6 ≥
      3 * F.length := by
  let keys := dedup (F.map (outsideKey (maskOfList u)))
  have hk_nd : keys.Nodup := nodup_dedup _
  have hcov : ∀ r, r ∈ F → outsideKey (maskOfList u) r ∈ keys := by
    intro r hr
    exact (mem_dedup _ _).2 (List.mem_map_of_mem hr)
  have h0_mem : 0 ∈ keys := by
    have := hcov (maskOfList u) hU
    rw [outsideKey_self] at this
    exact this
  have hkeys_ne : ∀ w, w ∈ keys → ∃ r, r ∈ F ∧ outsideKey (maskOfList u) r = w := by
    intro w hw
    have := (mem_dedup _ _).1 hw
    exact List.mem_map.1 this
  -- Bottom fiber `w = 0` bounds
  have h0_top : (fiberMask F (maskOfList u) u 0).testBit (topMask u.length) = true :=
    fiberMask_hasTop F u huc hU 0 ⟨maskOfList u, hU, outsideKey_self _⟩
  have h0_min := fiberMask_bottom_minimal F x u hx hmin
  have h0_bds := bottom_fiber_bounds u.length (fiberMask F (maskOfList u) u 0) (by omega) h0_top h0_min
  -- Global size and incidence sums
  have hsz := sum_weight_fiberSize F keys x u hnd hk_nd hx hcov
  have hinc := sum_weight_fiberInc F keys x u hnd hk_nd hx hcov
  -- Split off `w = 0`
  have hsz_split := sum_map_extract keys 0 hk_nd h0_mem
    (fun w => keyWeight x w * fiberSize u.length (fiberMask F (maskOfList u) u w))
  have hinc_split := sum_map_extract keys 0 hk_nd h0_mem
    (fun w => keyWeight x w * fiberInc u.length (fiberMask F (maskOfList u) u w))
  have hw0 : keyWeight x 0 = 3 := by unfold keyWeight; simp
  -- Every nonzero key has `8 * fiberSize 4 ≤ 5 * fiberInc 4`
  have hslack_eq :
      totalSlack4 F u x +
      8 * ((nonzeroKeys F u).map (fun w =>
        keyWeight x w * fiberSize 4 (fiberMask F (maskOfList u) u w))).sum =
      5 * ((nonzeroKeys F u).map (fun w =>
        keyWeight x w * fiberInc 4 (fiberMask F (maskOfList u) u w))).sum := by
    unfold totalSlack4
    rw [← sum_map_mul_left, ← sum_map_mul_left, ← sum_map_add]
    apply sum_map_congr
    intro w hw
    have hw_keys : w ∈ keys := (List.mem_filter.1 hw).1
    have huc_w : IsFiberUC 4 (fiberMask F (maskOfList u) u w) := by
      have := fiberMask_uc F u huc w; rwa [hu_len] at this
    have htop_w : (fiberMask F (maskOfList u) u w).testBit 15 = true := by
      have := fiberMask_hasTop F u huc hU w (hkeys_ne w hw_keys)
      rw [hu_len] at this; exact this
    have hge := uc4_top_slack_nonneg _ huc_w htop_w
    unfold fiberSlack4
    have hmul : keyWeight x w * (5 * fiberInc 4 (fiberMask F (maskOfList u) u w) -
        8 * fiberSize 4 (fiberMask F (maskOfList u) u w)) +
        8 * (keyWeight x w * fiberSize 4 (fiberMask F (maskOfList u) u w)) =
        5 * (keyWeight x w * fiberInc 4 (fiberMask F (maskOfList u) u w)) := by
      have : keyWeight x w * (5 * fiberInc 4 (fiberMask F (maskOfList u) u w) -
          8 * fiberSize 4 (fiberMask F (maskOfList u) u w)) +
          keyWeight x w * (8 * fiberSize 4 (fiberMask F (maskOfList u) u w)) =
          keyWeight x w * (5 * fiberInc 4 (fiberMask F (maskOfList u) u w)) := by
        rw [← Nat.mul_add, Nat.sub_add_cancel hge]
      have h1 : 8 * (keyWeight x w * fiberSize 4 (fiberMask F (maskOfList u) u w)) =
          keyWeight x w * (8 * fiberSize 4 (fiberMask F (maskOfList u) u w)) := by
        rw [Nat.mul_left_comm]
      have h2 : 5 * (keyWeight x w * fiberInc 4 (fiberMask F (maskOfList u) u w)) =
          keyWeight x w * (5 * fiberInc 4 (fiberMask F (maskOfList u) u w)) := by
        rw [Nat.mul_left_comm]
      rw [h1, h2]; exact this
    exact hmul
  -- Sum the WP2 failure bound over the 4 elements of `u`
  have hu_sum :
      3 * (4 * deg F x + (u.map (fun y => weightedScore F x y)).sum) + 4 * (F.length % 3) ≤
      16 * F.length := by
    have haux : ∀ (l : List Nat),
        (∀ y, y ∈ l → 3 * (deg F x + weightedScore F x y) + F.length % 3 ≤ 4 * F.length) →
        3 * (l.length * deg F x + (l.map (fun y => weightedScore F x y)).sum) +
          l.length * (F.length % 3) ≤ 4 * l.length * F.length := by
      intro l hl
      induction l with
      | nil => simp
      | cons a t ih =>
        have ha := hl a List.mem_cons_self
        have ht := ih (fun y hy => hl y (List.mem_cons_of_mem a hy))
        simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.succ_mul, Nat.mul_add, Nat.add_mul] at ht ⊢
        omega
    have h4 := haux u (fun y hy => weightedScore_mod3_bound F x y (hmax y hy) (hfail y hy))
    rw [hu_len] at h4
    omega
  rw [hu_len] at hsz hinc hsz_split hinc_split h0_bds
  rw [hw0] at hsz_split hinc_split
  have hrest_def : keys.filter (fun w => decide (w ≠ 0)) = nonzeroKeys F u := rfl
  rw [hrest_def] at hsz_split hinc_split
  have h1 : 3 * totalSlack4 F u x + 12 * deg F x + 36 + 20 * (F.length % 3) ≤ 8 * F.length := by
    omega
  have h2 : ((nonzeroKeys F u).map (fun w =>
      keyWeight x w * fiberSize 4 (fiberMask F (maskOfList u) u w))).sum + 2 * deg F x + 6 ≥
      3 * F.length := by
    omega
  exact ⟨h1, h2⟩

/-! ### Per-Bit Tight Balance Inequality (used in BOTH Theorem 2 and Theorem 3) -/

/-- Exact integer per-bit imbalance identity for each `i < 4`:
    `3 * ∑_{w ∈ rest} weight(w) * (5 * I_i(F_w)) + 9 ≤ 6 * (∑_{w ∈ rest} weight(w) * r(F_w)) + (2N - 3b)`. -/
theorem k4_per_bit_bound (F : List Nat) (x : Nat) (u : List Nat)
    (hnd : F.Nodup) (huc : UnionClosed F)
    (hu_len : u.length = 4) (hx : x ∉ u)
    (hU : maskOfList u ∈ F)
    (hmin : ∀ r, r ∈ F → r.testBit x = false → r ≠ 0 →
      (r &&& maskOfList u) = r → r = maskOfList u)
    (hmax : ∀ y, y ∈ u → deg F x ≥ deg F y)
    (hfail : ∀ y, y ∈ u → 3 * wp2Loss2N F x y ≥ 2 * F.length)
    (i : Nat) (hi : i < 4) :
    3 * ((nonzeroKeys F u).map (fun w =>
      keyWeight x w * (5 * fiberBitInc 4 (fiberMask F (maskOfList u) u w) i))).sum +
      3 * deg F x + 9 ≤
    6 * ((nonzeroKeys F u).map (fun w =>
      keyWeight x w * fiberSize 4 (fiberMask F (maskOfList u) u w))).sum + 2 * F.length := by
  let keys := dedup (F.map (outsideKey (maskOfList u)))
  have hk_nd : keys.Nodup := nodup_dedup _
  have hcov : ∀ r, r ∈ F → outsideKey (maskOfList u) r ∈ keys := by
    intro r hr; exact (mem_dedup _ _).2 (List.mem_map_of_mem hr)
  have h0_mem : 0 ∈ keys := by
    have := hcov (maskOfList u) hU; rw [outsideKey_self] at this; exact this
  have h0_top : (fiberMask F (maskOfList u) u 0).testBit (topMask u.length) = true :=
    fiberMask_hasTop F u huc hU 0 ⟨maskOfList u, hU, outsideKey_self _⟩
  have h0_min := fiberMask_bottom_minimal F x u hx hmin
  have h0_bds := bottom_fiber_bounds u.length (fiberMask F (maskOfList u) u 0) (by omega) h0_top h0_min
  -- Bottom fiber bit incidence at `i` is `1` (from `h0_min` and `h0_top`)
  have h0_bit : fiberBitInc 4 (fiberMask F (maskOfList u) u 0) i = 1 := by
    have h15 : (fiberMask F (maskOfList u) u 0).testBit 15 = true := by
      rw [hu_len] at h0_top; exact h0_top
    have hnot : ∀ s, s < 16 → s ≠ 0 → s ≠ 15 → (fiberMask F (maskOfList u) u 0).testBit s = false := by
      intro s _ hs0 hs15
      cases h : (fiberMask F (maskOfList u) u 0).testBit s
      · rfl
      · rcases h0_min s h with rfl | htop'
        · exact False.elim (hs0 rfl)
        · rw [hu_len] at htop'; exact False.elim (hs15 htop')
    have hf15 : fbit (fiberMask F (maskOfList u) u 0) 15 = 1 := (fbit_eq_one_iff _ 15).2 h15
    have hfz : ∀ s, s < 16 → s ≠ 0 → s ≠ 15 → fbit (fiberMask F (maskOfList u) u 0) s = 0 :=
      fun s hs hs0 hs15 => (fbit_eq_zero_iff _ s).2 (hnot s hs hs0 hs15)
    match i with
    | 0 =>
      rw [fiberBitInc4_0, hf15,
          hfz 1 (by omega) (by omega) (by omega), hfz 3 (by omega) (by omega) (by omega),
          hfz 5 (by omega) (by omega) (by omega), hfz 7 (by omega) (by omega) (by omega),
          hfz 9 (by omega) (by omega) (by omega), hfz 11 (by omega) (by omega) (by omega),
          hfz 13 (by omega) (by omega) (by omega)]
    | 1 =>
      rw [fiberBitInc4_1, hf15,
          hfz 2 (by omega) (by omega) (by omega), hfz 3 (by omega) (by omega) (by omega),
          hfz 6 (by omega) (by omega) (by omega), hfz 7 (by omega) (by omega) (by omega),
          hfz 10 (by omega) (by omega) (by omega), hfz 11 (by omega) (by omega) (by omega),
          hfz 14 (by omega) (by omega) (by omega)]
    | 2 =>
      rw [fiberBitInc4_2, hf15,
          hfz 4 (by omega) (by omega) (by omega), hfz 5 (by omega) (by omega) (by omega),
          hfz 6 (by omega) (by omega) (by omega), hfz 7 (by omega) (by omega) (by omega),
          hfz 12 (by omega) (by omega) (by omega), hfz 13 (by omega) (by omega) (by omega),
          hfz 14 (by omega) (by omega) (by omega)]
    | 3 =>
      rw [fiberBitInc4_3, hf15,
          hfz 8 (by omega) (by omega) (by omega), hfz 9 (by omega) (by omega) (by omega),
          hfz 10 (by omega) (by omega) (by omega), hfz 11 (by omega) (by omega) (by omega),
          hfz 12 (by omega) (by omega) (by omega), hfz 13 (by omega) (by omega) (by omega),
          hfz 14 (by omega) (by omega) (by omega)]
    | n + 4 => omega
  have hi_len : i < u.length := by omega
  have hbit := sum_weight_fiberBitInc F keys x u hnd hk_nd hx hcov i hi_len
  have hsz := sum_weight_fiberSize F keys x u hnd hk_nd hx hcov
  have hbit_split := sum_map_extract keys 0 hk_nd h0_mem
    (fun w => keyWeight x w * fiberBitInc u.length (fiberMask F (maskOfList u) u w) i)
  have hsz_split := sum_map_extract keys 0 hk_nd h0_mem
    (fun w => keyWeight x w * fiberSize u.length (fiberMask F (maskOfList u) u w))
  have hw0 : keyWeight x 0 = 3 := by unfold keyWeight; simp
  have hws : 3 * (deg F x + weightedScore F x u[i]) ≤ 4 * F.length :=
    (wp2_ge_third_iff F x u[i] (hmax u[i] (List.getElem_mem hi_len))).1 (hfail u[i] (List.getElem_mem hi_len))
  rw [hu_len] at hbit hsz hbit_split hsz_split h0_bds
  rw [hw0, h0_bit] at hbit_split
  rw [hw0] at hsz_split
  have hmul5 :
      ((nonzeroKeys F u).map (fun w =>
        keyWeight x w * (5 * fiberBitInc 4 (fiberMask F (maskOfList u) u w) i))).sum =
      5 * ((nonzeroKeys F u).map (fun w =>
        keyWeight x w * fiberBitInc 4 (fiberMask F (maskOfList u) u w) i)).sum := by
    rw [← sum_map_mul_left]
    apply sum_map_congr
    intro w _
    rw [Nat.mul_left_comm]
  rw [hmul5]
  have hrest_def : keys.filter (fun w => decide (w ≠ 0)) = nonzeroKeys F u := rfl
  rw [hrest_def] at hbit_split hsz_split
  omega

/-- Key weight of a tight type `t ∈ {T01, ..., T23}` among `nonzeroKeys F u`. -/
def tightWeight (F u : List Nat) (x t : Nat) : Nat :=
  (((nonzeroKeys F u).filter (fun w => eqMask4b (fiberMask F (maskOfList u) u w) t)).map
    (keyWeight x)).sum

/-- Total key weight of all tight fibers among `nonzeroKeys F u`. -/
def allTightWeight (F u : List Nat) (x : Nat) : Nat :=
  (((nonzeroKeys F u).filter (fun w => isTight4b (fiberMask F (maskOfList u) u w))).map
    (keyWeight x)).sum

/-- Total tight weight over any key list `L` equals the sum of the 6 disjoint tight-type weights. -/
private theorem sum_filter_isTight4b_eq (F u L : List Nat) (x : Nat) :
    ((L.filter (fun w => isTight4b (fiberMask F (maskOfList u) u w))).map (keyWeight x)).sum =
      ((L.filter (fun w => eqMask4b (fiberMask F (maskOfList u) u w) T01)).map (keyWeight x)).sum +
      ((L.filter (fun w => eqMask4b (fiberMask F (maskOfList u) u w) T02)).map (keyWeight x)).sum +
      ((L.filter (fun w => eqMask4b (fiberMask F (maskOfList u) u w) T03)).map (keyWeight x)).sum +
      ((L.filter (fun w => eqMask4b (fiberMask F (maskOfList u) u w) T12)).map (keyWeight x)).sum +
      ((L.filter (fun w => eqMask4b (fiberMask F (maskOfList u) u w) T13)).map (keyWeight x)).sum +
      ((L.filter (fun w => eqMask4b (fiberMask F (maskOfList u) u w) T23)).map (keyWeight x)).sum := by
  induction L with
  | nil => simp
  | cons a t ih =>
    have hdisj :
        (if isTight4b (fiberMask F (maskOfList u) u a) then keyWeight x a else 0) =
        (if eqMask4b (fiberMask F (maskOfList u) u a) T01 then keyWeight x a else 0) +
        (if eqMask4b (fiberMask F (maskOfList u) u a) T02 then keyWeight x a else 0) +
        (if eqMask4b (fiberMask F (maskOfList u) u a) T03 then keyWeight x a else 0) +
        (if eqMask4b (fiberMask F (maskOfList u) u a) T12 then keyWeight x a else 0) +
        (if eqMask4b (fiberMask F (maskOfList u) u a) T13 then keyWeight x a else 0) +
        (if eqMask4b (fiberMask F (maskOfList u) u a) T23 then keyWeight x a else 0) := by
      generalize fiberMask F (maskOfList u) u a = m
      unfold isTight4b eqMask4b
      by_cases h1 : m % 65536 = T01
      · simp [h1, T01, T02, T03, T12, T13, T23]
      · by_cases h2 : m % 65536 = T02
        · simp [h2, T01, T02, T03, T12, T13, T23]
        · by_cases h3 : m % 65536 = T03
          · simp [h3, T01, T02, T03, T12, T13, T23]
          · by_cases h4 : m % 65536 = T12
            · simp [h4, T01, T02, T03, T12, T13, T23]
            · by_cases h5 : m % 65536 = T13
              · simp [h5, T01, T02, T03, T12, T13, T23]
              · by_cases h6 : m % 65536 = T23
                · simp [h6, T01, T02, T03, T12, T13, T23]
                · simp [h1, h2, h3, h4, h5, h6]
    have hstep : ∀ (p : Nat → Bool),
        (((a :: t).filter p).map (keyWeight x)).sum =
        (if p a then keyWeight x a else 0) + ((t.filter p).map (keyWeight x)).sum := by
      intro p; cases hp : p a <;> simp [List.filter, hp]
    rw [hstep, hstep, hstep, hstep, hstep, hstep, hstep]
    omega

/-- Total tight weight equals the sum of the 6 disjoint tight-type weights. -/
theorem allTightWeight_eq_sum (F u : List Nat) (x : Nat) :
    allTightWeight F u x =
      tightWeight F u x T01 + tightWeight F u x T02 + tightWeight F u x T03 +
      tightWeight F u x T12 + tightWeight F u x T13 + tightWeight F u x T23 :=
  sum_filter_isTight4b_eq F u (nonzeroKeys F u) x

/-- Non-tight fiber rows are bounded by `3 * totalSlack4`, so tight fibers carry almost all mass:
    `5 * allTightWeight + 3 * totalSlack4 ≥ ∑_{w ∈ rest} weight(w) * fiberSize 4 F_w`. -/
theorem tight_mass_lower_bound (F : List Nat) (x : Nat) (u : List Nat)
    (huc : UnionClosed F) (hu_len : u.length = 4) (hU : maskOfList u ∈ F) :
    ((nonzeroKeys F u).map (fun w =>
      keyWeight x w * fiberSize 4 (fiberMask F (maskOfList u) u w))).sum ≤
    5 * allTightWeight F u x + 3 * totalSlack4 F u x := by
  let rest := nonzeroKeys F u
  have hsplit := sum_map_filter_split rest
    (fun w => isTight4b (fiberMask F (maskOfList u) u w))
    (fun w => keyWeight x w * fiberSize 4 (fiberMask F (maskOfList u) u w))
  have ht_eq :
      ((rest.filter (fun w => isTight4b (fiberMask F (maskOfList u) u w))).map
        (fun w => keyWeight x w * fiberSize 4 (fiberMask F (maskOfList u) u w))).sum =
      5 * allTightWeight F u x := by
    unfold allTightWeight
    rw [← sum_map_mul_left]
    apply sum_map_congr
    intro w hw
    have ht : isTight4 (fiberMask F (maskOfList u) u w) :=
      (isTight4b_iff _).1 (List.mem_filter.1 hw).2
    rw [fiberSize4_tight _ ht, Nat.mul_comm]
  have hnt_le :
      ((rest.filter (fun w => !isTight4b (fiberMask F (maskOfList u) u w))).map
        (fun w => keyWeight x w * fiberSize 4 (fiberMask F (maskOfList u) u w))).sum ≤
      3 * totalSlack4 F u x := by
    have h1 :
        ((rest.filter (fun w => !isTight4b (fiberMask F (maskOfList u) u w))).map
          (fun w => keyWeight x w * fiberSize 4 (fiberMask F (maskOfList u) u w))).sum ≤
        ((rest.filter (fun w => !isTight4b (fiberMask F (maskOfList u) u w))).map
          (fun w => 3 * (keyWeight x w * fiberSlack4 (fiberMask F (maskOfList u) u w)))).sum := by
      apply sum_map_le
      intro w hw
      have hw_rest : w ∈ rest := (List.mem_filter.1 hw).1
      have hw_keys : w ∈ dedup (F.map (outsideKey (maskOfList u))) := (List.mem_filter.1 hw_rest).1
      have hne : ∃ r, r ∈ F ∧ outsideKey (maskOfList u) r = w :=
        List.mem_map.1 ((mem_dedup _ _).1 hw_keys)
      have huc_w : IsFiberUC 4 (fiberMask F (maskOfList u) u w) := by
        have := fiberMask_uc F u huc w; rwa [hu_len] at this
      have htop_w : (fiberMask F (maskOfList u) u w).testBit 15 = true := by
        have := fiberMask_hasTop F u huc hU w hne; rwa [hu_len] at this
      have hnt_w : ¬ isTight4 (fiberMask F (maskOfList u) u w) := by
        intro ht
        have htb := (isTight4b_iff _).2 ht
        have hfalse := (List.mem_filter.1 hw).2
        simp [htb] at hfalse
      have hr := uc4_nontight_r_le_3slack _ huc_w htop_w hnt_w
      have hge := uc4_top_slack_nonneg _ huc_w htop_w
      have hr3 : fiberSize 4 (fiberMask F (maskOfList u) u w) ≤
          3 * fiberSlack4 (fiberMask F (maskOfList u) u w) := by
        unfold fiberSlack4; omega
      calc keyWeight x w * fiberSize 4 (fiberMask F (maskOfList u) u w)
          ≤ keyWeight x w * (3 * fiberSlack4 (fiberMask F (maskOfList u) u w)) :=
            Nat.mul_le_mul_left _ hr3
        _ = 3 * (keyWeight x w * fiberSlack4 (fiberMask F (maskOfList u) u w)) := by
            rw [Nat.mul_left_comm]
    rw [sum_map_mul_left] at h1
    have h2 := sum_map_filter_le rest
      (fun w => !isTight4b (fiberMask F (maskOfList u) u w))
      (fun w => keyWeight x w * fiberSlack4 (fiberMask F (maskOfList u) u w))
    unfold totalSlack4
    dsimp only [rest] at h1 h2 ⊢
    omega
  dsimp only [rest] at hsplit ht_eq hnt_le
  omega

/-- Balance bound for bit `i`:
    Let `W_in(i)` be the sum of weights of the 3 tight types containing bit `i`.
    Then `120 * (2 * W_in(i)) + 72 ≤ 120 * allTightWeight + 8 * (2 * N - 3 * b) + 39 * totalSlack4`. -/
def bitTightWeight (F u : List Nat) (x i : Nat) : Nat :=
  match i with
  | 0 => tightWeight F u x T01 + tightWeight F u x T02 + tightWeight F u x T03
  | 1 => tightWeight F u x T01 + tightWeight F u x T12 + tightWeight F u x T13
  | 2 => tightWeight F u x T02 + tightWeight F u x T12 + tightWeight F u x T23
  | _ => tightWeight F u x T03 + tightWeight F u x T13 + tightWeight F u x T23

theorem tight_bit_balance (F : List Nat) (x : Nat) (u : List Nat)
    (hnd : F.Nodup) (huc : UnionClosed F)
    (hu_len : u.length = 4) (hx : x ∉ u)
    (hU : maskOfList u ∈ F)
    (hmin : ∀ r, r ∈ F → r.testBit x = false → r ≠ 0 →
      (r &&& maskOfList u) = r → r = maskOfList u)
    (hmax : ∀ y, y ∈ u → deg F x ≥ deg F y)
    (hfail : ∀ y, y ∈ u → 3 * wp2Loss2N F x y ≥ 2 * F.length)
    (i : Nat) (hi : i < 4) :
    240 * bitTightWeight F u x i + 24 * deg F x + 72 ≤
    120 * allTightWeight F u x + 16 * F.length + 39 * totalSlack4 F u x := by
  have hpb := k4_per_bit_bound F x u hnd huc hu_len hx hU hmin hmax hfail i hi
  -- On every `w ∈ rest`, prove:
  --   8 * (weight w * (5 * I_i(F_w))) + 13 * (weight w * slack(F_w)) + (tight_out_adj)
  --   ≥ 8 * (weight w * (2 * r(F_w))) + (tight_in_adj)!
  -- Specifically, define:
  --   lhs(w) = 8 * weight(w) * (5 * I_i(F_w)) + 13 * weight(w) * slack(F_w) +
  --            (if isTight4b F_w then 40 * weight(w) else 0)
  --   rhs(w) = 16 * weight(w) * r(F_w) +
  --            (if isTight4b F_w ∧ bit i ∈ F_w then 80 * weight(w) else 0)
  -- Check pointwise on EVERY `w ∈ rest`:
  -- - Non-tight: `8*(5*I_i) + 13*(5*I - 8*r) ≥ 16*r` (exact `uc4_nontight_bit_bound`!)
  -- - Tight with `i ∈ pair`: `r=5, I_i=3, slack=0`: LHS = `8*15 + 0 + 40 = 160`, RHS = `16*5 + 80 = 160`!
  -- - Tight with `i ∉ pair`: `r=5, I_i=1, slack=0`: LHS = `8*5 + 0 + 40 = 80`, RHS = `16*5 + 0 = 80`!
  let rest := nonzeroKeys F u
  let inBit (j m : Nat) : Bool :=
    match j with
    | 0 => eqMask4b m T01 || eqMask4b m T02 || eqMask4b m T03
    | 1 => eqMask4b m T01 || eqMask4b m T12 || eqMask4b m T13
    | 2 => eqMask4b m T02 || eqMask4b m T12 || eqMask4b m T23
    | _ => eqMask4b m T03 || eqMask4b m T13 || eqMask4b m T23
  have hpt : ∀ w, w ∈ rest →
      16 * (keyWeight x w * fiberSize 4 (fiberMask F (maskOfList u) u w)) +
        (if inBit i (fiberMask F (maskOfList u) u w) then 80 * keyWeight x w else 0) ≤
      8 * (keyWeight x w * (5 * fiberBitInc 4 (fiberMask F (maskOfList u) u w) i)) +
        13 * (keyWeight x w * fiberSlack4 (fiberMask F (maskOfList u) u w)) +
        (if isTight4b (fiberMask F (maskOfList u) u w) then 40 * keyWeight x w else 0) := by
    intro w hw
    let m := fiberMask F (maskOfList u) u w
    have hw_keys : w ∈ dedup (F.map (outsideKey (maskOfList u))) := (List.mem_filter.1 hw).1
    have hne : ∃ r, r ∈ F ∧ outsideKey (maskOfList u) r = w :=
      List.mem_map.1 ((mem_dedup _ _).1 hw_keys)
    have huc_w : IsFiberUC 4 m := by have := fiberMask_uc F u huc w; rwa [hu_len] at this
    have htop_w : m.testBit 15 = true := by have := fiberMask_hasTop F u huc hU w hne; rwa [hu_len] at this
    by_cases ht : isTight4b m = true
    · have ht' : isTight4 m := (isTight4b_iff m).1 ht
      have hsz5 : fiberSize 4 m = 5 := fiberSize4_tight m ht'
      have hsl0 : fiberSlack4 m = 0 := (fiberSlack4_eq_zero_iff m huc_w htop_w).2 ht'
      -- Evaluate `fiberBitInc 4 m i` and `inBit i m` on the 6 tight cases
      have hbit_case : 8 * (5 * fiberBitInc 4 m i) + 40 =
          16 * 5 + (if inBit i m then 80 else 0) := by
        have hin : ∀ t, eqMask4 m t → t < 65536 → inBit i m = inBit i t := by
          intro t heq ht_lt
          have hmod : m % 65536 = t := beq_iff_eq.1 ((eqMask4b_iff m t ht_lt).2 heq)
          have hmod_t : t % 65536 = t := Nat.mod_eq_of_lt ht_lt
          have heqb : ∀ c, eqMask4b m c = eqMask4b t c := by
            intro c; unfold eqMask4b; rw [hmod, hmod_t]
          dsimp only [inBit]
          match i with
          | 0 => simp only [heqb]
          | 1 => simp only [heqb]
          | 2 => simp only [heqb]
          | _ + 3 => simp only [heqb]
        have hi_cases : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
        rcases ht' with h | h | h | h | h | h
        · rw [fiberBitInc4_tight_val m T01 i h hi, hin T01 h (by decide)]
          rcases hi_cases with rfl | rfl | rfl | rfl <;> decide
        · rw [fiberBitInc4_tight_val m T02 i h hi, hin T02 h (by decide)]
          rcases hi_cases with rfl | rfl | rfl | rfl <;> decide
        · rw [fiberBitInc4_tight_val m T03 i h hi, hin T03 h (by decide)]
          rcases hi_cases with rfl | rfl | rfl | rfl <;> decide
        · rw [fiberBitInc4_tight_val m T12 i h hi, hin T12 h (by decide)]
          rcases hi_cases with rfl | rfl | rfl | rfl <;> decide
        · rw [fiberBitInc4_tight_val m T13 i h hi, hin T13 h (by decide)]
          rcases hi_cases with rfl | rfl | rfl | rfl <;> decide
        · rw [fiberBitInc4_tight_val m T23 i h hi, hin T23 h (by decide)]
          rcases hi_cases with rfl | rfl | rfl | rfl <;> decide
      change 16 * (keyWeight x w * fiberSize 4 m) +
        (if inBit i m then 80 * keyWeight x w else 0) ≤
        8 * (keyWeight x w * (5 * fiberBitInc 4 m i)) +
        13 * (keyWeight x w * fiberSlack4 m) +
        (if isTight4b m then 40 * keyWeight x w else 0)
      rw [hsz5, hsl0, ht]
      cases hib : inBit i m
      · rw [hib] at hbit_case
        simp only [Bool.false_eq_true, ↓reduceIte, Nat.add_zero] at hbit_case ⊢
        cases hkw : w.testBit x <;> unfold keyWeight <;> simp [hkw] <;> omega
      · rw [hib] at hbit_case
        simp only [↓reduceIte] at hbit_case ⊢
        cases hkw : w.testBit x <;> unfold keyWeight <;> simp [hkw] <;> omega
    · have htf : isTight4b m = false := by cases h : isTight4b m <;> simp_all
      have hnt : ¬ isTight4 m := fun h => ht ((isTight4b_iff m).2 h)
      have hibf : inBit i m = false := by
        cases h : inBit i m
        · rfl
        · exfalso; apply ht
          unfold isTight4b
          match i with
          | 0 => dsimp only [inBit] at h; simp only [Bool.or_eq_true] at h ⊢; rcases h with (h | h) | h <;> simp [h]
          | 1 => dsimp only [inBit] at h; simp only [Bool.or_eq_true] at h ⊢; rcases h with (h | h) | h <;> simp [h]
          | 2 => dsimp only [inBit] at h; simp only [Bool.or_eq_true] at h ⊢; rcases h with (h | h) | h <;> simp [h]
          | 3 => dsimp only [inBit] at h; simp only [Bool.or_eq_true] at h ⊢; rcases h with (h | h) | h <;> simp [h]
          | n + 4 => omega
      have hbb := uc4_nontight_bit_bound m huc_w htop_w hnt i hi
      have hge := uc4_top_slack_nonneg m huc_w htop_w
      have hlin : 16 * fiberSize 4 m ≤ 8 * (5 * fiberBitInc 4 m i) + 13 * fiberSlack4 m := by
        unfold fiberSlack4; omega
      change 16 * (keyWeight x w * fiberSize 4 m) +
        (if inBit i m then 80 * keyWeight x w else 0) ≤
        8 * (keyWeight x w * (5 * fiberBitInc 4 m i)) +
        13 * (keyWeight x w * fiberSlack4 m) +
        (if isTight4b m then 40 * keyWeight x w else 0)
      rw [htf, hibf]
      cases hkw : w.testBit x <;> unfold keyWeight <;> simp [hkw] <;> omega
  -- Sum `hpt` over `rest`
  have hsum := sum_map_le rest _ _ hpt
  rw [sum_map_add, sum_map_add, sum_map_add,
      sum_map_mul_left, sum_map_mul_left, sum_map_mul_left] at hsum
  -- Identify the two indicator sums
  have htight_sum :
      (rest.map (fun w => if isTight4b (fiberMask F (maskOfList u) u w) then
        40 * keyWeight x w else 0)).sum = 40 * allTightWeight F u x := by
    unfold allTightWeight
    rw [← sum_map_mul_left]
    have hgen : ∀ (L : List Nat),
        (L.map (fun w => if isTight4b (fiberMask F (maskOfList u) u w) then
          40 * keyWeight x w else 0)).sum =
        ((L.filter (fun w => isTight4b (fiberMask F (maskOfList u) u w))).map
          (fun w => 40 * keyWeight x w)).sum := by
      intro L
      induction L with
      | nil => simp
      | cons a t ih =>
        cases h : isTight4b (fiberMask F (maskOfList u) u a) <;>
          simp [List.filter, h, ih]
    exact hgen rest
  have hbit_sum :
      (rest.map (fun w => if inBit i (fiberMask F (maskOfList u) u w) then
        80 * keyWeight x w else 0)).sum = 80 * bitTightWeight F u x i := by
    unfold bitTightWeight tightWeight
    have hdisj_in : ∀ (a : Nat),
        (if inBit i (fiberMask F (maskOfList u) u a) then 80 * keyWeight x a else 0) =
        match i with
        | 0 => (if eqMask4b (fiberMask F (maskOfList u) u a) T01 then 80 * keyWeight x a else 0) +
               (if eqMask4b (fiberMask F (maskOfList u) u a) T02 then 80 * keyWeight x a else 0) +
               (if eqMask4b (fiberMask F (maskOfList u) u a) T03 then 80 * keyWeight x a else 0)
        | 1 => (if eqMask4b (fiberMask F (maskOfList u) u a) T01 then 80 * keyWeight x a else 0) +
               (if eqMask4b (fiberMask F (maskOfList u) u a) T12 then 80 * keyWeight x a else 0) +
               (if eqMask4b (fiberMask F (maskOfList u) u a) T13 then 80 * keyWeight x a else 0)
        | 2 => (if eqMask4b (fiberMask F (maskOfList u) u a) T02 then 80 * keyWeight x a else 0) +
               (if eqMask4b (fiberMask F (maskOfList u) u a) T12 then 80 * keyWeight x a else 0) +
               (if eqMask4b (fiberMask F (maskOfList u) u a) T23 then 80 * keyWeight x a else 0)
        | _ => (if eqMask4b (fiberMask F (maskOfList u) u a) T03 then 80 * keyWeight x a else 0) +
               (if eqMask4b (fiberMask F (maskOfList u) u a) T13 then 80 * keyWeight x a else 0) +
               (if eqMask4b (fiberMask F (maskOfList u) u a) T23 then 80 * keyWeight x a else 0) := by
      intro a
      generalize fiberMask F (maskOfList u) u a = m
      have hdisj3 : ∀ c1 c2 c3, c1 ≠ c2 → c1 ≠ c3 → c2 ≠ c3 →
          (if (eqMask4b m c1 || eqMask4b m c2 || eqMask4b m c3) then 80 * keyWeight x a else 0) =
          (if eqMask4b m c1 then 80 * keyWeight x a else 0) +
          (if eqMask4b m c2 then 80 * keyWeight x a else 0) +
          (if eqMask4b m c3 then 80 * keyWeight x a else 0) := by
        intro c1 c2 c3 h12 h13 h23
        cases hb1 : eqMask4b m c1 <;> cases hb2 : eqMask4b m c2 <;> cases hb3 : eqMask4b m c3
        · simp
        · simp
        · simp
        · unfold eqMask4b at hb2 hb3
          exact absurd ((beq_iff_eq.1 hb2).symm.trans (beq_iff_eq.1 hb3)) h23
        · simp
        · unfold eqMask4b at hb1 hb3
          exact absurd ((beq_iff_eq.1 hb1).symm.trans (beq_iff_eq.1 hb3)) h13
        · unfold eqMask4b at hb1 hb2
          exact absurd ((beq_iff_eq.1 hb1).symm.trans (beq_iff_eq.1 hb2)) h12
        · unfold eqMask4b at hb1 hb2
          exact absurd ((beq_iff_eq.1 hb1).symm.trans (beq_iff_eq.1 hb2)) h12
      match i with
      | 0 => exact hdisj3 T01 T02 T03 (by decide) (by decide) (by decide)
      | 1 => exact hdisj3 T01 T12 T13 (by decide) (by decide) (by decide)
      | 2 => exact hdisj3 T02 T12 T23 (by decide) (by decide) (by decide)
      | _ + 3 => exact hdisj3 T03 T13 T23 (by decide) (by decide) (by decide)
    have hfilt_eq : ∀ t,
        (rest.map (fun a => if eqMask4b (fiberMask F (maskOfList u) u a) t then
          80 * keyWeight x a else 0)).sum =
        80 * ((rest.filter (fun a => eqMask4b (fiberMask F (maskOfList u) u a) t)).map
          (keyWeight x)).sum := by
      intro t
      rw [← sum_map_mul_left]
      have hgen : ∀ (L : List Nat),
          (L.map (fun a => if eqMask4b (fiberMask F (maskOfList u) u a) t then
            80 * keyWeight x a else 0)).sum =
          ((L.filter (fun a => eqMask4b (fiberMask F (maskOfList u) u a) t)).map
            (fun a => 80 * keyWeight x a)).sum := by
        intro L
        induction L with
        | nil => simp
        | cons a l ih =>
          cases h : eqMask4b (fiberMask F (maskOfList u) u a) t <;>
            simp [List.filter, h, ih]
      exact hgen rest
    match i with
    | 0 =>
      rw [sum_map_congr rest _ _ (fun a _ => hdisj_in a)]
      simp only []
      rw [sum_map_add, sum_map_add, hfilt_eq T01, hfilt_eq T02, hfilt_eq T03]
      dsimp only [rest]; omega
    | 1 =>
      rw [sum_map_congr rest _ _ (fun a _ => hdisj_in a)]
      simp only []
      rw [sum_map_add, sum_map_add, hfilt_eq T01, hfilt_eq T12, hfilt_eq T13]
      dsimp only [rest]; omega
    | 2 =>
      rw [sum_map_congr rest _ _ (fun a _ => hdisj_in a)]
      simp only []
      rw [sum_map_add, sum_map_add, hfilt_eq T02, hfilt_eq T12, hfilt_eq T23]
      dsimp only [rest]; omega
    | n + 3 =>
      rw [sum_map_congr rest _ _ (fun a _ => hdisj_in a)]
      simp only []
      rw [sum_map_add, sum_map_add, hfilt_eq T03, hfilt_eq T13, hfilt_eq T23]
      dsimp only [rest]; omega
  rw [htight_sum, hbit_sum] at hsum
  unfold totalSlack4
  dsimp only [rest] at hsum
  omega

/-! ### Theorem 2: End-to-End General `ResearchV2` Bound (`3*b + 12 + 5*(N%3) ≤ 2*N`) -/

/-- Theorem 2: Closes ALL 3 formalization gaps of `ResearchV2` on arbitrary finite UC families!
    Uses ONLY `∀ y ∈ u, 3 * wp2Loss2N F x y ≥ 2 * F.length` (no extra hypotheses on outside bits). -/
theorem k4_end_to_end_researchV2 (F : List Nat) (x : Nat) (u : List Nat)
    (hnd : F.Nodup) (huc : UnionClosed F)
    (hu_len : u.length = 4) (hx : x ∉ u)
    (hU : maskOfList u ∈ F)
    (hmin : ∀ r, r ∈ F → r.testBit x = false → r ≠ 0 →
      (r &&& maskOfList u) = r → r = maskOfList u)
    (hmax : ∀ y, y ∈ u → deg F x ≥ deg F y)
    (hfail : ∀ y, y ∈ u → 3 * wp2Loss2N F x y ≥ 2 * F.length) :
    3 * deg F x + 12 + 5 * (F.length % 3) ≤ 2 * F.length := by
  obtain ⟨hgl, hsz⟩ := k4_global_slack_identity F x u hnd huc hu_len hx hU hmin hmax hfail
  -- If `totalSlack4 ≥ 1`, we immediately get `3*b + 12 + 5*(N%3) ≤ 2*N` by `mod 3` arithmetic!
  by_cases hsl : totalSlack4 F u x ≥ 1
  · omega
  · -- Suppose `totalSlack4 = 0`: every nonzero fiber is tight!
    exfalso
    have hsl0 : totalSlack4 F u x = 0 := by omega
    -- First, `allTightWeight ≥ 1` (since `5 * W_T ≥ 3*N - 2*b - 6`, and `8*N ≥ 12*b + 36 ⇒ 3*N - 2*b ≥ 7`)
    have htm := tight_mass_lower_bound F x u huc hu_len hU
    have hWT_pos : allTightWeight F u x ≥ 1 := by omega
    -- No two distinct tight types can coexist! Otherwise their join `w1 ||| w2` is a nonzero key
    -- with `fiberSlack4 ≥ 8`, contradicting `totalSlack4 = 0`!
    have hno_pair : ∀ w1 w2, w1 ∈ nonzeroKeys F u → w2 ∈ nonzeroKeys F u →
        isTight4 (fiberMask F (maskOfList u) u w1) →
        isTight4 (fiberMask F (maskOfList u) u w2) →
        eqMask4 (fiberMask F (maskOfList u) u w1) (fiberMask F (maskOfList u) u w2) := by
      intro w1 w2 hw1 hw2 ht1 ht2
      apply Classical.byContradiction
      intro hne
      have hkeys1 := (mem_dedup _ _).1 (List.mem_filter.1 hw1).1
      have hkeys2 := (mem_dedup _ _).1 (List.mem_filter.1 hw2).1
      obtain ⟨r1, hr1, hkw1⟩ := List.mem_map.1 hkeys1
      obtain ⟨r2, hr2, hkw2⟩ := List.mem_map.1 hkeys2
      have hjoin_key : outsideKey (maskOfList u) (r1 ||| r2) = w1 ||| w2 := by
        rw [outsideKey_or, hkw1, hkw2]
      have hne0 : w1 ||| w2 ≠ 0 := by
        have hw1_ne0 : w1 ≠ 0 := of_decide_eq_true (List.mem_filter.1 hw1).2
        intro h0
        apply hw1_ne0
        apply Nat.eq_of_testBit_eq
        intro j
        have := congrArg (fun m => m.testBit j) h0
        rw [Nat.testBit_or, Nat.zero_testBit] at this
        cases h : w1.testBit j <;> simp [h] at this ⊢
      have hmem_join : w1 ||| w2 ∈ nonzeroKeys F u := by
        unfold nonzeroKeys
        rw [List.mem_filter]
        refine ⟨(mem_dedup _ _).2 (List.mem_map.2 ⟨r1 ||| r2, huc r1 hr1 r2 hr2, hjoin_key⟩),
                decide_eq_true hne0⟩
      have huc_j : IsFiberUC 4 (fiberMask F (maskOfList u) u (w1 ||| w2)) := by
        have := fiberMask_uc F u huc (w1 ||| w2); rwa [hu_len] at this
      have htop_j : (fiberMask F (maskOfList u) u (w1 ||| w2)).testBit 15 = true := by
        have := fiberMask_hasTop F u huc hU (w1 ||| w2) ⟨r1 ||| r2, huc r1 hr1 r2 hr2, hjoin_key⟩
        rwa [hu_len] at this
      have hsub_j : ∀ s < 16,
          ((fiberMask F (maskOfList u) u w1).testBit s = true ∨
           (fiberMask F (maskOfList u) u w2).testBit s = true) →
          (fiberMask F (maskOfList u) u (w1 ||| w2)).testBit s = true := by
        intro s _ hs
        rcases hs with h1 | h2
        · have hz2 := tight4_has_zero _ ht2
          have := fiberMask_join_sub F u huc w1 w2 s 0 h1 hz2
          simpa [Nat.or_zero] using this
        · have hz1 := tight4_has_zero _ ht1
          have := fiberMask_join_sub F u huc w1 w2 0 s hz1 h2
          simpa [Nat.zero_or] using this
      have hge8 := uc4_join_slack_ge8 _ _ _ ht1 ht2 hne huc_j htop_j hsub_j
      have hsl8 : fiberSlack4 (fiberMask F (maskOfList u) u (w1 ||| w2)) ≥ 8 := by
        unfold fiberSlack4; omega
      have hkw_pos : keyWeight x (w1 ||| w2) ≥ 1 := by unfold keyWeight; split <;> omega
      have hge_tot := sum_map_ge_mem (nonzeroKeys F u) (w1 ||| w2) hmem_join
        (fun w => keyWeight x w * fiberSlack4 (fiberMask F (maskOfList u) u w))
      have : totalSlack4 F u x ≥ 8 := by
        unfold totalSlack4
        have : keyWeight x (w1 ||| w2) * fiberSlack4 (fiberMask F (maskOfList u) u (w1 ||| w2)) ≥ 8 :=
          Nat.le_trans (by omega : 8 ≤ 1 * 8) (Nat.mul_le_mul hkw_pos hsl8)
        omega
      omega
    -- Hence all tight fibers share ONE single tight type `t`!
    -- Therefore, at least one bit `i ∈ {0, 1, 2, 3}` has `bitTightWeight F u x i = allTightWeight F u x`!
    have hex_bit : ∃ i, i < 4 ∧ bitTightWeight F u x i = allTightWeight F u x := by
      have hall := allTightWeight_eq_sum F u x
      -- Pick a witness `w0 ∈ nonzeroKeys F u` that is tight (since `allTightWeight ≥ 1`)
      have hw0_ex : ∃ w0, w0 ∈ nonzeroKeys F u ∧ isTight4 (fiberMask F (maskOfList u) u w0) := by
        apply Classical.byContradiction
        intro hnone
        have hzero : allTightWeight F u x = 0 := by
          unfold allTightWeight
          have hnil : (nonzeroKeys F u).filter (fun w => isTight4b (fiberMask F (maskOfList u) u w)) = [] := by
            rw [List.filter_eq_nil_iff]
            intro w hw htb
            exact hnone ⟨w, hw, (isTight4b_iff _).1 htb⟩
          rw [hnil]; simp
        omega
      obtain ⟨w0, hw0_mem, hw0_t⟩ := hw0_ex
      have hzero_other : ∀ t, ¬ eqMask4 (fiberMask F (maskOfList u) u w0) t → t < 65536 →
          tightWeight F u x t = 0 := by
        intro t hne ht_lt
        unfold tightWeight
        have hnil : (nonzeroKeys F u).filter (fun w => eqMask4b (fiberMask F (maskOfList u) u w) t) = [] := by
          rw [List.filter_eq_nil_iff]
          intro w hw heqb
          have heq := (eqMask4b_iff _ t ht_lt).1 heqb
          have ht_w : isTight4 (fiberMask F (maskOfList u) u w) := by
            -- `w` has `fiberSlack4 = 0` since `totalSlack4 = 0`
            have hge := sum_map_ge_mem (nonzeroKeys F u) w hw
              (fun w' => keyWeight x w' * fiberSlack4 (fiberMask F (maskOfList u) u w'))
            have hkw_pos : keyWeight x w ≥ 1 := by unfold keyWeight; split <;> omega
            have hsl_w : fiberSlack4 (fiberMask F (maskOfList u) u w) = 0 := by
              unfold totalSlack4 at hsl0
              have : keyWeight x w * fiberSlack4 (fiberMask F (maskOfList u) u w) = 0 := by omega
              rcases Nat.mul_eq_zero.1 this with h1 | h2
              · omega
              · exact h2
            have hw_keys : w ∈ dedup (F.map (outsideKey (maskOfList u))) := (List.mem_filter.1 hw).1
            have hne_w : ∃ r, r ∈ F ∧ outsideKey (maskOfList u) r = w :=
              List.mem_map.1 ((mem_dedup _ _).1 hw_keys)
            have huc_w : IsFiberUC 4 (fiberMask F (maskOfList u) u w) := by
              have := fiberMask_uc F u huc w; rwa [hu_len] at this
            have htop_w : (fiberMask F (maskOfList u) u w).testBit 15 = true := by
              have := fiberMask_hasTop F u huc hU w hne_w; rwa [hu_len] at this
            exact (fiberSlack4_eq_zero_iff _ huc_w htop_w).1 hsl_w
          have heq0 := hno_pair w0 w hw0_mem hw hw0_t ht_w
          exact hne (fun s hs => (heq0 s hs).trans (heq s hs))
        rw [hnil]; simp
      have hne_const : ∀ c1 c2, eqMask4 (fiberMask F (maskOfList u) u w0) c1 →
          c1 ≠ c2 → c1 < 65536 → c2 < 65536 →
          ¬ eqMask4 (fiberMask F (maskOfList u) u w0) c2 := by
        intro c1 c2 h1 hne h1lt h2lt h2
        apply hne
        apply Nat.eq_of_testBit_eq
        intro s
        by_cases hs : s < 16
        · rw [← h1 s hs, h2 s hs]
        · have h65 : (65536 : Nat) = 2 ^ 16 := rfl
          have hpow : 2 ^ 16 ≤ 2 ^ s := Nat.pow_le_pow_right (by omega) (by omega)
          have hb1 : c1.testBit s = false := Nat.testBit_lt_two_pow (by omega)
          have hb2 : c2.testBit s = false := Nat.testBit_lt_two_pow (by omega)
          rw [hb1, hb2]
      rcases hw0_t with h | h | h | h | h | h
      · refine ⟨0, by omega, ?_⟩
        simp only [bitTightWeight]
        have := hzero_other T12 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        have := hzero_other T13 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        have := hzero_other T23 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        omega
      · refine ⟨0, by omega, ?_⟩
        simp only [bitTightWeight]
        have := hzero_other T12 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        have := hzero_other T13 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        have := hzero_other T23 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        omega
      · refine ⟨0, by omega, ?_⟩
        simp only [bitTightWeight]
        have := hzero_other T12 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        have := hzero_other T13 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        have := hzero_other T23 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        omega
      · refine ⟨1, by omega, ?_⟩
        simp only [bitTightWeight]
        have := hzero_other T02 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        have := hzero_other T03 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        have := hzero_other T23 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        omega
      · refine ⟨1, by omega, ?_⟩
        simp only [bitTightWeight]
        have := hzero_other T02 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        have := hzero_other T03 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        have := hzero_other T23 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        omega
      · refine ⟨2, by omega, ?_⟩
        simp only [bitTightWeight]
        have := hzero_other T01 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        have := hzero_other T03 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        have := hzero_other T13 (hne_const _ _ h (by decide) (by decide) (by decide)) (by decide)
        omega
    obtain ⟨i, hi, hbit_eq⟩ := hex_bit
    have hbal := tight_bit_balance F x u hnd huc hu_len hx hU hmin hmax hfail i hi
    -- Plug `bitTightWeight = allTightWeight`, `totalSlack4 = 0`, `5 * allTightWeight ≥ 3*N - 2*b - 6`:
    -- `hbal` gives `120 * allTightWeight + 24 * b + 72 ≤ 16 * N`,
    -- while `24 * (5 * allTightWeight) ≥ 24 * (3*N - 2*b - 6) = 72*N - 48*b - 144`,
    -- so `72*N - 24*b - 72 ≤ 16*N ⇒ 56*N ≤ 24*b + 72`, contradicting `3*b + 9 ≤ 2*N` (which gives `24*b + 72 ≤ 16*N`)!
    omega

/-! ### Theorem 3: End-to-End Zero-Entropy Inter-Fiber Join Bound (`3*b + 27 + 5*(N%3) ≤ 2*N`) -/

/-- Helper: If a `Nodup` list `L` has `L.length ≤ 2` and is closed under bitwise OR,
    then there exist `g1, g2` with `(g1 ||| g2) = g2` and `∀ w ∈ L, w = g1 ∨ w = g2`. -/
private theorem uc_list_le2_chain (L : List Nat) (hlen : L.length ≤ 2)
    (huc : ∀ a, a ∈ L → ∀ b, b ∈ L → (a ||| b) ∈ L) :
    ∃ g1 g2, (g1 ||| g2) = g2 ∧ ∀ w, w ∈ L → w = g1 ∨ w = g2 := by
  match L with
  | [] => exact ⟨0, 0, rfl, fun _ h => by cases h⟩
  | [a] => exact ⟨a, a, Nat.or_self a, fun w hw => by simp at hw; exact Or.inl hw⟩
  | [a, b] =>
    have hab := huc a (by simp) b (by simp)
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hab
    rcases hab with h1 | h2
    · exact ⟨b, a, by rw [Nat.or_comm]; exact h1, fun w hw => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl; exact Or.inr rfl; exact Or.inl rfl⟩
    · exact ⟨a, b, h2, fun w hw => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
        exact hw⟩
  | a :: b :: c :: t => simp at hlen

/-- Helper: If `L.Nodup` and `∑_{w ∈ L} keyWeight x w > 3`, then `L` has two distinct elements. -/
private theorem exists_two_of_weight_gt3 (L : List Nat) (x : Nat) (hnd : L.Nodup)
    (hgt : (L.map (keyWeight x)).sum > 3) :
    ∃ a b, a ∈ L ∧ b ∈ L ∧ a ≠ b := by
  match L with
  | [] => simp at hgt
  | [a] =>
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero] at hgt
    have : keyWeight x a ≤ 3 := by unfold keyWeight; split <;> omega
    omega
  | a :: b :: t =>
    rw [List.nodup_cons] at hnd
    have hne : a ≠ b := fun h => hnd.1 (by simp [h])
    exact ⟨a, b, by simp, by simp, hne⟩

/-- Helper: If `a ≠ b`, there exists a bit `v` where one is `false` and the other is `true`. -/
private theorem exists_diff_bit (a b : Nat) (hne : a ≠ b) :
    ∃ v, (a.testBit v = false ∧ b.testBit v = true) ∨ (b.testBit v = false ∧ a.testBit v = true) := by
  apply Classical.byContradiction
  intro hall
  apply hne
  apply Nat.eq_of_testBit_eq
  intro v
  have hv : ¬ ((a.testBit v = false ∧ b.testBit v = true) ∨ (b.testBit v = false ∧ a.testBit v = true)) :=
    fun h => hall ⟨v, h⟩
  cases ha : a.testBit v <;> cases hb : b.testBit v <;> simp [ha, hb] at hv ⊢

/-- Theorem 3 (NEW End-to-End Strengthened Bound for `k = 4`):
    Under the full Weighted P2 failure hypothesis `∀ v, v ≠ x → 3 * wp2Loss2N F x v ≥ 2 * F.length`,
    for EVERY finite union-closed family `F` with `F.length ≥ 877`:
    `3 * deg F x + 27 + 5 * (F.length % 3) ≤ 2 * F.length`!
    (More than doubling `ResearchV2`'s constant `12 → 27` at `N ≡ 0 (mod 3)`,
    `17 → 32` at `N ≡ 1 (mod 3)`, `22 → 37` at `N ≡ 2 (mod 3)`!) -/
theorem k4_end_to_end_27 (F : List Nat) (x : Nat) (u : List Nat)
    (hnd : F.Nodup) (huc : UnionClosed F)
    (hu_len : u.length = 4) (hx : x ∉ u)
    (hU : maskOfList u ∈ F)
    (hmin : ∀ r, r ∈ F → r.testBit x = false → r ≠ 0 →
      (r &&& maskOfList u) = r → r = maskOfList u)
    (hmax_all : ∀ v, deg F x ≥ deg F v)
    (hfail_all : ∀ v, v ≠ x → 3 * wp2Loss2N F x v ≥ 2 * F.length)
    (hN : F.length ≥ 877) :
    3 * deg F x + 27 + 5 * (F.length % 3) ≤ 2 * F.length := by
  have hmax_u : ∀ y, y ∈ u → deg F x ≥ deg F y := fun y _ => hmax_all y
  have hfail_u : ∀ y, y ∈ u → 3 * wp2Loss2N F x y ≥ 2 * F.length :=
    fun y hy => hfail_all y (fun h => hx (h ▸ hy))
  obtain ⟨hgl, hsz⟩ := k4_global_slack_identity F x u hnd huc hu_len hx hU hmin hmax_u hfail_u
  -- If `totalSlack4 ≥ 24`, then `4 * (2*N - 3*b) ≥ 3*24 + 36 + 20*(N%3) = 108 + 20*(N%3)`,
  -- giving `2*N - 3*b ≥ 27 + 5*(N%3)` immediately!
  by_cases hsl24 : totalSlack4 F u x ≥ 24
  · omega
  -- Otherwise `totalSlack4 ≤ 23`. We may also assume `2*F.length - 3*deg F x ≤ 26 + 5*(F.length % 3)`,
  -- hence `2*F.length ≤ 3*deg F x + 36`!
  apply Classical.byContradiction
  intro hbad
  have hDelta_le : 2 * F.length ≤ 3 * deg F x + 36 := by omega
  have hsl_le22 : totalSlack4 F u x ≤ 22 := by omega
  let keys := dedup (F.map (outsideKey (maskOfList u)))
  let rest := nonzeroKeys F u
  have hk_nd : keys.Nodup := nodup_dedup _
  have hrest_nd : rest.Nodup := nodup_filter _ keys hk_nd
  have htm := tight_mass_lower_bound F x u huc hu_len hU
  -- Define `G` = nonzero keys `w` with `0 ∈ F_w` and at least 3 singletons in `F_w`!
  -- This predicate is 100% monotone under inter-fiber joins (so `G` is union-closed)
  -- AND every `w ∈ G` has `fiberSlack4 F_w ≥ 8`!
  let isJoinCore (m : Nat) : Bool :=
    decide (fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8 ≥ 3) && m.testBit 0
  let G := rest.filter (fun w => isJoinCore (fiberMask F (maskOfList u) u w))
  have hG_slack8 : ∀ w, w ∈ G → fiberSlack4 (fiberMask F (maskOfList u) u w) ≥ 8 := by
    intro w hw
    have hw_r := (List.mem_filter.1 hw).1
    have hw_c := (List.mem_filter.1 hw).2
    dsimp [isJoinCore] at hw_c
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hw_c
    have hkw := (mem_dedup _ _).1 (List.mem_filter.1 hw_r).1
    have hne := List.mem_map.1 hkw
    let m := fiberMask F (maskOfList u) u w
    have huc_m : IsFiberUC 4 m := by have := fiberMask_uc F u huc w; rwa [hu_len] at this
    have htop_m : m.testBit 15 = true := by have := fiberMask_hasTop F u huc hU w hne; rwa [hu_len] at this
    have hp := uc4_profile_bounds m huc_m
    have he : fbit m 0 ≤ 1 := fbit_le_one m 0
    have ha : fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8 ≤ 4 := by
      have := fbit_le_one m 1; have := fbit_le_one m 2; have := fbit_le_one m 4; have := fbit_le_one m 8; omega
    have h15 : fbit m 15 = 1 := (fbit_eq_one_iff m 15).2 htop_m
    have hsing : fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8 ≥ 3 := hw_c.1
    change fiberSlack4 m ≥ 8
    unfold fiberSlack4
    rw [fiberSize4_eq, fiberInc4_eq]
    omega
  -- `8 * G.length ≤ totalSlack4 ≤ 22 ⇒ G.length ≤ 2`!
  have hG_le2 : G.length ≤ 2 := by
    have h1 : 8 * G.length ≤ (G.map (fun w =>
        keyWeight x w * fiberSlack4 (fiberMask F (maskOfList u) u w))).sum := by
      rw [← sum_map_const G 8]
      apply sum_map_le
      intro w hw
      have hsl8 := hG_slack8 w hw
      have hkw_pos : keyWeight x w ≥ 1 := by unfold keyWeight; split <;> omega
      exact Nat.le_trans (by omega : 8 ≤ 1 * 8) (Nat.mul_le_mul hkw_pos hsl8)
    have h2 := sum_map_filter_le rest
      (fun w => isJoinCore (fiberMask F (maskOfList u) u w))
      (fun w => keyWeight x w * fiberSlack4 (fiberMask F (maskOfList u) u w))
    unfold totalSlack4 at hsl_le22
    dsimp only [G, rest] at h1 h2 ⊢
    omega
  -- Helper: join of two nonzero keys in `rest` is in `rest`
  have hrest_join : ∀ a b, a ∈ rest → b ∈ rest → (a ||| b) ∈ rest := by
    intro a b ha hb
    obtain ⟨ra, hra, hwa⟩ := List.mem_map.1 ((mem_dedup _ _).1 (List.mem_filter.1 ha).1)
    obtain ⟨rb, hrb, hwb⟩ := List.mem_map.1 ((mem_dedup _ _).1 (List.mem_filter.1 hb).1)
    have hab_key : outsideKey (maskOfList u) (ra ||| rb) = a ||| b := by
      rw [outsideKey_or, hwa, hwb]
    have hab_ne0 : a ||| b ≠ 0 := by
      have ha_ne0 : a ≠ 0 := of_decide_eq_true (List.mem_filter.1 ha).2
      intro h0; apply ha_ne0; apply Nat.eq_of_testBit_eq; intro j
      have := congrArg (fun m => m.testBit j) h0
      rw [Nat.testBit_or, Nat.zero_testBit] at this
      cases h : a.testBit j <;> simp [h] at this ⊢
    dsimp only [rest]; unfold nonzeroKeys
    rw [List.mem_filter]
    exact ⟨(mem_dedup _ _).2 (List.mem_map.2 ⟨ra ||| rb, huc ra hra rb hrb, hab_key⟩),
           decide_eq_true hab_ne0⟩
  -- `G` is union-closed!
  have hG_uc : ∀ a, a ∈ G → ∀ b, b ∈ G → (a ||| b) ∈ G := by
    intro a ha b hb
    have ha_r := (List.mem_filter.1 ha).1
    have hb_r := (List.mem_filter.1 hb).1
    have ha_c := (List.mem_filter.1 ha).2
    have hb_c := (List.mem_filter.1 hb).2
    dsimp [isJoinCore] at ha_c hb_c
    simp only [Bool.and_eq_true, decide_eq_true_eq] at ha_c hb_c
    have hab_r := hrest_join a b ha_r hb_r
    have hab_0 : (fiberMask F (maskOfList u) u (a ||| b)).testBit 0 = true := by
      have := fiberMask_join_sub F u huc a b 0 0 ha_c.2 hb_c.2
      simpa [Nat.or_zero] using this
    have hsub_a : ∀ s, (fiberMask F (maskOfList u) u a).testBit s = true →
        (fiberMask F (maskOfList u) u (a ||| b)).testBit s = true := by
      intro s hs
      have := fiberMask_join_sub F u huc a b s 0 hs hb_c.2
      simpa [Nat.or_zero] using this
    have h1 := fbit_sub (hsub_a 1)
    have h2 := fbit_sub (hsub_a 2)
    have h4 := fbit_sub (hsub_a 4)
    have h8 := fbit_sub (hsub_a 8)
    rw [List.mem_filter]
    refine ⟨hab_r, ?_⟩
    dsimp [isJoinCore]
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨by omega, hab_0⟩
  -- Chain structure of `G`: `G ⊆ {g1, g2}` with `(g1 ||| g2) = g2`!
  obtain ⟨g1, g2, hchain, hG_mem⟩ := uc_list_le2_chain G hG_le2 hG_uc
  -- Cross-join of any two tight keys of distinct types lands in `G`!
  have hcross : ∀ a b, a ∈ rest → b ∈ rest →
      isTight4 (fiberMask F (maskOfList u) u a) →
      isTight4 (fiberMask F (maskOfList u) u b) →
      ¬ eqMask4 (fiberMask F (maskOfList u) u a) (fiberMask F (maskOfList u) u b) →
      (a ||| b) ∈ G := by
    intro a b ha hb hta htb hne
    have hab_r := hrest_join a b ha hb
    have hz_a := tight4_has_zero _ hta
    have hz_b := tight4_has_zero _ htb
    have hab_0 : (fiberMask F (maskOfList u) u (a ||| b)).testBit 0 = true := by
      have := fiberMask_join_sub F u huc a b 0 0 hz_a hz_b
      simpa [Nat.or_zero] using this
    have hsub : ∀ s, ((fiberMask F (maskOfList u) u a).testBit s = true ∨
        (fiberMask F (maskOfList u) u b).testBit s = true) →
        (fiberMask F (maskOfList u) u (a ||| b)).testBit s = true := by
      intro s hs
      rcases hs with h1 | h2
      · have := fiberMask_join_sub F u huc a b s 0 h1 hz_b; simpa [Nat.or_zero] using this
      · have := fiberMask_join_sub F u huc a b 0 s hz_a h2; simpa [Nat.zero_or] using this
    let ma := fiberMask F (maskOfList u) u a
    let mb := fiberMask F (maskOfList u) u b
    let mab := fiberMask F (maskOfList u) u (a ||| b)
    have hsing : fbit mab 1 + fbit mab 2 + fbit mab 4 + fbit mab 8 ≥ 3 := by
      have hs1 : fbit ma 1 ≤ fbit mab 1 ∧ fbit ma 2 ≤ fbit mab 2 ∧ fbit ma 4 ≤ fbit mab 4 ∧ fbit ma 8 ≤ fbit mab 8 :=
        ⟨fbit_sub (fun h => hsub 1 (Or.inl h)), fbit_sub (fun h => hsub 2 (Or.inl h)),
         fbit_sub (fun h => hsub 4 (Or.inl h)), fbit_sub (fun h => hsub 8 (Or.inl h))⟩
      have hs2 : fbit mb 1 ≤ fbit mab 1 ∧ fbit mb 2 ≤ fbit mab 2 ∧ fbit mb 4 ≤ fbit mab 4 ∧ fbit mb 8 ≤ fbit mab 8 :=
        ⟨fbit_sub (fun h => hsub 1 (Or.inr h)), fbit_sub (fun h => hsub 2 (Or.inr h)),
         fbit_sub (fun h => hsub 4 (Or.inr h)), fbit_sub (fun h => hsub 8 (Or.inr h))⟩
      have hneq_case : ∀ c1 c2, eqMask4 ma c1 → eqMask4 mb c2 → c1 = c2 → False := by
        intro c1 c2 h1 h2 hc; subst hc; apply hne; intro s hs; rw [h1 s hs, h2 s hs]
      have hget : ∀ m c s, eqMask4 m c → s < 16 → fbit m s = fbit c s := by
        intro m c s h hs; unfold fbit; rw [h s hs]
      have hv :
          (fbit T01 1 = 1 ∧ fbit T01 2 = 1) ∧
          (fbit T02 1 = 1 ∧ fbit T02 4 = 1) ∧
          (fbit T03 1 = 1 ∧ fbit T03 8 = 1) ∧
          (fbit T12 2 = 1 ∧ fbit T12 4 = 1) ∧
          (fbit T13 2 = 1 ∧ fbit T13 8 = 1) ∧
          (fbit T23 4 = 1 ∧ fbit T23 8 = 1) := by decide
      rcases hta with h1 | h1 | h1 | h1 | h1 | h1 <;>
      rcases htb with h2 | h2 | h2 | h2 | h2 | h2
      all_goals first
        | exact False.elim (hneq_case _ _ h1 h2 rfl)
        | (have := hget ma _ 1 h1 (by omega); have := hget ma _ 2 h1 (by omega);
           have := hget ma _ 4 h1 (by omega); have := hget ma _ 8 h1 (by omega);
           have := hget mb _ 1 h2 (by omega); have := hget mb _ 2 h2 (by omega);
           have := hget mb _ 4 h2 (by omega); have := hget mb _ 8 h2 (by omega);
           omega)
    rw [List.mem_filter]
    refine ⟨hab_r, ?_⟩
    dsimp [isJoinCore]
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨hsing, hab_0⟩
  -- Every single tight type `t` has `2 * tightWeight F u x t ≤ allTightWeight F u x + 8`!
  have hbal0 := tight_bit_balance F x u hnd huc hu_len hx hU hmin hmax_u hfail_u 0 (by omega)
  have hbal1 := tight_bit_balance F x u hnd huc hu_len hx hU hmin hmax_u hfail_u 1 (by omega)
  have hbal2 := tight_bit_balance F x u hnd huc hu_len hx hU hmin hmax_u hfail_u 2 (by omega)
  have htype_le : ∀ t, t ∈ [T01, T02, T03, T12, T13, T23] →
      2 * tightWeight F u x t ≤ allTightWeight F u x + 8 := by
    intro t ht
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
    simp only [bitTightWeight] at hbal0 hbal1 hbal2
    rcases ht with rfl | rfl | rfl | rfl | rfl | rfl <;> omega
  -- Helper: Any sublist `S` of `rest` consisting of tight keys all having `w.testBit v = true`
  -- (with `v ∉ u`) satisfies `15 * (S.map (keyWeight x)).sum ≤ 4 * F.length - 3 * deg F x`!
  have hbit_cap : ∀ (S : List Nat) (v : Nat), S.Nodup → v ∉ u →
      (∀ w, w ∈ S → w ∈ rest ∧ w.testBit v = true ∧ isTight4 (fiberMask F (maskOfList u) u w)) →
      15 * (S.map (keyWeight x)).sum + 3 * deg F x ≤ 4 * F.length := by
    intro S v hS_nd hvu hS
    -- Show `(S.map (fun w => keyWeight x w * fiberSize 4 F_w)).sum ≤ ((keys.filter (·.testBit v)).map ...).sum`
    have hsub_keys : ∀ w, w ∈ S → w ∈ keys.filter (fun w => w.testBit v) := by
      intro w hw
      obtain ⟨hwr, hwv, _⟩ := hS w hw
      exact List.mem_filter.2 ⟨(List.mem_filter.1 hwr).1, hwv⟩
    have hle_sum : ∀ (L1 L2 : List Nat) (f : Nat → Nat),
        L1.Nodup → (∀ a, a ∈ L1 → a ∈ L2) → L2.Nodup → (L1.map f).sum ≤ (L2.map f).sum := by
      intro L1 L2 f h1 hsub h2
      induction L1 generalizing L2 with
      | nil => simp
      | cons a t ih =>
        rw [List.nodup_cons] at h1
        have ha2 : a ∈ L2 := hsub a List.mem_cons_self
        rw [sum_map_extract L2 a h2 ha2 f]
        simp only [List.map_cons, List.sum_cons]
        have ht_sub : ∀ b, b ∈ t → b ∈ L2.filter (fun w => decide (w ≠ a)) := by
          intro b hb
          have hne : b ≠ a := fun h => h1.1 (h ▸ hb)
          exact List.mem_filter.2 ⟨hsub b (List.mem_cons_of_mem a hb), decide_eq_true hne⟩
        have hih := ih (L2.filter (fun w => decide (w ≠ a))) h1.2 ht_sub (nodup_filter _ L2 h2)
        omega
    have h5S : 5 * (S.map (keyWeight x)).sum =
        (S.map (fun w => keyWeight x w * fiberSize u.length (fiberMask F (maskOfList u) u w))).sum := by
      rw [← sum_map_mul_left]
      apply sum_map_congr
      intro w hw
      rw [hu_len, fiberSize4_tight _ (hS w hw).2.2, Nat.mul_comm]
    have hle1 := hle_sum S (keys.filter (fun w => w.testBit v))
      (fun w => keyWeight x w * fiberSize u.length (fiberMask F (maskOfList u) u w))
      hS_nd hsub_keys (nodup_filter _ keys hk_nd)
    have hle2 := sum_weight_fiberSize_bit_le F keys x u hnd hk_nd hx v hvu
    by_cases hvx : v = x
    · rw [ite_eq_left hvx] at hle2
      omega
    · rw [ite_eq_right hvx] at hle2
      have hfail_v := (wp2_ge_third_iff F x v (hmax_all v)).1 (hfail_all v hvx)
      omega
  -- Helper: Any `w ∈ rest` with `w.testBit v = true` has `v ∉ u`!
  have hv_not_u : ∀ w v, w ∈ rest → w.testBit v = true → v ∉ u := by
    intro w v hw hwv hvu
    obtain ⟨r, _, hwr⟩ := List.mem_map.1 ((mem_dedup _ _).1 (List.mem_filter.1 hw).1)
    have := congrArg (fun m => m.testBit v) hwr
    rw [testBit_outsideKey, testBit_maskOfList] at this
    simp [hvu] at this
    rw [this] at hwv
    cases hwv
  -- For any tight type `t` (`t ∈ [T01..T23]`), define `A_lo t`, `A_hi t`, `B t`, `B_lo t`:
  let A (t : Nat) := rest.filter (fun w => eqMask4b (fiberMask F (maskOfList u) u w) t)
  let A_lo (t : Nat) := (A t).filter (fun w => decide ((w &&& g1) = w))
  let A_hi (t : Nat) := (A t).filter (fun w => !decide ((w &&& g1) = w))
  let B (t : Nat) := rest.filter (fun w =>
    isTight4b (fiberMask F (maskOfList u) u w) && !eqMask4b (fiberMask F (maskOfList u) u w) t)
  let B_lo (t : Nat) := (B t).filter (fun w => decide ((w &&& g1) = w))
  -- Check whether ANY of the 6 tight types has `((A_hi t).map (keyWeight x)).sum > 3`!
  have hhi_le3 : ∀ t, t ∈ [T01, T02, T03, T12, T13, T23] →
      ((A_hi t).map (keyWeight x)).sum ≤ 3 := by
    intro t ht_mem
    have ht_lt : t < 65536 := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ht_mem
      rcases ht_mem with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
    apply Classical.byContradiction
    intro hgt
    have hgt3 : ((A_hi t).map (keyWeight x)).sum > 3 := by omega
    have hAhi_nd : (A_hi t).Nodup := nodup_filter _ _ (nodup_filter _ _ hrest_nd)
    obtain ⟨a, a', ha, ha', hne_aa'⟩ := exists_two_of_weight_gt3 (A_hi t) x hAhi_nd hgt3
    -- Note `B t` has weight `allTightWeight - tightWeight t`
    have hB_wt : ((B t).map (keyWeight x)).sum + tightWeight F u x t = allTightWeight F u x := by
      unfold allTightWeight tightWeight
      have hsplit := sum_map_filter_split (rest.filter (fun w => isTight4b (fiberMask F (maskOfList u) u w)))
        (fun w => eqMask4b (fiberMask F (maskOfList u) u w) t) (keyWeight x)
      have h1 : ((rest.filter (fun w => isTight4b (fiberMask F (maskOfList u) u w))).filter
          (fun w => eqMask4b (fiberMask F (maskOfList u) u w) t)) =
          rest.filter (fun w => eqMask4b (fiberMask F (maskOfList u) u w) t) := by
        rw [List.filter_filter]
        apply List.filter_congr
        intro w _
        cases he : eqMask4b (fiberMask F (maskOfList u) u w) t
        · simp
        · have ht_w : isTight4b (fiberMask F (maskOfList u) u w) = true := by
            unfold isTight4b
            simp only [List.mem_cons, List.not_mem_nil, or_false] at ht_mem
            rcases ht_mem with rfl | rfl | rfl | rfl | rfl | rfl <;> simp [he]
          simp [ht_w]
      have h2 : ((rest.filter (fun w => isTight4b (fiberMask F (maskOfList u) u w))).filter
          (fun w => !eqMask4b (fiberMask F (maskOfList u) u w) t)) = B t := by
        dsimp [B]
        rw [List.filter_filter]
        apply List.filter_congr
        intro w _; rw [Bool.and_comm]
      rw [h1, h2] at hsplit
      dsimp only [rest] at hsplit
      omega
    have htle := htype_le t ht_mem
    have hB_pos : ((B t).map (keyWeight x)).sum ≥ 1 := by omega
    -- Hence `B t` is nonempty! Pick `b0 ∈ B t`!
    have hB_ne : ∃ b0, b0 ∈ B t := by
      cases hBl : B t with
      | nil => rw [hBl] at hB_pos; simp at hB_pos
      | cons b0 _ => exact ⟨b0, by simp⟩
    obtain ⟨b0, hb0⟩ := hB_ne
    -- Every `c ∈ A_hi t` and `b ∈ B t` satisfy `c ||| b = g2`!
    have hjoin_g2 : ∀ c b, c ∈ A_hi t → b ∈ B t → c ||| b = g2 := by
      intro c b hc hb
      have hc_A := (List.mem_filter.1 hc).1
      have hc_hi : (c &&& g1) ≠ c := by
        have := (List.mem_filter.1 hc).2
        simp only [Bool.not_eq_true', decide_eq_false_iff_not] at this
        exact this
      have hc_r := (List.mem_filter.1 hc_A).1
      have hc_eq : eqMask4 (fiberMask F (maskOfList u) u c) t :=
        (eqMask4b_iff _ t ht_lt).1 (List.mem_filter.1 hc_A).2
      have htc : isTight4 (fiberMask F (maskOfList u) u c) := by
        unfold isTight4
        simp only [List.mem_cons, List.not_mem_nil, or_false] at ht_mem
        rcases ht_mem with rfl | rfl | rfl | rfl | rfl | rfl
        · exact Or.inl hc_eq
        · exact Or.inr (Or.inl hc_eq)
        · exact Or.inr (Or.inr (Or.inl hc_eq))
        · exact Or.inr (Or.inr (Or.inr (Or.inl hc_eq)))
        · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hc_eq))))
        · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hc_eq))))
      have hb_r := (List.mem_filter.1 hb).1
      have hb_c := (List.mem_filter.1 hb).2
      simp only [Bool.and_eq_true, Bool.not_eq_true'] at hb_c
      have htb : isTight4 (fiberMask F (maskOfList u) u b) := (isTight4b_iff _).1 hb_c.1
      have hne_cb : ¬ eqMask4 (fiberMask F (maskOfList u) u c) (fiberMask F (maskOfList u) u b) := by
        intro heq
        have hb_t : eqMask4 (fiberMask F (maskOfList u) u b) t :=
          fun s hs => (heq s hs).symm.trans (hc_eq s hs)
        have := (eqMask4b_iff _ t ht_lt).2 hb_t
        rw [this] at hb_c; cases hb_c.2
      have hmemG := hcross c b hc_r hb_r htc htb hne_cb
      rcases hG_mem (c ||| b) hmemG with h1 | h2
      · exfalso; apply hc_hi
        apply Nat.eq_of_testBit_eq; intro j
        have hj := congrArg (fun m => m.testBit j) h1
        rw [Nat.testBit_or] at hj
        rw [Nat.testBit_and, ← hj]
        cases c.testBit j <;> simp
      · exact h2
    -- Pick a distinguishing bit `v` between `a` and `a'`
    obtain ⟨v, hv⟩ := exists_diff_bit a a' hne_aa'
    have hrun : ∀ c1 c2, c1 ∈ A_hi t → c2 ∈ A_hi t →
        c1.testBit v = false → c2.testBit v = true → False := by
      intro c1 c2 hc1 hc2 h1 h2
      have hg2v : g2.testBit v = true := by
        have := congrArg (fun m => m.testBit v) (hjoin_g2 c2 b0 hc2 hb0)
        rw [Nat.testBit_or, h2] at this
        simpa using this.symm
      have hc2_r := (List.mem_filter.1 (List.mem_filter.1 hc2).1).1
      have hvu := hv_not_u c2 v hc2_r h2
      have hall_v : ∀ b, b ∈ B t → b ∈ rest ∧ b.testBit v = true ∧ isTight4 (fiberMask F (maskOfList u) u b) := by
        intro b hb
        have hbr := (List.mem_filter.1 hb).1
        have hbt : isTight4 (fiberMask F (maskOfList u) u b) := by
          have hc := (List.mem_filter.1 hb).2
          simp only [Bool.and_eq_true] at hc
          exact (isTight4b_iff _).1 hc.1
        have hbv : b.testBit v = true := by
          have := congrArg (fun m => m.testBit v) (hjoin_g2 c1 b hc1 hb)
          rw [Nat.testBit_or, h1, hg2v] at this
          simpa using this
        exact ⟨hbr, hbv, hbt⟩
      have hcap := hbit_cap (B t) v (nodup_filter _ _ hrest_nd) hvu hall_v
      omega
    rcases hv with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact hrun a a' ha ha' h1 h2
    · exact hrun a' a ha' ha h1 h2
  -- Now EVERY `t` has `((A_hi t).map (keyWeight x)).sum ≤ 3`!
  -- First, for each `t`, `tightWeight t = ((A_lo t).map (keyWeight x)).sum + ((A_hi t).map (keyWeight x)).sum`.
  have hAt_split : ∀ t, tightWeight F u x t =
      ((A_lo t).map (keyWeight x)).sum + ((A_hi t).map (keyWeight x)).sum := fun t =>
    sum_map_filter_split (A t) (fun w => decide ((w &&& g1) = w)) (keyWeight x)
  have hsum_lo_big :
      ((A_lo T01).map (keyWeight x)).sum + ((A_lo T02).map (keyWeight x)).sum +
      ((A_lo T03).map (keyWeight x)).sum + ((A_lo T12).map (keyWeight x)).sum +
      ((A_lo T13).map (keyWeight x)).sum + ((A_lo T23).map (keyWeight x)).sum + 18 ≥
      allTightWeight F u x := by
    have hall := allTightWeight_eq_sum F u x
    have := hAt_split T01; have := hAt_split T02; have := hAt_split T03
    have := hAt_split T12; have := hAt_split T13; have := hAt_split T23
    have := hhi_le3 T01 (by simp); have := hhi_le3 T02 (by simp); have := hhi_le3 T03 (by simp)
    have := hhi_le3 T12 (by simp); have := hhi_le3 T13 (by simp); have := hhi_le3 T23 (by simp)
    omega
  -- Since `allTightWeight ≥ 260`, at least one `t ∈ [T01..T23]` has `((A_lo t).map (keyWeight x)).sum > 3`!
  have hex_lo : ∃ t, t ∈ [T01, T02, T03, T12, T13, T23] ∧ ((A_lo t).map (keyWeight x)).sum > 3 := by
    apply Classical.byContradiction
    intro hnone
    have hle : ∀ t, t ∈ [T01, T02, T03, T12, T13, T23] → ((A_lo t).map (keyWeight x)).sum ≤ 3 := by
      intro t ht; apply Classical.byContradiction; intro h; exact hnone ⟨t, ht, by omega⟩
    have := hle T01 (by simp); have := hle T02 (by simp); have := hle T03 (by simp)
    have := hle T12 (by simp); have := hle T13 (by simp); have := hle T23 (by simp)
    omega
  obtain ⟨t, ht_mem, hlo_gt3⟩ := hex_lo
  have ht_lt : t < 65536 := by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ht_mem
    rcases ht_mem with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
  have hAlo_nd : (A_lo t).Nodup := nodup_filter _ _ (nodup_filter _ _ hrest_nd)
  obtain ⟨a, a', ha, ha', hne_aa'⟩ := exists_two_of_weight_gt3 (A_lo t) x hAlo_nd hlo_gt3
  -- Every `c ∈ A_lo t` and `b ∈ B_lo t` satisfy `c ||| b = g1`!
  have hjoin_g1 : ∀ c b, c ∈ A_lo t → b ∈ B_lo t → c ||| b = g1 := by
    intro c b hc hb
    have hc_A := (List.mem_filter.1 hc).1
    have hc_lo : (c &&& g1) = c := of_decide_eq_true (List.mem_filter.1 hc).2
    have hb_B := (List.mem_filter.1 hb).1
    have hb_lo : (b &&& g1) = b := of_decide_eq_true (List.mem_filter.1 hb).2
    have hc_r := (List.mem_filter.1 hc_A).1
    have hc_eq : eqMask4 (fiberMask F (maskOfList u) u c) t :=
      (eqMask4b_iff _ t ht_lt).1 (List.mem_filter.1 hc_A).2
    have htc : isTight4 (fiberMask F (maskOfList u) u c) := by
      unfold isTight4
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ht_mem
      rcases ht_mem with rfl | rfl | rfl | rfl | rfl | rfl
      · exact Or.inl hc_eq
      · exact Or.inr (Or.inl hc_eq)
      · exact Or.inr (Or.inr (Or.inl hc_eq))
      · exact Or.inr (Or.inr (Or.inr (Or.inl hc_eq)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hc_eq))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hc_eq))))
    have hb_r := (List.mem_filter.1 hb_B).1
    have hb_c := (List.mem_filter.1 hb_B).2
    simp only [Bool.and_eq_true, Bool.not_eq_true'] at hb_c
    have htb : isTight4 (fiberMask F (maskOfList u) u b) := (isTight4b_iff _).1 hb_c.1
    have hne_cb : ¬ eqMask4 (fiberMask F (maskOfList u) u c) (fiberMask F (maskOfList u) u b) := by
      intro heq
      have hb_t : eqMask4 (fiberMask F (maskOfList u) u b) t :=
        fun s hs => (heq s hs).symm.trans (hc_eq s hs)
      have := (eqMask4b_iff _ t ht_lt).2 hb_t
      rw [this] at hb_c; cases hb_c.2
    have hmemG := hcross c b hc_r hb_r htc htb hne_cb
    rcases hG_mem (c ||| b) hmemG with h1 | h2
    · exact h1
    · -- `(c ||| b) = g2` AND `c, b ⊆ g1` AND `(g1 ||| g2) = g2` ⇒ `g2 = g1`!
      have hg2_eq_g1 : g2 = g1 := by
        apply Nat.eq_of_testBit_eq; intro j
        have hch := congrArg (fun m => m.testBit j) hchain
        have h2j := congrArg (fun m => m.testBit j) h2
        have hcj := congrArg (fun m => m.testBit j) hc_lo
        have hbj := congrArg (fun m => m.testBit j) hb_lo
        rw [Nat.testBit_or] at hch h2j
        rw [Nat.testBit_and] at hcj hbj
        cases hg1 : g1.testBit j <;> cases hg2 : g2.testBit j <;>
        cases hcb : c.testBit j <;> cases hbb : b.testBit j <;>
          simp only [hg1, hg2, hcb, hbb, Bool.or_false, Bool.or_true,
            Bool.and_false, Bool.and_true] at hch h2j hcj hbj ⊢ <;>
          first | rfl | exact absurd hch (by decide) | exact absurd h2j (by decide)
                | exact absurd hcj (by decide) | exact absurd hbj (by decide)
      rw [h2, hg2_eq_g1]
  -- Lower bound on `((B_lo t).map (keyWeight x)).sum`:
  have hBlo_wt : ((B_lo t).map (keyWeight x)).sum + tightWeight F u x t + 18 ≥ allTightWeight F u x := by
    -- `((rest.filter (isTight4b && not_le_g1)).map (keyWeight x)).sum ≤ 18`
    have hall_hi_le18 :
        (((rest.filter (fun w => isTight4b (fiberMask F (maskOfList u) u w))).filter
          (fun w => !decide ((w &&& g1) = w))).map (keyWeight x)).sum ≤ 18 := by
      have hcomm : ∀ (p : Nat → Bool),
          (rest.filter p).filter (fun w => !decide ((w &&& g1) = w)) =
          (rest.filter (fun w => !decide ((w &&& g1) = w))).filter p := by
        intro p; rw [List.filter_filter, List.filter_filter]
        apply List.filter_congr; intro w _; rw [Bool.and_comm]
      rw [hcomm, sum_filter_isTight4b_eq F u (rest.filter (fun w => !decide ((w &&& g1) = w))) x]
      rw [← hcomm, ← hcomm, ← hcomm, ← hcomm, ← hcomm, ← hcomm]
      dsimp only [A_hi, A] at hhi_le3
      have := hhi_le3 T01 (by simp); have := hhi_le3 T02 (by simp); have := hhi_le3 T03 (by simp)
      have := hhi_le3 T12 (by simp); have := hhi_le3 T13 (by simp); have := hhi_le3 T23 (by simp)
      omega
    have hB_split := sum_map_filter_split (B t) (fun w => decide ((w &&& g1) = w)) (keyWeight x)
    have hBhi_le : (((B t).filter (fun w => !decide ((w &&& g1) = w))).map (keyWeight x)).sum ≤
        (((rest.filter (fun w => isTight4b (fiberMask F (maskOfList u) u w))).filter
          (fun w => !decide ((w &&& g1) = w))).map (keyWeight x)).sum := by
      have heq : (B t).filter (fun w => !decide ((w &&& g1) = w)) =
          ((rest.filter (fun w => isTight4b (fiberMask F (maskOfList u) u w))).filter
            (fun w => !decide ((w &&& g1) = w))).filter
            (fun w => !eqMask4b (fiberMask F (maskOfList u) u w) t) := by
        dsimp [B]
        rw [List.filter_filter, List.filter_filter, List.filter_filter]
        apply List.filter_congr
        intro w _
        cases isTight4b (fiberMask F (maskOfList u) u w) <;>
        cases eqMask4b (fiberMask F (maskOfList u) u w) t <;>
        cases decide ((w &&& g1) = w) <;> rfl
      rw [heq]
      exact sum_map_filter_le _ _ _
    have hB_wt : ((B t).map (keyWeight x)).sum + tightWeight F u x t = allTightWeight F u x := by
      unfold allTightWeight tightWeight
      have hsplit := sum_map_filter_split (rest.filter (fun w => isTight4b (fiberMask F (maskOfList u) u w)))
        (fun w => eqMask4b (fiberMask F (maskOfList u) u w) t) (keyWeight x)
      have h1 : ((rest.filter (fun w => isTight4b (fiberMask F (maskOfList u) u w))).filter
          (fun w => eqMask4b (fiberMask F (maskOfList u) u w) t)) =
          rest.filter (fun w => eqMask4b (fiberMask F (maskOfList u) u w) t) := by
        rw [List.filter_filter]
        apply List.filter_congr
        intro w _
        cases he : eqMask4b (fiberMask F (maskOfList u) u w) t
        · simp
        · have ht_w : isTight4b (fiberMask F (maskOfList u) u w) = true := by
            unfold isTight4b
            simp only [List.mem_cons, List.not_mem_nil, or_false] at ht_mem
            rcases ht_mem with rfl | rfl | rfl | rfl | rfl | rfl <;> simp [he]
          simp [ht_w]
      have h2 : ((rest.filter (fun w => isTight4b (fiberMask F (maskOfList u) u w))).filter
          (fun w => !eqMask4b (fiberMask F (maskOfList u) u w) t)) = B t := by
        dsimp [B]; rw [List.filter_filter]; apply List.filter_congr; intro w _; rw [Bool.and_comm]
      rw [h1, h2] at hsplit
      dsimp only [rest] at hsplit
      omega
    dsimp only [B_lo]
    omega
  -- Pick distinguishing bit `v` between `a` and `a'` in `A_lo t`!
  obtain ⟨v, hv⟩ := exists_diff_bit a a' hne_aa'
  have hrun_lo : ∀ c1 c2, c1 ∈ A_lo t → c2 ∈ A_lo t →
      c1.testBit v = false → c2.testBit v = true → False := by
    intro c1 c2 hc1 hc2 h1 h2
    have hc2_lo : (c2 &&& g1) = c2 := of_decide_eq_true (List.mem_filter.1 hc2).2
    have hg1v : g1.testBit v = true := by
      have := congrArg (fun m => m.testBit v) hc2_lo
      rw [Nat.testBit_and, h2] at this
      simpa using this
    have hc2_r := (List.mem_filter.1 (List.mem_filter.1 hc2).1).1
    have hvu := hv_not_u c2 v hc2_r h2
    have hall_v : ∀ b, b ∈ B_lo t → b ∈ rest ∧ b.testBit v = true ∧ isTight4 (fiberMask F (maskOfList u) u b) := by
      intro b hb
      have hb_B := (List.mem_filter.1 hb).1
      have hbr := (List.mem_filter.1 hb_B).1
      have hbt : isTight4 (fiberMask F (maskOfList u) u b) := by
        have hc := (List.mem_filter.1 hb_B).2
        simp only [Bool.and_eq_true] at hc
        exact (isTight4b_iff _).1 hc.1
      have hbv : b.testBit v = true := by
        have := congrArg (fun m => m.testBit v) (hjoin_g1 c1 b hc1 hb)
        rw [Nat.testBit_or, h1, hg1v] at this
        simpa using this
      exact ⟨hbr, hbv, hbt⟩
    have hcap := hbit_cap (B_lo t) v (nodup_filter _ _ (nodup_filter _ _ hrest_nd)) hvu hall_v
    have htle := htype_le t ht_mem
    omega
  rcases hv with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact hrun_lo a a' ha ha' h1 h2
  · exact hrun_lo a' a ha' ha h1 h2

end Frankl
