import GeneralUC

/-!
# FiberDecomp.lean
General `k`-fiber decomposition of an arbitrary finite union-closed family `F`
with respect to a pivot `x` and a minimal nonempty avoiding row `U = maskOfList u`
of size `k = u.length`.
-/

namespace Frankl

/-- Bitmask with bit `i` set iff `i ∈ u`. -/
def maskOfList : List Nat → Nat
  | [] => 0
  | a :: t => (1 <<< a) ||| maskOfList t

theorem testBit_maskOfList (u : List Nat) (j : Nat) :
    (maskOfList u).testBit j = decide (j ∈ u) := by
  induction u with
  | nil => simp [maskOfList]
  | cons a t ih =>
    simp only [maskOfList, Nat.testBit_or, testBit_one_shift, ih]
    by_cases h1 : a = j
    · subst h1; simp
    · have h2 : j ≠ a := fun h => h1 h.symm
      simp [h1, h2]

/-- Outside key of row `r` with respect to mask `U`: clears bits in `U`, preserves all others. -/
@[inline] def outsideKey (U r : Nat) : Nat := r ^^^ (r &&& U)

theorem testBit_outsideKey (U r j : Nat) :
    (outsideKey U r).testBit j = (r.testBit j && !U.testBit j) := by
  unfold outsideKey
  rw [Nat.testBit_xor, Nat.testBit_and]
  cases r.testBit j <;> cases U.testBit j <;> rfl

theorem outsideKey_or (U r1 r2 : Nat) :
    outsideKey U (r1 ||| r2) = outsideKey U r1 ||| outsideKey U r2 := by
  apply Nat.eq_of_testBit_eq
  intro j
  simp only [Nat.testBit_or, testBit_outsideKey]
  cases r1.testBit j <;> cases r2.testBit j <;> cases U.testBit j <;> rfl

theorem outsideKey_self (U : Nat) : outsideKey U U = 0 := by
  apply Nat.eq_of_testBit_eq
  intro j
  simp [testBit_outsideKey]

theorem outsideKey_zero (U : Nat) : outsideKey U 0 = 0 := by
  apply Nat.eq_of_testBit_eq
  intro j
  simp [testBit_outsideKey]

theorem outsideKey_testBit_of_not_mem (u : List Nat) (r x : Nat) (hx : x ∉ u) :
    (outsideKey (maskOfList u) r).testBit x = r.testBit x := by
  rw [testBit_outsideKey, testBit_maskOfList]
  simp [hx]

/-- Trace of row `r` onto `u` (a `u.length`-bit mask `< 2^(u.length)`). -/
@[inline] def trace (u : List Nat) (r : Nat) : Nat := projectRow u r

theorem trace_or (u : List Nat) (r1 r2 : Nat) :
    trace u (r1 ||| r2) = trace u r1 ||| trace u r2 :=
  projectRow_or u r1 r2

/-- Top mask `(1 <<< k) - 1` has bits `0 .. k-1` set. -/
@[inline] def topMask (k : Nat) : Nat := (1 <<< k) - 1

theorem testBit_topMask (k j : Nat) :
    (topMask k).testBit j = decide (j < k) := by
  unfold topMask
  rw [Nat.shiftLeft_eq, Nat.one_mul, Nat.testBit_two_pow_sub_one]

theorem trace_lt (u : List Nat) (r : Nat) : trace u r < 1 <<< u.length := by
  rw [Nat.shiftLeft_eq, Nat.one_mul]
  apply Nat.lt_pow_two_of_testBit
  intro j hj
  rw [trace, testBit_projectRow]
  have hnot : ¬ (j < u.length) := by omega
  simp [hnot]

theorem trace_maskOfList (u : List Nat) : trace u (maskOfList u) = topMask u.length := by
  apply Nat.eq_of_testBit_eq
  intro j
  rw [trace, testBit_projectRow, testBit_topMask]
  by_cases hj : j < u.length
  · rw [dite_eq_left hj, testBit_maskOfList]
    simp [hj, List.getElem_mem]
  · rw [dite_eq_right hj]
    simp [hj]

theorem trace_zero (u : List Nat) : trace u 0 = 0 := by
  apply Nat.eq_of_testBit_eq
  intro j
  simp [trace, testBit_projectRow]

/-- `(outsideKey (maskOfList u) r, trace u r)` uniquely determines `r`! -/
theorem eq_of_outsideKey_trace (u : List Nat) (r1 r2 : Nat)
    (hout : outsideKey (maskOfList u) r1 = outsideKey (maskOfList u) r2)
    (htr : trace u r1 = trace u r2) : r1 = r2 := by
  apply Nat.eq_of_testBit_eq
  intro j
  by_cases hj : j ∈ u
  · obtain ⟨idx, hidx, rfl⟩ := List.getElem_of_mem hj
    have h := congrArg (fun m => m.testBit idx) htr
    simp only [trace, testBit_projectRow, dite_eq_left hidx] at h
    exact h
  · have h := congrArg (fun m => m.testBit j) hout
    simp only [outsideKey_testBit_of_not_mem u _ j hj] at h
    exact h

