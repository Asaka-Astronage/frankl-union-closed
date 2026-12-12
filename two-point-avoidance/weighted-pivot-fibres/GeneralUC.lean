/-!
# GeneralUC.lean
Arbitrary finite union-closed set families represented as deduplicated lists of
finite bitmasks (`Nat`), exact original Weighted P2 objective (`D_xy = q_xy + |p_x - p_y|/2`),
and exact Clone-Merging (duplicate-column deduplication) Invariance Theorem.
-/

namespace Frankl

/-- Bit membership of element `i` in finite set `r : Nat`. -/
@[inline] def hasBit (r i : Nat) : Bool := r.testBit i

/-- A finite family `F : List Nat` is union-closed if `r1 ||| r2 ∈ F` for all `r1, r2 ∈ F`. -/
def UnionClosed (F : List Nat) : Prop :=
  ∀ r1, r1 ∈ F → ∀ r2, r2 ∈ F → (r1 ||| r2) ∈ F

/-- Eligibility (τ(F) ≥ 2): no element belongs to all nonempty sets of `F`. -/
def Eligible (F : List Nat) : Prop :=
  ∀ i : Nat, ∃ r, r ∈ F ∧ r ≠ 0 ∧ r.testBit i = false

/-- Degree `d_i`: number of sets in `F` containing element `i`. -/
def deg (F : List Nat) (i : Nat) : Nat :=
  (F.filter (fun r => r.testBit i)).length

/-- Joint absence `N * q_xy`: number of sets in `F` avoiding both `x` and `y`. -/
def jointAbs (F : List Nat) (x y : Nat) : Nat :=
  (F.filter (fun r => !r.testBit x && !r.testBit y)).length

/-- Avoiding hits `l_y`: number of sets in `F` avoiding `x` and containing `y`. -/
def avoidHit (F : List Nat) (x y : Nat) : Nat :=
  (F.filter (fun r => !r.testBit x && r.testBit y)).length

/-- Pivot hits `j_y`: number of sets in `F` containing both `x` and `y`. -/
def pivotHit (F : List Nat) (x y : Nat) : Nat :=
  (F.filter (fun r => r.testBit x && r.testBit y)).length

/-- Weighted partner score `m_y = 3 * l_y + j_y`. -/
def weightedScore (F : List Nat) (x y : Nat) : Nat :=
  3 * avoidHit F x y + pivotHit F x y

/-- Exact integer-scaled original Weighted P2 pair loss:
    `wp2Loss2N F x y = 2 * N * D_xy = 2 * (N * q_xy) + |d_x - d_y|`. -/
def wp2Loss2N (F : List Nat) (x y : Nat) : Nat :=
  2 * jointAbs F x y +
    if deg F x ≥ deg F y then deg F x - deg F y else deg F y - deg F x

/-- Partitioning a list count by a Boolean predicate `p`. -/
theorem length_filter_add_not (l : List α) (p : α → Bool) :
    (l.filter p).length + (l.filter (fun a => !p a)).length = l.length := by
  induction l with
  | nil => simp
  | cons a t ih =>
    cases h : p a <;> simp [List.filter, h] <;> omega

/-- Splitting `deg F y` into `avoidHit F x y + pivotHit F x y`. -/
theorem deg_eq_avoid_add_pivot (F : List Nat) (x y : Nat) :
    avoidHit F x y + pivotHit F x y = deg F y := by
  unfold avoidHit pivotHit deg
  induction F with
  | nil => simp
  | cons r t ih =>
    cases hx : r.testBit x <;> cases hy : r.testBit y <;>
      simp [List.filter, hx, hy] <;> omega

/-- Splitting non-pivot rows `N - d_x` into `jointAbs F x y + avoidHit F x y`. -/
theorem jointAbs_add_avoidHit_add_deg (F : List Nat) (x y : Nat) :
    jointAbs F x y + avoidHit F x y + deg F x = F.length := by
  unfold jointAbs avoidHit deg
  induction F with
  | nil => simp
  | cons r t ih =>
    cases hx : r.testBit x <;> cases hy : r.testBit y <;>
      simp [List.filter, hx, hy] <;> omega