/-- If `outsideKey (maskOfList u) r = 0`, then `r` is a subset of `maskOfList u`. -/
theorem and_mask_of_outsideKey_zero (u : List Nat) (r : Nat)
    (h0 : outsideKey (maskOfList u) r = 0) :
    (r &&& maskOfList u) = r := by
  apply Nat.eq_of_testBit_eq
  intro j
  rw [Nat.testBit_and]
  have h := congrArg (fun m => m.testBit j) h0
  rw [testBit_outsideKey, Nat.zero_testBit] at h
  cases hr : r.testBit j <;> cases hu : (maskOfList u).testBit j <;> simp_all

/-- Row weight: 3 if `x ∉ w`, 1 if `x ∈ w`. -/
@[inline] def keyWeight (x w : Nat) : Nat :=
  if w.testBit x then 1 else 3

/-- Fiber bitmask on `0 .. 2^k - 1` of all traces of rows `r ∈ F` with `outsideKey U r = w`. -/
def fiberMask (F : List Nat) (U : Nat) (u : List Nat) (w : Nat) : Nat :=
  (F.filter (fun r => outsideKey U r == w)).foldl (fun acc r => acc ||| (1 <<< trace u r)) 0

theorem testBit_foldl_or (l : List Nat) (f : Nat → Nat) (init s : Nat) :
    (l.foldl (fun acc r => acc ||| (1 <<< f r)) init).testBit s =
    (init.testBit s || l.any (fun r => decide (f r = s))) := by
  induction l generalizing init with
  | nil => simp
  | cons a t ih =>
    simp only [List.foldl_cons, List.any_cons]
    rw [ih]
    rw [Nat.testBit_or, testBit_one_shift]
    cases init.testBit s <;> cases decide (f a = s) <;> simp

theorem testBit_fiberMask (F : List Nat) (U : Nat) (u : List Nat) (w s : Nat) :
    (fiberMask F U u w).testBit s = true ↔
    ∃ r, r ∈ F ∧ outsideKey U r = w ∧ trace u r = s := by
  unfold fiberMask
  rw [testBit_foldl_or]
  simp only [Nat.zero_testBit, Bool.false_or, List.any_eq_true, List.mem_filter,
    beq_iff_eq, decide_eq_true_eq]
  constructor
  · rintro ⟨r, ⟨hr, hw⟩, htr⟩
    exact ⟨r, hr, hw, htr⟩
  · rintro ⟨r, hr, hw, htr⟩
    exact ⟨r, ⟨hr, hw⟩, htr⟩

/-- A `k`-bit fiber mask `m` is union-closed on `0 .. 2^k - 1`. -/
def IsFiberUC (k m : Nat) : Prop :=
  ∀ s1 s2, s1 < 1 <<< k → s2 < 1 <<< k →
    m.testBit s1 = true → m.testBit s2 = true → m.testBit (s1 ||| s2) = true

/-- Every fiber of a union-closed family `F` is union-closed! -/
theorem fiberMask_uc (F : List Nat) (u : List Nat) (huc : UnionClosed F) (w : Nat) :
    IsFiberUC u.length (fiberMask F (maskOfList u) u w) := by
  intro s1 s2 _ _ h1 h2
  rw [testBit_fiberMask] at h1 h2 ⊢
  obtain ⟨r1, hr1, hw1, ht1⟩ := h1
  obtain ⟨r2, hr2, hw2, ht2⟩ := h2
  refine ⟨r1 ||| r2, huc r1 hr1 r2 hr2, ?_, ?_⟩
  · rw [outsideKey_or, hw1, hw2, Nat.or_self]
  · rw [trace_or, ht1, ht2]

/-- Every nonempty fiber contains `topMask k = (1 <<< k) - 1`! -/
theorem fiberMask_hasTop (F : List Nat) (u : List Nat) (huc : UnionClosed F)
    (hU : maskOfList u ∈ F) (w : Nat) (hne : ∃ r, r ∈ F ∧ outsideKey (maskOfList u) r = w) :
    (fiberMask F (maskOfList u) u w).testBit (topMask u.length) = true := by
  obtain ⟨r, hr, hw⟩ := hne
  rw [testBit_fiberMask]
  refine ⟨r ||| maskOfList u, huc r hr (maskOfList u) hU, ?_, ?_⟩
  · rw [outsideKey_or, hw, outsideKey_self, Nat.or_zero]
  · rw [trace_or, trace_maskOfList]
    apply Nat.eq_of_testBit_eq
    intro j
    rw [Nat.testBit_or, testBit_topMask]
    by_cases hj : j < u.length
    · simp [hj]
    · have htr : (trace u r).testBit j = false := by
        rw [trace, testBit_projectRow, dite_eq_right hj]
      simp [hj, htr]

/-- Inter-fiber join monotonicity: `F_{w1} ∨ F_{w2} ⊆ F_{w1 ||| w2}`! -/
theorem fiberMask_join_sub (F : List Nat) (u : List Nat) (huc : UnionClosed F)
    (w1 w2 s1 s2 : Nat)
    (h1 : (fiberMask F (maskOfList u) u w1).testBit s1 = true)
    (h2 : (fiberMask F (maskOfList u) u w2).testBit s2 = true) :
    (fiberMask F (maskOfList u) u (w1 ||| w2)).testBit (s1 ||| s2) = true := by
  rw [testBit_fiberMask] at h1 h2 ⊢
  obtain ⟨r1, hr1, hw1, ht1⟩ := h1
  obtain ⟨r2, hr2, hw2, ht2⟩ := h2
  refine ⟨r1 ||| r2, huc r1 hr1 r2 hr2, ?_, ?_⟩
  · rw [outsideKey_or, hw1, hw2]
  · rw [trace_or, ht1, ht2]

/-- Bottom fiber `w = 0`: if no proper nonempty subset of `U` avoids `x` in `F`,
    then every `s` in `fiberMask 0` is either `0` or `topMask k`! -/
theorem fiberMask_bottom_minimal (F : List Nat) (x : Nat) (u : List Nat)
    (hx : x ∉ u)
    (hmin : ∀ r, r ∈ F → r.testBit x = false → r ≠ 0 →
      (r &&& maskOfList u) = r → r = maskOfList u)
    (s : Nat) (hs : (fiberMask F (maskOfList u) u 0).testBit s = true) :
    s = 0 ∨ s = topMask u.length := by
  rw [testBit_fiberMask] at hs
  obtain ⟨r, hr, hw0, htr⟩ := hs
  by_cases hr0 : r = 0
  · left; rw [← htr, hr0, trace_zero]
  · right
    have hsub := and_mask_of_outsideKey_zero u r hw0
    have hrx : r.testBit x = false := by
      have h := congrArg (fun m => m.testBit x) hw0
      rw [outsideKey_testBit_of_not_mem u r x hx, Nat.zero_testBit] at h
      exact h
    have hreq := hmin r hr hrx hr0 hsub
    rw [← htr, hreq, trace_maskOfList]

/-! ### Exact Fiber Size, Incidence, and Global Counting Identities -/