/-- **Exact Original Weighted P2 Identity**:
    Whenever `x` has frequency at least `y` (`deg F x ≥ deg F y`),
    `2 * N * D_xy + b + (3 * l_y + j_y) = 2 * N`. -/
theorem wp2Loss_identity (F : List Nat) (x y : Nat) (hmax : deg F x ≥ deg F y) :
    wp2Loss2N F x y + deg F x + weightedScore F x y = 2 * F.length := by
  unfold wp2Loss2N weightedScore
  have h1 := deg_eq_avoid_add_pivot F x y
  have h2 := jointAbs_add_avoidHit_add_deg F x y
  simp [hmax]
  omega

/-- **Exact Equivalence between Original `D_xy ≥ 1/3` and `3 * (b + m_y) ≤ 4 * N`**:
    Since `D_xy = wp2Loss2N F x y / (2 * N)`, `D_xy ≥ 1/3` is `3 * wp2Loss2N F x y ≥ 2 * N`. -/
theorem wp2_ge_third_iff (F : List Nat) (x y : Nat) (hmax : deg F x ≥ deg F y) :
    3 * wp2Loss2N F x y ≥ 2 * F.length ↔
    3 * (deg F x + weightedScore F x y) ≤ 4 * F.length := by
  have hid := wp2Loss_identity F x y hmax
  omega

/-! ### Exact Clone-Merging (Duplicate-Column Deduplication) Invariance -/

/-- Two elements `i, j` are clones in `F` if they have identical incidence columns. -/
def Clones (F : List Nat) (i j : Nat) : Prop :=
  ∀ r, r ∈ F → r.testBit i = r.testBit j

/-- A family `F` is clone-free on coordinates `< n` if distinct coordinates have distinct columns. -/
def CloneFree (F : List Nat) (n : Nat) : Prop :=
  ∀ i j, i < n → j < n → Clones F i j → i = j

theorem testBit_one_shift (s k : Nat) :
    (1 <<< s).testBit k = decide (s = k) := by
  rw [Nat.shiftLeft_eq, Nat.one_mul, Nat.testBit_two_pow]

/-- Project a single set `r : Nat` onto a list of representative coordinates `reps`,
    placing `r.testBit (reps[idx])` at bit position `idx`. -/
def projectRowAux : List Nat → Nat → Nat → Nat
  | [], _, _ => 0
  | c :: cs, idx, r =>
    (if r.testBit c then (1 <<< idx) else 0) ||| projectRowAux cs (idx + 1) r

def projectRow (reps : List Nat) (r : Nat) : Nat :=
  projectRowAux reps 0 r