def countMaskAux (m : Nat) (p : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n + 1 => countMaskAux m p n + if m.testBit n && p n then 1 else 0

def popcountAux (s : Nat) : Nat → Nat
  | 0 => 0
  | i + 1 => popcountAux s i + if s.testBit i then 1 else 0

@[inline] def fiberSize (k m : Nat) : Nat :=
  countMaskAux m (fun _ => true) (1 <<< k)

@[inline] def fiberBitInc (k m i : Nat) : Nat :=
  countMaskAux m (fun s => s.testBit i) (1 <<< k)

def fiberIncAux (k m : Nat) : Nat → Nat
  | 0 => 0
  | i + 1 => fiberIncAux k m i + fiberBitInc k m i

@[inline] def fiberInc (k m : Nat) : Nat :=
  fiberIncAux k m k

def sumBitIncAux (m : Nat) (n : Nat) : Nat → Nat
  | 0 => 0
  | j + 1 => sumBitIncAux m n j + countMaskAux m (fun s => s.testBit j) n

def sumPopAux (j m : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => sumPopAux j m n + if m.testBit n then popcountAux n j else 0

theorem sumPopAux_zero (m n : Nat) : sumPopAux 0 m n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumPopAux, popcountAux, ih]

theorem sumBitIncAux_eq_sumPopAux (m n j : Nat) :
    sumBitIncAux m n j = sumPopAux j m n := by
  induction n generalizing j with
  | zero =>
    induction j with
    | zero => rfl
    | succ j ihj => simp [sumBitIncAux, countMaskAux, sumPopAux, ihj]
  | succ n ihn =>
    induction j with
    | zero =>
      simp [sumBitIncAux, sumPopAux_zero]
    | succ j ihj =>
      have h1 : sumBitIncAux m (n + 1) (j + 1) =
          sumBitIncAux m (n + 1) j + countMaskAux m (fun s => s.testBit j) (n + 1) := rfl
      have h2 : countMaskAux m (fun s => s.testBit j) (n + 1) =
          countMaskAux m (fun s => s.testBit j) n + if m.testBit n && n.testBit j then 1 else 0 := rfl
      have h3 : sumBitIncAux m n (j + 1) =
          sumBitIncAux m n j + countMaskAux m (fun s => s.testBit j) n := rfl
      have h4 : sumPopAux (j + 1) m (n + 1) =
          sumPopAux (j + 1) m n + if m.testBit n then popcountAux n (j + 1) else 0 := rfl
      have h5 : sumPopAux j m (n + 1) =
          sumPopAux j m n + if m.testBit n then popcountAux n j else 0 := rfl
      have h6 : popcountAux n (j + 1) = popcountAux n j + if n.testBit j then 1 else 0 := rfl
      have h7 : sumBitIncAux m n (j + 1) = sumPopAux (j + 1) m n := ihn (j + 1)
      have h8 : sumBitIncAux m n j = sumPopAux j m n := ihn j
      cases hm : m.testBit n <;> cases hb : n.testBit j <;> simp_all <;> omega

theorem fiberIncAux_eq_sumBitIncAux (k m j : Nat) :
    fiberIncAux k m j = sumBitIncAux m (1 <<< k) j := by
  induction j with
  | zero => rfl
  | succ j ih => simp [fiberIncAux, sumBitIncAux, fiberBitInc, ih]

theorem fiberInc_eq_sumPop (k m : Nat) :
    fiberInc k m = sumPopAux k m (1 <<< k) := by
  unfold fiberInc
  rw [fiberIncAux_eq_sumBitIncAux, sumBitIncAux_eq_sumPopAux]

theorem nodup_filter {α : Type} (p : α → Bool) (l : List α) (h : l.Nodup) :
    (l.filter p).Nodup := by
  induction l with
  | nil => simp
  | cons a t ih =>
    rw [List.nodup_cons] at h
    cases hpa : p a
    · simp only [List.filter_cons, hpa, Bool.false_eq_true, ↓reduceIte]
      exact ih h.2
    · simp only [List.filter_cons, hpa, ↓reduceIte, List.nodup_cons]
      exact ⟨fun hm => h.1 (List.mem_filter.mp hm).1, ih h.2⟩

theorem sum_map_zero {α : Type} (l : List α) : (l.map (fun _ => (0 : Nat))).sum = 0 := by
  induction l with
  | nil => rfl
  | cons _ t ih => simp [ih]

theorem filter_false_length {α : Type} (l : List α) : (l.filter (fun _ => false)).length = 0 := by
  induction l with
  | nil => rfl
  | cons _ t ih => simp [ih]

/-- Exact bijection between bits `s < n` in `m` and deduplicated list elements with `f r < n`. -/
theorem countMaskAux_eq_filter_length (l : List Nat) (f : Nat → Nat) (p : Nat → Bool)
    (hnd : l.Nodup)
    (hinj : ∀ a, a ∈ l → ∀ b, b ∈ l → f a = f b → a = b)
    (m : Nat)
    (hm : ∀ s, m.testBit s = true ↔ ∃ r, r ∈ l ∧ f r = s)
    (n : Nat) :
    countMaskAux m p n = (l.filter (fun r => decide (f r < n) && p (f r))).length := by
  induction n with
  | zero =>
    simp [countMaskAux, filter_false_length]
  | succ n ih =>
    simp only [countMaskAux, ih]
    have hsplit : ∀ (xs : List Nat),
        (xs.filter (fun r => decide (f r < n + 1) && p (f r))).length =
        (xs.filter (fun r => decide (f r < n) && p (f r))).length +
        (xs.filter (fun r => decide (f r = n) && p (f r))).length := by
      intro xs
      induction xs with
      | nil => simp
      | cons a t iht =>
        by_cases hlt : f a < n
        · have hlt1 : f a < n + 1 := by omega
          have hne : f a ≠ n := by omega
          cases hp : p (f a) <;> simp [List.filter, hlt, hlt1, hne, hp, iht] <;> omega
        · by_cases heq : f a = n
          · cases hp : p n <;> simp [List.filter, heq, hp, iht] <;> omega
          · have hnot1 : ¬ (f a < n + 1) := by omega
            simp [List.filter, hlt, hnot1, heq, iht]
    rw [hsplit l]
    congr 1
    have huniq : ∀ (xs : List Nat), xs.Nodup →
        (∀ a, a ∈ xs → ∀ b, b ∈ xs → f a = f b → a = b) →
        ∀ (q : Nat → Bool),
        (xs.filter (fun r => decide (f r = n) && q (f r))).length =
        if (∃ r, r ∈ xs ∧ f r = n) ∧ q n = true then 1 else 0 := by
      intro xs hnd' hinj' q
      induction xs with
      | nil => simp
      | cons a t iht =>
        rw [List.nodup_cons] at hnd'
        by_cases hfa : f a = n
        · have hno : ∀ b, b ∈ t → f b ≠ n := by
            intro b hb hfb
            have heq := hinj' a List.mem_cons_self b (List.mem_cons_of_mem a hb) (hfa.trans hfb.symm)
            subst heq
            exact hnd'.1 hb
          have hft : (t.filter (fun r => decide (f r = n) && q (f r))) = [] := by
            rw [List.filter_eq_nil_iff]
            intro b hb
            simp [hno b hb]
          cases hq : q n
          · simp [List.filter, hfa, hq, hft]
          · simp [List.filter, hfa, hq, hft]
        · have hih := iht hnd'.2 (fun x hx y hy hxy =>
            hinj' x (List.mem_cons_of_mem a hx) y (List.mem_cons_of_mem a hy) hxy)
          simp only [List.filter_cons, decide_eq_false hfa, Bool.false_and, Bool.false_eq_true, ↓reduceIte]
          rw [hih]
          congr 1
          apply propext
          constructor
          · rintro ⟨⟨r, hr, hfr⟩, hqn⟩
            exact ⟨⟨r, List.mem_cons_of_mem a hr, hfr⟩, hqn⟩
          · rintro ⟨⟨r, hr, hfr⟩, hqn⟩
            rcases List.mem_cons.mp hr with rfl | hrt
            · exact False.elim (hfa hfr)
            · exact ⟨⟨r, hrt, hfr⟩, hqn⟩
    rw [huniq l hnd hinj p]
    cases hmn : m.testBit n <;> cases hpn : p n
    · simp
    · simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte, and_true]
      have hneg : ¬ (∃ r, r ∈ l ∧ f r = n) := by
        intro hex; have := (hm n).mpr hex; rw [hmn] at this; cases this
      rw [ite_eq_right hneg]
    · simp
    · simp only [Bool.and_self, ↓reduceIte, and_true]
      have hpos : ∃ r, r ∈ l ∧ f r = n := (hm n).mp hmn
      rw [ite_eq_left hpos]

/-- Exact fiber row-count lemma: `fiberSize k (fiberMask w) = |{r ∈ F | outsideKey U r = w}|`. -/
theorem fiberSize_fiberMask (F : List Nat) (u : List Nat) (hnd : F.Nodup) (w : Nat) :
    fiberSize u.length (fiberMask F (maskOfList u) u w) =
    (F.filter (fun r => outsideKey (maskOfList u) r == w)).length := by
  unfold fiberSize
  let sub := F.filter (fun r => outsideKey (maskOfList u) r == w)
  have hsub_nd : sub.Nodup := nodup_filter _ F hnd
  have hsub_inj : ∀ a, a ∈ sub → ∀ b, b ∈ sub → trace u a = trace u b → a = b := by
    intro a ha b hb htr
    simp only [sub, List.mem_filter, beq_iff_eq] at ha hb
    exact eq_of_outsideKey_trace u a b (ha.2.trans hb.2.symm) htr
  have hsub_m : ∀ s, (fiberMask F (maskOfList u) u w).testBit s = true ↔ ∃ r, r ∈ sub ∧ trace u r = s := by
    intro s
    rw [testBit_fiberMask]
    simp only [sub, List.mem_filter, beq_iff_eq]
    constructor
    · rintro ⟨r, hr, hw, htr⟩; exact ⟨r, ⟨hr, hw⟩, htr⟩
    · rintro ⟨r, ⟨hr, hw⟩, htr⟩; exact ⟨r, hr, hw, htr⟩
  rw [countMaskAux_eq_filter_length sub (trace u) (fun _ => true) hsub_nd hsub_inj _ hsub_m]
  have hall : sub.filter (fun r => decide (trace u r < 1 <<< u.length) && true) = sub := by
    rw [List.filter_eq_self]
    intro r _
    simp [trace_lt u r]
  rw [hall]