theorem testBit_projectRowAux (reps : List Nat) (start r k : Nat) :
    (projectRowAux reps start r).testBit k =
    if h : start ≤ k ∧ k - start < reps.length then
      r.testBit (reps[k - start]'(h.2))
    else false := by
  induction reps generalizing start with
  | nil =>
    simp [projectRowAux]
  | cons c cs ih =>
    simp only [projectRowAux, Nat.testBit_or]
    rw [ih (start + 1)]
    by_cases h1 : k = start
    · subst h1
      have hnot : ¬ (k + 1 ≤ k ∧ k - (k + 1) < cs.length) := by omega
      have hge : k ≤ k ∧ k - k < (c :: cs).length := by simp
      rw [dite_eq_right hnot, dite_eq_left hge]
      simp only [Bool.or_false, Nat.sub_self, List.getElem_cons_zero]
      cases hc : r.testBit c
      · simp
      · simp only [↓reduceIte]; rw [testBit_one_shift]; simp
    · have hbit : (if r.testBit c then 1 <<< start else 0).testBit k = false := by
        cases r.testBit c
        · simp
        · simp only [↓reduceIte]; rw [testBit_one_shift]
          have hne : start ≠ k := fun h => h1 h.symm
          simp [hne]
      rw [hbit, Bool.false_or]
      by_cases hlt : k < start
      · have hnot1 : ¬ (start + 1 ≤ k ∧ k - (start + 1) < cs.length) := by omega
        have hnot2 : ¬ (start ≤ k ∧ k - start < (c :: cs).length) := by omega
        rw [dite_eq_right hnot1, dite_eq_right hnot2]
      · have hgt : start + 1 ≤ k := by omega
        have hlen : k - (start + 1) < cs.length ↔ k - start < (c :: cs).length := by
          simp; omega
        by_cases hbound : k - (start + 1) < cs.length
        · have hcond1 : start + 1 ≤ k ∧ k - (start + 1) < cs.length := ⟨hgt, hbound⟩
          have hcond2 : start ≤ k ∧ k - start < (c :: cs).length := ⟨by omega, hlen.mp hbound⟩
          rw [dite_eq_left hcond1, dite_eq_left hcond2]
          have hidx : k - start = (k - (start + 1)) + 1 := by omega
          simp [hidx]
        · have hnot1 : ¬ (start + 1 ≤ k ∧ k - (start + 1) < cs.length) := fun h => hbound h.2
          have hnot2 : ¬ (start ≤ k ∧ k - start < (c :: cs).length) := fun h => hbound (hlen.mpr h.2)
          rw [dite_eq_right hnot1, dite_eq_right hnot2]

theorem testBit_projectRow (reps : List Nat) (r k : Nat) :
    (projectRow reps r).testBit k =
    if h : k < reps.length then r.testBit (reps[k]'h) else false := by
  unfold projectRow
  rw [testBit_projectRowAux]
  simp

theorem projectRow_or (reps : List Nat) (r1 r2 : Nat) :
    projectRow reps (r1 ||| r2) = projectRow reps r1 ||| projectRow reps r2 := by
  apply Nat.eq_of_testBit_eq
  intro k
  simp [Nat.testBit_or, testBit_projectRow]
  split <;> simp

/-- Column-merged family obtained by projecting every row onto `reps`. -/
def projectFamily (F : List Nat) (reps : List Nat) : List Nat :=
  F.map (projectRow reps)

/-- Coverage hypothesis: every active bit of every row in `F` has a clone in `reps`. -/
def CoversClones (F : List Nat) (reps : List Nat) : Prop :=
  ∀ i : Nat, (∃ r, r ∈ F ∧ r.testBit i = true) → ∃ c, c ∈ reps ∧ Clones F i c

theorem projectRow_eq_zero_iff (F : List Nat) (reps : List Nat)
    (hcov : CoversClones F reps) (r : Nat) (hr : r ∈ F) :
    projectRow reps r = 0 ↔ r = 0 := by
  constructor
  · intro hz
    apply Nat.eq_of_testBit_eq
    intro i
    simp only [Nat.zero_testBit]
    cases hb : r.testBit i
    · rfl
    · obtain ⟨c, hcmem, hcl⟩ := hcov i ⟨r, hr, hb⟩
      obtain ⟨k, hk, rfl⟩ := List.getElem_of_mem hcmem
      have h0 : (projectRow reps r).testBit k = false := by rw [hz]; simp
      rw [testBit_projectRow] at h0
      simp only [hk, ↓reduceDIte] at h0
      have heq := hcl r hr
      rw [hb] at heq
      rw [← heq] at h0
      cases h0
  · intro hr0
    subst hr0
    apply Nat.eq_of_testBit_eq
    intro k
    simp [testBit_projectRow]

theorem projectRow_inj_on_F (F : List Nat) (reps : List Nat)
    (hcov : CoversClones F reps) (r1 r2 : Nat) (hr1 : r1 ∈ F) (hr2 : r2 ∈ F)
    (heq : projectRow reps r1 = projectRow reps r2) : r1 = r2 := by
  apply Nat.eq_of_testBit_eq
  intro i
  cases hb1 : r1.testBit i
  · cases hb2 : r2.testBit i
    · rfl
    · obtain ⟨c, hcmem, hcl⟩ := hcov i ⟨r2, hr2, hb2⟩
      obtain ⟨k, hk, rfl⟩ := List.getElem_of_mem hcmem
      have hbit := congrArg (fun m => m.testBit k) heq
      simp only [testBit_projectRow, hk, ↓reduceDIte] at hbit
      rw [← hcl r1 hr1, ← hcl r2 hr2, hb1, hb2] at hbit
      cases hbit
  · obtain ⟨c, hcmem, hcl⟩ := hcov i ⟨r1, hr1, hb1⟩
    obtain ⟨k, hk, rfl⟩ := List.getElem_of_mem hcmem
    have hbit := congrArg (fun m => m.testBit k) heq
    simp only [testBit_projectRow, hk, ↓reduceDIte] at hbit
    rw [← hcl r1 hr1, ← hcl r2 hr2, hb1] at hbit
    exact hbit

theorem nodup_map_of_inj_on {α β : Type} (f : α → β) (l : List α)
    (hnd : l.Nodup) (hinj : ∀ a, a ∈ l → ∀ b, b ∈ l → f a = f b → a = b) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a t ih =>
    rw [List.nodup_cons] at hnd
    simp only [List.map_cons, List.nodup_cons]
    constructor
    · intro hmem
      rw [List.mem_map] at hmem
      obtain ⟨b, hb, hfab⟩ := hmem
      have heq := hinj b (List.mem_cons_of_mem a hb) a List.mem_cons_self hfab
      subst heq
      exact hnd.1 hb
    · apply ih hnd.2
      intro x hx y hy hxy
      exact hinj x (List.mem_cons_of_mem a hx) y (List.mem_cons_of_mem a hy) hxy

theorem projectFamily_length (F reps : List Nat) :
    (projectFamily F reps).length = F.length := by
  simp [projectFamily]

theorem projectFamily_nodup (F reps : List Nat) (hnd : F.Nodup) (hcov : CoversClones F reps) :
    (projectFamily F reps).Nodup := by
  unfold projectFamily
  exact nodup_map_of_inj_on (projectRow reps) F hnd
    (fun r1 hr1 r2 hr2 h => projectRow_inj_on_F F reps hcov r1 r2 hr1 hr2 h)

theorem projectFamily_unionClosed (F reps : List Nat) (huc : UnionClosed F) :
    UnionClosed (projectFamily F reps) := by
  intro a ha b hb
  unfold projectFamily at ha hb ⊢
  rw [List.mem_map] at ha hb ⊢
  obtain ⟨r1, hr1, rfl⟩ := ha
  obtain ⟨r2, hr2, rfl⟩ := hb
  refine ⟨r1 ||| r2, huc r1 hr1 r2 hr2, ?_⟩
  exact projectRow_or reps r1 r2

/-- Filter length invariance under `projectFamily` for any predicate depending on projected bits. -/
theorem filter_length_map (l : List α) (f : α → β) (p : β → Bool) :
    ((l.map f).filter p).length = (l.filter (fun a => p (f a))).length := by
  induction l with
  | nil => simp
  | cons a t ih =>
    cases h : p (f a) <;> simp [List.filter, h, ih]

theorem projectFamily_deg (F reps : List Nat) (k : Nat) (hk : k < reps.length) :
    deg (projectFamily F reps) k = deg F (reps[k]'hk) := by
  unfold deg projectFamily
  rw [filter_length_map]
  congr 1
  apply List.filter_congr
  intro r _
  simp [testBit_projectRow, hk]

theorem projectFamily_jointAbs (F reps : List Nat) (kx ky : Nat)
    (hkx : kx < reps.length) (hky : ky < reps.length) :
    jointAbs (projectFamily F reps) kx ky = jointAbs F (reps[kx]'hkx) (reps[ky]'hky) := by
  unfold jointAbs projectFamily
  rw [filter_length_map]
  congr 1
  apply List.filter_congr
  intro r _
  simp [testBit_projectRow, hkx, hky]

theorem projectFamily_avoidHit (F reps : List Nat) (kx ky : Nat)
    (hkx : kx < reps.length) (hky : ky < reps.length) :
    avoidHit (projectFamily F reps) kx ky = avoidHit F (reps[kx]'hkx) (reps[ky]'hky) := by
  unfold avoidHit projectFamily
  rw [filter_length_map]
  congr 1
  apply List.filter_congr
  intro r _
  simp [testBit_projectRow, hkx, hky]

theorem projectFamily_pivotHit (F reps : List Nat) (kx ky : Nat)
    (hkx : kx < reps.length) (hky : ky < reps.length) :
    pivotHit (projectFamily F reps) kx ky = pivotHit F (reps[kx]'hkx) (reps[ky]'hky) := by
  unfold pivotHit projectFamily
  rw [filter_length_map]
  congr 1
  apply List.filter_congr
  intro r _
  simp [testBit_projectRow, hkx, hky]

theorem projectFamily_weightedScore (F reps : List Nat) (kx ky : Nat)
    (hkx : kx < reps.length) (hky : ky < reps.length) :
    weightedScore (projectFamily F reps) kx ky =
    weightedScore F (reps[kx]'hkx) (reps[ky]'hky) := by
  unfold weightedScore
  rw [projectFamily_avoidHit, projectFamily_pivotHit]

theorem projectFamily_wp2Loss2N (F reps : List Nat) (kx ky : Nat)
    (hkx : kx < reps.length) (hky : ky < reps.length) :
    wp2Loss2N (projectFamily F reps) kx ky =
    wp2Loss2N F (reps[kx]'hkx) (reps[ky]'hky) := by
  unfold wp2Loss2N
  rw [projectFamily_jointAbs, projectFamily_deg, projectFamily_deg]

theorem projectFamily_eligible (F reps : List Nat)
    (hcov : CoversClones F reps) (helig : Eligible F) (hne : ∃ r, r ∈ F ∧ r ≠ 0) :
    Eligible (projectFamily F reps) := by
  intro k
  by_cases hk : k < reps.length
  · obtain ⟨r, hr, hr0, hbit⟩ := helig (reps[k]'hk)
    refine ⟨projectRow reps r, List.mem_map.mpr ⟨r, hr, rfl⟩, ?_, ?_⟩
    · intro hproj0
      exact hr0 ((projectRow_eq_zero_iff F reps hcov r hr).mp hproj0)
    · simp [testBit_projectRow, hk, hbit]
  · obtain ⟨r, hr, hr0⟩ := hne
    refine ⟨projectRow reps r, List.mem_map.mpr ⟨r, hr, rfl⟩, ?_, ?_⟩
    · intro hproj0
      exact hr0 ((projectRow_eq_zero_iff F reps hcov r hr).mp hproj0)
    · simp [testBit_projectRow, hk]

/-- Pairwise non-clone representatives yield a strictly clone-free projected family! -/
theorem projectFamily_cloneFree (F reps : List Nat)
    (hpair : ∀ i j (hi : i < reps.length) (hj : j < reps.length),
      Clones F (reps[i]'hi) (reps[j]'hj) → i = j) :
    CloneFree (projectFamily F reps) reps.length := by
  intro i j hi hj hcl
  apply hpair i j hi hj
  intro r hr
  have h := hcl (projectRow reps r) (List.mem_map.mpr ⟨r, hr, rfl⟩)
  simp only [testBit_projectRow, hi, hj, ↓reduceDIte] at h
  exact h

end Frankl