/-- Exact fiber bit-incidence lemma for `i < u.length`. -/
theorem fiberBitInc_fiberMask (F : List Nat) (u : List Nat) (hnd : F.Nodup)
    (w i : Nat) (hi : i < u.length) :
    fiberBitInc u.length (fiberMask F (maskOfList u) u w) i =
    (F.filter (fun r => outsideKey (maskOfList u) r == w && r.testBit (u[i]'hi))).length := by
  unfold fiberBitInc
  let sub := F.filter (fun r => outsideKey (maskOfList u) r == w)
  have hsub_nd : sub.Nodup := nodup_filter _ F hnd
  have hsub_inj : ∀ a, a ∈ sub → ∀ b, b ∈ sub → trace u a = trace u b → a = b := by
    intro a ha b hb htr
    simp only [sub, List.mem_filter, beq_iff_eq] at ha hb
    exact eq_of_outsideKey_trace u a b (ha.2.trans hb.2.symm) htr
  have hsub_m : ∀ s, (fiberMask F (maskOfList u) u w).testBit s = true ↔ ∃ r, r ∈ sub ∧ trace u r = s := by
    intro s
    rw [testBit_fiberMask]
    simp only [sub, List.mem_filter, beq_iff_eq]
    constructor
    · rintro ⟨r, hr, hw, htr⟩; exact ⟨r, ⟨hr, hw⟩, htr⟩
    · rintro ⟨r, ⟨hr, hw⟩, htr⟩; exact ⟨r, hr, hw, htr⟩
  rw [countMaskAux_eq_filter_length sub (trace u) (fun s => s.testBit i) hsub_nd hsub_inj _ hsub_m]
  have hfilt : sub.filter (fun r => decide (trace u r < 1 <<< u.length) && (trace u r).testBit i) =
      F.filter (fun r => outsideKey (maskOfList u) r == w && r.testBit (u[i]'hi)) := by
    simp only [sub, List.filter_filter]
    apply List.filter_congr
    intro r _
    have hlt := trace_lt u r
    have hbit : (trace u r).testBit i = r.testBit (u[i]'hi) := by
      simp [trace, testBit_projectRow, hi]
    rw [hbit]
    simp [hlt, Bool.and_comm]
  rw [hfilt]

/-- Summing a weighted filter count over a deduplicated list of keys `keys` covering all `g r`. -/
theorem sum_keys_filter_length (F keys : List Nat) (g : Nat → Nat) (wt : Nat → Nat) (p : Nat → Bool)
    (hnd : keys.Nodup) (hcov : ∀ r, r ∈ F → g r ∈ keys) :
    (keys.map (fun w => wt w * (F.filter (fun r => g r == w && p r)).length)).sum =
    (F.map (fun r => if p r then wt (g r) else 0)).sum := by
  induction F with
  | nil =>
    simp [sum_map_zero]
  | cons a t ih =>
    have hcov_t : ∀ r, r ∈ t → g r ∈ keys := fun r hr => hcov r (List.mem_cons_of_mem a hr)
    have ha_in : g a ∈ keys := hcov a List.mem_cons_self
    have hstep : ∀ (ks : List Nat), ks.Nodup →
        (ks.map (fun w => wt w * ((a :: t).filter (fun r => g r == w && p r)).length)).sum =
        (ks.map (fun w => wt w * (t.filter (fun r => g r == w && p r)).length)).sum +
        if g a ∈ ks ∧ p a = true then wt (g a) else 0 := by
      intro ks hks
      induction ks with
      | nil => simp
      | cons k kt ihk =>
        rw [List.nodup_cons] at hks
        have hihk := ihk hks.2
        simp only [List.map_cons, List.sum_cons]
        by_cases hga : g a = k
        · subst hga
          have hnot : g a ∉ kt := hks.1
          have hcond1 : g a ∈ g a :: kt := List.mem_cons_self
          cases hpa : p a
          · simp [List.filter, hpa, hnot] at hihk ⊢
          · simp only [List.filter, beq_self_eq_true, hpa, Bool.and_self, ↓reduceIte,
              List.length_cons, Nat.mul_succ, hnot, false_and, Nat.add_zero] at hihk ⊢
            simp only [hcond1, and_self, ↓reduceIte]
            omega
        · have hbeq : (g a == k) = false := beq_false_of_ne hga
          cases hpa : p a
          · simp [List.filter, hbeq, hpa] at hihk ⊢
          · simp [List.filter, hbeq, hpa, hga] at hihk ⊢
            omega
    rw [hstep keys hnd, ih hcov_t]
    simp only [List.map_cons, List.sum_cons]
    cases hpa : p a
    · simp [ha_in]
    · simp [ha_in]; omega

theorem sum_map_keyWeight_add_two_deg (F : List Nat) (x : Nat) (u : List Nat) (hx : x ∉ u) :
    (F.map (fun r => keyWeight x (outsideKey (maskOfList u) r))).sum + 2 * deg F x = 3 * F.length := by
  unfold deg
  induction F with
  | nil => simp
  | cons r t ih =>
    simp only [List.map_cons, List.sum_cons, List.filter_cons, List.length_cons]
    have hkw : keyWeight x (outsideKey (maskOfList u) r) = if r.testBit x then 1 else 3 := by
      unfold keyWeight; rw [outsideKey_testBit_of_not_mem u r x hx]
    rw [hkw]
    cases r.testBit x <;> simp <;> omega

/-- Global weighted row-count identity: `∑_{w ∈ keys} keyWeight x w * fiberSize k F_w + 2 * deg F x = 3 * N`. -/
theorem sum_weight_fiberSize (F keys : List Nat) (x : Nat) (u : List Nat)
    (hnd : F.Nodup) (hk_nd : keys.Nodup) (hx : x ∉ u)
    (hcov : ∀ r, r ∈ F → outsideKey (maskOfList u) r ∈ keys) :
    (keys.map (fun w => keyWeight x w * fiberSize u.length (fiberMask F (maskOfList u) u w))).sum +
      2 * deg F x = 3 * F.length := by
  have h1 : keys.map (fun w => keyWeight x w * fiberSize u.length (fiberMask F (maskOfList u) u w)) =
      keys.map (fun w => keyWeight x w * (F.filter (fun r => outsideKey (maskOfList u) r == w && true)).length) := by
    apply List.map_congr_left
    intro w _
    rw [fiberSize_fiberMask F u hnd w]
    congr 2
    apply List.filter_congr
    intro r _; simp
  rw [h1, sum_keys_filter_length F keys (outsideKey (maskOfList u)) (keyWeight x) (fun _ => true) hk_nd hcov]
  simp only [↓reduceIte]
  exact sum_map_keyWeight_add_two_deg F x u hx

theorem sum_map_keyWeight_bit (F : List Nat) (x y : Nat) (u : List Nat) (hx : x ∉ u) :
    (F.map (fun r => if r.testBit y then keyWeight x (outsideKey (maskOfList u) r) else 0)).sum =
    weightedScore F x y := by
  unfold weightedScore avoidHit pivotHit
  induction F with
  | nil => simp
  | cons r t ih =>
    simp only [List.map_cons, List.sum_cons, List.filter_cons]
    have hkw : keyWeight x (outsideKey (maskOfList u) r) = if r.testBit x then 1 else 3 := by
      unfold keyWeight; rw [outsideKey_testBit_of_not_mem u r x hx]
    rw [hkw]
    cases r.testBit x <;> cases r.testBit y <;> simp <;> omega

/-- Global weighted bit-incidence identity for `i < u.length`:
    `∑_{w ∈ keys} keyWeight x w * fiberBitInc k F_w i = weightedScore F x (u[i])`. -/
theorem sum_weight_fiberBitInc (F keys : List Nat) (x : Nat) (u : List Nat)
    (hnd : F.Nodup) (hk_nd : keys.Nodup) (hx : x ∉ u)
    (hcov : ∀ r, r ∈ F → outsideKey (maskOfList u) r ∈ keys)
    (i : Nat) (hi : i < u.length) :
    (keys.map (fun w => keyWeight x w * fiberBitInc u.length (fiberMask F (maskOfList u) u w) i)).sum =
    weightedScore F x (u[i]'hi) := by
  have h1 : keys.map (fun w => keyWeight x w * fiberBitInc u.length (fiberMask F (maskOfList u) u w) i) =
      keys.map (fun w => keyWeight x w *
        (F.filter (fun r => outsideKey (maskOfList u) r == w && r.testBit (u[i]'hi))).length) := by
    apply List.map_congr_left
    intro w _
    rw [fiberBitInc_fiberMask F u hnd w i hi]
  rw [h1, sum_keys_filter_length F keys (outsideKey (maskOfList u)) (keyWeight x)
    (fun r => r.testBit (u[i]'hi)) hk_nd hcov]
  exact sum_map_keyWeight_bit F x (u[i]'hi) u hx

/-- Global weighted total-incidence identity:
    `∑_{w ∈ keys} keyWeight x w * fiberInc k F_w = ∑_{i < k} weightedScore F x (u[i])`. -/
theorem sum_weight_fiberIncAux (F keys : List Nat) (x : Nat) (u : List Nat)
    (hnd : F.Nodup) (hk_nd : keys.Nodup) (hx : x ∉ u)
    (hcov : ∀ r, r ∈ F → outsideKey (maskOfList u) r ∈ keys)
    (j : Nat) (hj : j ≤ u.length) :
    (keys.map (fun w => keyWeight x w * fiberIncAux u.length (fiberMask F (maskOfList u) u w) j)).sum =
    ((u.take j).map (fun y => weightedScore F x y)).sum := by
  induction j with
  | zero =>
    simp [fiberIncAux, sum_map_zero]
  | succ j ih =>
    have hj_lt : j < u.length := by omega
    have hsplit_sum : ∀ (ks : List Nat) (f g : Nat → Nat),
        (ks.map (fun w => f w + g w)).sum = (ks.map f).sum + (ks.map g).sum := by
      intro ks f g
      induction ks with
      | nil => simp
      | cons a t iht => simp [iht]; omega
    have hrew : keys.map (fun w => keyWeight x w * fiberIncAux u.length (fiberMask F (maskOfList u) u w) (j + 1)) =
        keys.map (fun w =>
          keyWeight x w * fiberIncAux u.length (fiberMask F (maskOfList u) u w) j +
          keyWeight x w * fiberBitInc u.length (fiberMask F (maskOfList u) u w) j) := by
      apply List.map_congr_left
      intro w _
      simp [fiberIncAux, Nat.mul_add]
    rw [hrew, hsplit_sum, ih (by omega), sum_weight_fiberBitInc F keys x u hnd hk_nd hx hcov j hj_lt]
    rw [List.take_succ_eq_append_getElem hj_lt, List.map_append, List.sum_append]
    simp

theorem sum_weight_fiberInc (F keys : List Nat) (x : Nat) (u : List Nat)
    (hnd : F.Nodup) (hk_nd : keys.Nodup) (hx : x ∉ u)
    (hcov : ∀ r, r ∈ F → outsideKey (maskOfList u) r ∈ keys) :
    (keys.map (fun w => keyWeight x w * fiberInc u.length (fiberMask F (maskOfList u) u w))).sum =
    (u.map (fun y => weightedScore F x y)).sum := by
  unfold fiberInc
  rw [sum_weight_fiberIncAux F keys x u hnd hk_nd hx hcov u.length (Nat.le_refl _)]
  simp

/-- Bottom fiber `w = 0` has `fiberSize ≤ 2` and `fiberInc = k` (for `k ≥ 1`) whenever `U` is minimal! -/
theorem bottom_fiber_bounds (k m : Nat) (hk : 1 ≤ k)
    (htop : m.testBit (topMask k) = true)
    (hmin : ∀ s, m.testBit s = true → s = 0 ∨ s = topMask k) :
    fiberSize k m ≤ 2 ∧ fiberInc k m = k := by
  have htop_lt : topMask k < 1 <<< k := by
    unfold topMask
    have hpos : 0 < 1 <<< k := by
      rw [Nat.shiftLeft_eq, Nat.one_mul]
      exact Nat.two_pow_pos k
    omega
  have htop_ne0 : topMask k ≠ 0 := by
    intro h0
    have hb := congrArg (fun x => x.testBit 0) h0
    rw [testBit_topMask, Nat.zero_testBit] at hb
    have h1 : decide (0 < k) = true := by simp; omega
    rw [h1] at hb; cases hb
  constructor
  · have haux : ∀ n, countMaskAux m (fun _ => true) n ≤
        (if 0 < n then 1 else 0) + (if topMask k < n then 1 else 0) := by
      intro n
      induction n with
      | zero => simp [countMaskAux]
      | succ n ih =>
        simp only [countMaskAux]
        cases hmn : m.testBit n
        · simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte, Nat.add_zero]
          have h1 : (if 0 < n then 1 else 0) ≤ (if 0 < n + 1 then 1 else 0) := by split <;> split <;> omega
          have h2 : (if topMask k < n then 1 else 0) ≤ (if topMask k < n + 1 then 1 else 0) := by split <;> split <;> omega
          omega
        · simp only [Bool.and_self, ↓reduceIte]
          rcases hmin n hmn with rfl | hEq
          · have h1 : ¬ (0 < 0) := by omega
            have h2 : 0 < 1 := by omega
            have h3 : ¬ (topMask k < 0) := by omega
            have h4 : ¬ (topMask k < 1) := by omega
            simp only [h1, h2, h3, h4, ↓reduceIte] at ih ⊢
            omega
          · rw [hEq] at ih ⊢
            have hlt0 : 0 < topMask k := by omega
            have hlt1 : 0 < topMask k + 1 := by omega
            have hnt : ¬ (topMask k < topMask k) := by omega
            have hyt : topMask k < topMask k + 1 := by omega
            simp only [hlt0, hlt1, hnt, hyt, ↓reduceIte] at ih ⊢
            omega
    have h1 := haux (1 <<< k)
    unfold fiberSize
    have h2 : (if 0 < 1 <<< k then 1 else 0) ≤ 1 := by split <;> omega
    have h3 : (if topMask k < 1 <<< k then 1 else 0) ≤ 1 := by split <;> omega
    omega
  · have hbit : ∀ i, i < k → fiberBitInc k m i = 1 := by
      intro i hi
      unfold fiberBitInc
      have haux : ∀ n, countMaskAux m (fun s => s.testBit i) n =
          if topMask k < n then 1 else 0 := by
        intro n
        induction n with
        | zero => simp [countMaskAux]
        | succ n ih =>
          simp only [countMaskAux, ih]
          by_cases heq : n = topMask k
          · subst heq
            have hbi : (topMask k).testBit i = true := by rw [testBit_topMask]; simp [hi]
            simp [htop, hbi]
          · have hnot : (m.testBit n && n.testBit i) = false := by
              cases hmn : m.testBit n
              · rfl
              · rcases hmin n hmn with rfl | hEq
                · simp
                · exact False.elim (heq hEq)
            simp only [hnot, Bool.false_eq_true, ↓reduceIte, Nat.add_zero]
            by_cases hlt : topMask k < n
            · have : topMask k < n + 1 := by omega
              simp [hlt, this]
            · have : ¬ (topMask k < n + 1) := by omega
              simp [hlt, this]
      rw [haux (1 <<< k), ite_eq_left htop_lt]
    have hinc : ∀ j, j ≤ k → fiberIncAux k m j = j := by
      intro j hj
      induction j with
      | zero => rfl
      | succ j ih =>
        simp only [fiberIncAux, ih (by omega), hbit j (by omega)]
    exact hinc k (Nat.le_refl k)

end Frankl
