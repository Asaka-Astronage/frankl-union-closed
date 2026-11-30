import Mathlib

namespace FranklClassification

-- All finite grounds occur as Fin n. An ambient point outside the support is ignored.
abbrev Family (n : ℕ) := Finset (Finset (Fin n))

def UnionClosed {n : ℕ} (F : Family n) : Prop :=
  ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F

def support {n : ℕ} (F : Family n) : Finset (Fin n) := F.biUnion id

-- The column itself names the twin class. This requires no choice of representatives.
def column {n : ℕ} (F : Family n) (x : Fin n) : Family n :=
  F.filter (fun A => x ∈ A)

def blocks {n : ℕ} (F : Family n) := (support F).image (column F)

def compress {n : ℕ} (F : Family n) (A : Finset (Fin n)) := A.image (column F)

def Frankl : Prop :=
  ∀ (n : ℕ) (F : Family n), UnionClosed F → (support F).Nonempty →
    ∃ x ∈ support F, F.card ≤ 2 * (column F x).card

def Classification : Prop :=
  ∀ (n : ℕ) (F : Family n), F.Nonempty → UnionClosed F →
    (∀ x ∈ support F, 2 * (column F x).card ≤ F.card) →
    F.image (compress F) = (blocks F).powerset

private theorem mem_compress_iff {n : ℕ} {F : Family n} {A : Finset (Fin n)}
    (hA : A ∈ F) (x : Fin n) : column F x ∈ compress F A ↔ x ∈ A := by
  constructor
  · intro h
    obtain ⟨y, hy, he⟩ := Finset.mem_image.mp h
    have hm : A ∈ column F y := Finset.mem_filter.mpr ⟨hA, hy⟩
    rw [he] at hm
    exact (Finset.mem_filter.mp hm).2
  · intro hx
    exact Finset.mem_image_of_mem _ hx

private theorem compress_inj {n : ℕ} (F : Family n) :
    Set.InjOn (compress F) (↑F : Set (Finset (Fin n))) := by
  intro A hA B hB he
  ext x
  rw [← mem_compress_iff hA x, ← mem_compress_iff hB x, he]

theorem frankl_of_classification (hc : Classification) : Frankl := by
  intro n F hu hs
  classical
  by_contra! h
  obtain ⟨x, hx⟩ := hs
  have hn : F.Nonempty := by
    obtain ⟨A, hA, -⟩ := Finset.mem_biUnion.mp hx
    exact ⟨A, hA⟩
  have hfull := hc n F hn hu (fun z hz => (h z hz).le)
  let b := column F x
  let Q := blocks F
  have hb : b ∈ Q := Finset.mem_image_of_mem _ hx
  have hall : F.card = 2 ^ Q.card := by
    rw [← Finset.card_image_of_injOn (compress_inj F), hfull, Finset.card_powerset]
  have heq : (column F x).image (fun A => (compress F A).erase b) =
      (Q.erase b).powerset := by
    ext S
    constructor
    · intro hm
      obtain ⟨A, hA, rfl⟩ := Finset.mem_image.mp hm
      apply Finset.mem_powerset.mpr
      have hAF := (Finset.mem_filter.mp hA).1
      have hAQ : compress F A ⊆ Q := by
        apply Finset.mem_powerset.mp
        rw [← hfull]
        exact Finset.mem_image_of_mem _ hAF
      exact Finset.erase_subset_erase _ hAQ
    · intro hm
      have hsub := Finset.mem_powerset.mp hm
      have hSb : b ∉ S := fun hh => Finset.notMem_erase _ _ (hsub hh)
      have hI : insert b S ∈ Q.powerset := Finset.mem_powerset.mpr
        (Finset.insert_subset hb (hsub.trans (Finset.erase_subset _ _)))
      rw [← hfull] at hI
      obtain ⟨A, hAF, hAS⟩ := Finset.mem_image.mp hI
      have hxA : x ∈ A := (mem_compress_iff hAF x).mp (by
        change b ∈ compress F A
        rw [hAS]
        exact Finset.mem_insert_self _ _)
      exact Finset.mem_image.mpr ⟨A, Finset.mem_filter.mpr ⟨hAF, hxA⟩, by
        rw [hAS, Finset.erase_insert hSb]⟩
  have hle := Finset.card_image_le (s := column F x)
    (f := fun A => (compress F A).erase b)
  rw [heq, Finset.card_powerset] at hle
  have hsize : (Q.erase b).card + 1 = Q.card := Finset.card_erase_add_one hb
  rw [← hsize, pow_succ] at hall
  have hxlt := h x hx
  omega

/-! ### From marginal and pair counts to the compressed powerset

In the fiber through `x`, remove all points whose column equals the column of
`x`. The removal is injective on this fiber. An empty row after removal gives
a row that maps to the singleton block of `x`.
-/

private theorem active_iff {n} {F : Family n} {x : Fin n} :
    x ∈ support F ↔ ∃ A ∈ F, x ∈ A := Finset.mem_biUnion

private theorem empty_row (fc : Frankl) {n} {F : Family n} (hne : F.Nonempty)
    (hu : UnionClosed F) (half : ∀ x ∈ support F, 2 * (column F x).card ≤ F.card) :
    ∅ ∈ F := by
  classical
  by_contra hab
  let G := insert ∅ F
  have hs : support G = support F := by ext x; simp [G, support]
  have hg : UnionClosed G := by
    intro A hA B hB
    rcases Finset.mem_insert.mp hA with rfl | hA
    · simpa using hB
    rcases Finset.mem_insert.mp hB with rfl | hB
    · simpa [G] using (Finset.mem_insert_of_mem hA : A ∈ insert ∅ F)
    exact Finset.mem_insert_of_mem (hu _ hA _ hB)
  obtain ⟨A, ha⟩ := hne
  obtain ⟨x, hx⟩ := Finset.ne_empty_iff_nonempty.mp (show A ≠ ∅ by rintro rfl; exact hab ha)
  obtain ⟨z, hz, h⟩ := fc _ G hg (hs ▸ ⟨x, active_iff.mpr ⟨A, ha, hx⟩⟩)
  have e : column G z = column F z := by
    ext B
    by_cases he : B = ∅ <;> simp [column, G, he]
  rw [e, show G.card = F.card + 1 from Finset.card_insert_of_notMem hab] at h
  exact (by have := half z (hs ▸ hz); omega : False)

private def FairLaw : Prop := ∀ {n} (F : Family n), UnionClosed F →
  (∀ x ∈ support F, 2 * (column F x).card ≤ F.card) →
  ∀ x ∈ support F, 2 * (column F x).card = F.card

private def PairLaw : Prop := ∀ {n} (F : Family n), UnionClosed F →
  (∀ x ∈ support F, 2 * (column F x).card ≤ F.card) →
  ∀ x ∈ support F, ∀ y ∈ support F, F.card ≤ 4 * (column (column F x) y).card

private theorem classification_from_laws (fc : Frankl) (fair : FairLaw) (pair : PairLaw) :
    Classification := by
  classical
  intro n F hne hu half
  let Q := F.image (compress F)
  have hzero : ∅ ∈ Q := by
    simpa [Q, compress] using Finset.mem_image_of_mem (compress F) (empty_row fc hne hu half)
  have hunion : ∀ A ∈ Q, ∀ B ∈ Q, A ∪ B ∈ Q := by
    rintro _ hA _ hB
    obtain ⟨A, ha, rfl⟩ := Finset.mem_image.mp hA
    obtain ⟨B, hb, rfl⟩ := Finset.mem_image.mp hB
    simpa [Q, compress, Finset.image_union] using Finset.mem_image_of_mem (compress F) (hu _ ha _ hb)
  have hsingle : ∀ x ∈ support F, {column F x} ∈ Q := by
    intro x hx
    let P := column F x
    let A := F.filter (fun R => x ∉ R)
    let T := (support F).filter (fun y => column F y = column F x)
    let B := P.image (fun R => R \ T)
    have psub {R} (hr : R ∈ P) : T ⊆ R := by
      intro y hy
      have he := (Finset.mem_filter.mp hy).2
      have hmem : R ∈ column F y := he ▸ hr
      exact (Finset.mem_filter.mp hmem).2
    have pinj : Set.InjOn (fun R => R \ T) (↑P : Set _) := by
      intro R hr S hs e
      have a := Finset.sdiff_union_of_subset (psub hr)
      have b := Finset.sdiff_union_of_subset (psub hs)
      exact a.symm.trans ((congrArg (· ∪ T) e).trans b)
    have psz : 2 * P.card = F.card := fair F hu half x hx
    have split : P.card + A.card = F.card := Finset.card_filter_add_card_filter_not _
    have hA : UnionClosed A := by
      intro R hr S hs
      simp only [A, Finset.mem_filter] at *
      exact ⟨hu _ hr.1 _ hs.1, by simp [hr.2, hs.2]⟩
    have atot (y : Fin n) : (column P y).card + (column A y).card = (column F y).card := by
      simpa [P, A, column, Finset.filter_filter, and_comm, and_left_comm, and_assoc]
        using Finset.card_filter_add_card_filter_not (s := column F y) (fun R => x ∈ R)
    have asup {y} (hy : y ∈ support A) : y ∈ support F := by
      obtain ⟨R, hr, h⟩ := active_iff.mp hy
      exact active_iff.mpr ⟨R, (Finset.mem_filter.mp hr).1, h⟩
    have ahalf : ∀ y ∈ support A, 2 * (column A y).card ≤ A.card := by
      intro y hy
      have := pair F hu half x hx y (asup hy)
      have := half y (asup hy)
      have := atot y
      change F.card ≤ 4 * (column P y).card at ‹F.card ≤ 4 * _›
      omega
    have hB : UnionClosed B := by
      intro R hr S hs
      obtain ⟨R, hpR, rfl⟩ := Finset.mem_image.mp hr
      obtain ⟨S, hpS, rfl⟩ := Finset.mem_image.mp hs
      have H : R ∪ S ∈ P := Finset.mem_filter.mpr
        ⟨hu _ (Finset.mem_filter.mp hpR).1 _ (Finset.mem_filter.mp hpS).1,
          Finset.mem_union_left _ (Finset.mem_filter.mp hpR).2⟩
      simpa [B, Finset.union_sdiff_distrib] using Finset.mem_image_of_mem (fun R => R \ T) H
    have bhalf : ∀ y ∈ support B, 2 * (column B y).card ≤ B.card := by
      intro y hy
      obtain ⟨_, hr, hym⟩ := active_iff.mp hy
      obtain ⟨R, hpR, rfl⟩ := Finset.mem_image.mp hr
      obtain ⟨hyR, hyn⟩ := Finset.mem_sdiff.mp hym
      have hyF : y ∈ support F := active_iff.mpr ⟨R, (Finset.mem_filter.mp hpR).1, hyR⟩
      have hyA : y ∈ support A := by
        by_contra h
        have sub : column F y ⊆ P := by
          intro S hs
          obtain ⟨hS, hyS⟩ := Finset.mem_filter.mp hs
          by_cases hxs : x ∈ S
          · exact Finset.mem_filter.mpr ⟨hS, hxs⟩
          exact (h (active_iff.mpr ⟨S, Finset.mem_filter.mpr ⟨hS, hxs⟩, hyS⟩)).elim
        have := fair F hu half y hyF
        exact hyn (Finset.mem_filter.mpr ⟨hyF, Finset.eq_of_subset_of_card_le sub (by change P.card ≤ _; omega)⟩)
      have cy : column B y = (column P y).image (fun R => R \ T) := by
        ext S
        simp only [column, B, Finset.mem_filter, Finset.mem_image]
        constructor
        · rintro ⟨⟨U, hu', rfl⟩, hy'⟩
          exact ⟨U, ⟨hu', (Finset.mem_sdiff.mp hy').1⟩, rfl⟩
        · rintro ⟨U, ⟨hu', hy'⟩, rfl⟩
          exact ⟨⟨U, hu', rfl⟩, Finset.mem_sdiff.mpr ⟨hy', hyn⟩⟩
      rw [cy, show B.card = P.card from Finset.card_image_of_injOn pinj]
      have := Finset.card_image_le (s := column P y) (f := fun R => R \ T)
      have := fair A hA ahalf y hyA
      have := atot y
      have := half y hyF
      omega
    obtain ⟨R, hr, hxr⟩ := active_iff.mp hx
    have bne : B.Nonempty := ⟨_, Finset.mem_image_of_mem _ (show R ∈ P from
      Finset.mem_filter.mpr ⟨hr, hxr⟩)⟩
    obtain ⟨S, hs, he⟩ := Finset.mem_image.mp (empty_row fc bne hB bhalf)
    refine Finset.mem_image.mpr ⟨S, (Finset.mem_filter.mp hs).1, ?_⟩
    ext b
    constructor
    · intro hb
      obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hb
      exact Finset.mem_singleton.mpr (Finset.mem_filter.mp ((Finset.sdiff_eq_empty_iff_subset.mp he) hy)).2
    · rintro hb
      rw [Finset.mem_singleton.mp hb]
      exact (mem_compress_iff (Finset.mem_filter.mp hs).1 x).2 (Finset.mem_filter.mp hs).2
  ext S
  constructor
  · intro h
    obtain ⟨R, hr, rfl⟩ := Finset.mem_image.mp h
    apply Finset.mem_powerset.mpr
    exact Finset.image_mono _ (show R ⊆ support F from fun y hy => active_iff.mpr ⟨R, hr, hy⟩)
  · intro h
    have sub := Finset.mem_powerset.mp h
    clear h
    change S ∈ Q
    induction S using Finset.induction_on with
    | empty => exact hzero
    | @insert b S hb ih =>
      obtain ⟨x, hx, he⟩ := Finset.mem_image.mp (sub (Finset.mem_insert_self b S))
      have H := hunion _ (hsingle x hx) S (ih (by exact Finset.Subset.trans (Finset.subset_insert _ _) sub))
      simpa [he] using H


/-! ### Amplifying a strict frequency gap on a finite table -/

-- A finite table of distinct Boolean rows can be used directly as an input to FC.
private theorem table_frankl (fc : Frankl) {R E : Type} [Fintype E]
    (H : Finset R) (bit : R → E → Prop) [∀ r, DecidablePred (bit r)]
    [∀ e, DecidablePred (fun r => bit r e)]
    (sep : ∀ a ∈ H, ∀ b ∈ H, (∀ e, bit a e ↔ bit b e) → a = b)
    (join : ∀ a ∈ H, ∀ b ∈ H, ∃ c ∈ H, ∀ e, bit c e ↔ bit a e ∨ bit b e)
    (active : ∃ r ∈ H, ∃ e, bit r e) :
    ∃ e, H.card ≤ 2 * (H.filter (fun r => bit r e)).card := by
  classical
  let f := Fintype.equivFin E
  let row (r : R) := Finset.univ.filter (fun i => bit r (f.symm i))
  let G := H.image row
  have inj : Set.InjOn row (↑H : Set _) := by
    intro a ha b hb he
    apply sep _ ha _ hb
    intro e
    simpa [row] using Finset.ext_iff.mp he (f e)
  have closed : UnionClosed G := by
    intro A ha B hb
    obtain ⟨a, ha', rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨b, hb', rfl⟩ := Finset.mem_image.mp hb
    obtain ⟨c, hc, he⟩ := join _ ha' _ hb'
    refine Finset.mem_image.mpr ⟨c, hc, ?_⟩
    ext i
    simp [row, he]
  obtain ⟨r, hr, e, hy⟩ := active
  have hsup : f e ∈ support G := active_iff.mpr
    ⟨row r, Finset.mem_image_of_mem _ hr, by simpa [row] using hy⟩
  obtain ⟨i, _, hi⟩ := fc _ G closed ⟨_, hsup⟩
  refine ⟨f.symm i, ?_⟩
  have hcol : column G i = (H.filter (fun r => bit r (f.symm i))).image row := by
    ext A
    simp [column, G, row]
    aesop
  rw [hcol, show G.card = H.card from Finset.card_image_of_injOn inj,
    Finset.card_image_of_injOn (inj.mono (Finset.filter_subset _ _))] at hi
  exact hi

private theorem box_filter_card {I R : Type} [Fintype I] [DecidableEq I]
    (p : I → Finset R) (i : I) (test : R → Prop) [DecidablePred test] :
    ((Fintype.piFinset p).filter (fun v => test (v i))).card =
      ((p i).filter test).card * ∏ j ∈ Finset.univ.erase i, (p j).card := by
  classical
  let q := Function.update p i ((p i).filter test)
  have he : (Fintype.piFinset p).filter (fun v => test (v i)) = Fintype.piFinset q := by
    ext v
    simp only [Finset.mem_filter, Fintype.mem_piFinset]
    constructor
    · rintro ⟨h, h'⟩ j
      by_cases hj : j = i
      · simpa [q, hj] using And.intro (h i) h'
      · simpa [q, hj] using h j
    · intro h
      have hi := h i
      simp [q] at hi
      refine ⟨fun j => ?_, hi.2⟩
      by_cases hj : j = i
      · simpa [hj] using hi.1
      · simpa [q, hj] using h j
  rw [he, Fintype.card_piFinset, ← Finset.mul_prod_erase _ _ (Finset.mem_univ i)]
  simp only [q, Function.update_self]
  congr 1
  apply Finset.prod_congr rfl
  intro j hj
  rw [Function.update_of_ne (Finset.ne_of_mem_erase hj)]

private theorem power_gap {b D : ℕ} (h : b < D) (C : ℕ) :
    ∃ k : ℕ, C * b ^ (k+1) < D ^ k := by
  by_cases hb : b = 0
  · exact ⟨0, by simp [hb]⟩
  have hb' : (0 : ℚ) < b := by exact_mod_cast (Nat.pos_of_ne_zero hb)
  have hratio : (1 : ℚ) < D / b := (one_lt_div hb').mpr (by exact_mod_cast h)
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt ((C : ℚ) * b) hratio
  rw [div_pow, lt_div_iff₀ (pow_pos hb' k)] at hk
  refine ⟨k, ?_⟩
  exact_mod_cast (by simpa [pow_succ, mul_assoc, mul_left_comm, mul_comm] using hk :
    (C : ℚ) * (b : ℚ) ^ (k+1) < D ^ k)

open scoped Classical

private abbrev Multi (I : Type) := {s : Finset I // 2 ≤ s.card}
private abbrev Tag (I : Type) := I ⊕ Multi I

private def tagSet {I : Type} : Tag I → Finset I
  | .inl i => {i}
  | .inr s => s.val

private theorem tagSet_nonempty {I} (a : Tag I) : (tagSet a).Nonempty := by
  cases a with
  | inl i => exact Finset.singleton_nonempty _
  | inr s => exact Finset.card_pos.mp (by have := s.prop; change 0 < s.val.card; omega)

private theorem exists_tag {I} {s : Finset I} (hs : s.Nonempty) :
    ∃ a : Tag I, tagSet a = s := by
  by_cases h : 2 ≤ s.card
  · exact ⟨.inr ⟨s, h⟩, rfl⟩
  have := Finset.card_pos.mpr hs
  obtain ⟨i, rfl⟩ := Finset.card_eq_one.mp (by omega : s.card = 1)
  exact ⟨.inl i, rfl⟩

private theorem tag_inj {I} : Function.Injective (@tagSet I) := by
  intro a b he
  cases a with
  | inl i =>
    cases b with
    | inl j => simpa [tagSet] using he
    | inr s => have := s.prop; change {i} = s.val at he; simp [← he] at this
  | inr s =>
    cases b with
    | inr t => exact congrArg Sum.inr (Subtype.ext he)
    | inl j => have := s.prop; change s.val = {j} at he; simp [he] at this

-- P may be any family of boxes closed under the indicated unions.  Exact descriptions
-- of the mixed joins are unnecessary.
private theorem tagged_product (fc : Frankl) {I R E : Type} [Fintype I] [DecidableEq I] [Fintype E]
    [SemilatticeSup R] (P : Finset I → Finset R) (bit : R → E → Prop)
    (sep : ∀ r s, (∀ e, bit r e ↔ bit s e) → r = s)
    (bor : ∀ r s e, bit (r ⊔ s) e ↔ bit r e ∨ bit s e)
    (closed : ∀ S T, ∀ r ∈ P S, ∀ s ∈ P T, r ⊔ s ∈ P (S ∪ T))
    (N3 : 3 ≤ Fintype.card I) {D : ℕ} (dpos : 0 < D)
    (single : ∀ i, (P {i}).card = D)
    (mixed : ∀ s : Multi I, (P s.val).card < D)
    (margin : ∀ e, 2 * ∑ i : I, ((P {i}).filter (fun r => bit r e)).card <
      Fintype.card I * D) : False := by
  classical
  obtain ⟨k, gap⟩ := power_gap (show D - 1 < D by omega) (2 * Fintype.card (Multi I))
  let K := Fin (k+1)
  let box (a : Tag I) := Fintype.piFinset (fun _ : K => P (tagSet a))
  let H := Finset.univ.sigma box
  let obs (r : (a : Tag I) × (K → R)) : I ⊕ (K × E) → Prop
    | .inl i => i ∈ tagSet r.1
    | .inr (j,e) => bit (r.2 j) e
  have Hsep : ∀ a ∈ H, ∀ b ∈ H, (∀ e, obs a e ↔ obs b e) → a = b := by
    rintro ⟨a,u⟩ _ ⟨b,v⟩ _ h
    have he : a = b := tag_inj (Finset.ext (fun i => h (.inl i)))
    subst b
    have hv : u = v := funext (fun j => sep _ _ (fun e => h (.inr (j,e))))
    rw [hv]
  have Hjoin : ∀ a ∈ H, ∀ b ∈ H, ∃ c ∈ H, ∀ e, obs c e ↔ obs a e ∨ obs b e := by
    rintro ⟨a,u⟩ hu ⟨b,v⟩ hv
    obtain ⟨c, hc⟩ := exists_tag ((tagSet_nonempty a).mono (Finset.subset_union_left (s₂ := tagSet b)))
    refine ⟨⟨c, fun j => u j ⊔ v j⟩, Finset.mem_sigma.mpr ⟨Finset.mem_univ _, ?_⟩, ?_⟩
    · apply Fintype.mem_piFinset.mpr
      intro j
      rw [hc]
      exact closed _ _ _ (Fintype.mem_piFinset.mp (Finset.mem_sigma.mp hu).2 j) _
        (Fintype.mem_piFinset.mp (Finset.mem_sigma.mp hv).2 j)
    · rintro (i | ⟨j,e⟩)
      · simp [obs, hc]
      · exact bor _ _ _
  obtain ⟨i⟩ := Fintype.card_pos_iff.mp (by omega : 0 < Fintype.card I)
  obtain ⟨r, hr⟩ := Finset.card_pos.mp ((single i).symm ▸ dpos)
  have act : ∃ r ∈ H, ∃ e, obs r e := by
    refine ⟨⟨.inl i, fun _ => r⟩, Finset.mem_sigma.mpr ⟨Finset.mem_univ _, ?_⟩,
      .inl i, Finset.mem_singleton_self _⟩
    exact Fintype.mem_piFinset.mpr (fun _ => hr)
  obtain ⟨e, abundant⟩ := table_frankl fc H obs Hsep Hjoin act
  let hits (a : Tag I) := ((box a).filter (fun v => obs ⟨a,v⟩ e)).card
  have hits_eq : (H.filter (fun r => obs r e)).card =
      (∑ j : I, hits (.inl j)) + ∑ s : Multi I, hits (.inr s) := by
    simp only [H, Finset.filter_sigma, Finset.card_sigma, Fintype.sum_sum_type, hits]
  have mixed_bound : (∑ s : Multi I, hits (.inr s)) ≤
      Fintype.card (Multi I) * (D - 1) ^ (k+1) := by
    calc
      _ ≤ ∑ _s : Multi I, (D - 1) ^ (k+1) := by
        apply Finset.sum_le_sum
        intro s _
        refine (Finset.card_filter_le _ _).trans ?_
        change (Fintype.piFinset (fun _ : Fin (k+1) => P s.val)).card ≤ _
        rw [Fintype.card_piFinset_const]
        exact Nat.pow_le_pow_left (by have := mixed s; omega) _
      _ = _ := by simp
  have total : Fintype.card I * D ^ (k+1) ≤ H.card := by
    simp only [H, Finset.card_sigma, Fintype.sum_sum_type]
    have h (j : I) : (box (.inl j)).card = D ^ (k+1) := by
      simp [box, tagSet, K, single]
    simp [h]
  have single_bound : 2 * (∑ j : I, hits (.inl j)) + D ^ k ≤
      Fintype.card I * D ^ (k+1) := by
    cases e with
    | inl i =>
      have h (j : I) : hits (.inl j) = if j = i then D ^ (k+1) else 0 := by
        by_cases he : j = i
        · simp [hits, obs, tagSet, box, K, single, he]
        · simp [hits, obs, tagSet, box, K, he, Ne.symm he]
      simp only [h, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
      rw [pow_succ]
      nlinarith [Nat.mul_le_mul_right (D ^ k * D) N3, Nat.mul_le_mul_left (D ^ k) dpos]
    | inr p =>
      obtain ⟨j,y⟩ := p
      have h (i : I) : hits (.inl i) =
          ((P {i}).filter (fun r => bit r y)).card * D ^ k := by
        change ((Fintype.piFinset (fun _ : K => P {i})).filter (fun v => bit (v j) y)).card = _
        rw [box_filter_card (fun _ : K => P {i}) j (fun r => bit r y)]
        simp [single, K]
      simp only [h, ← Finset.sum_mul, pow_succ]
      have hh := Nat.mul_le_mul_right (D ^ k) (margin y)
      nlinarith
  rw [hits_eq] at abundant
  rw [mul_assoc] at gap
  omega

/-! ### Sampling two positions in a permutation and comparing products -/

-- L is the number of completions after specifying two distinct letters.
private theorem permutation_counts {I : Type} [Fintype I] [DecidableEq I] {i j : I} (hne : i ≠ j) :
    ∃ L : ℕ, 0 < L ∧ ∀ A : Finset I,
      (Finset.univ.filter (fun p : Equiv.Perm I => p i ∈ A)).card =
        A.card * (Fintype.card I - 1) * L ∧
      (Finset.univ.filter (fun p : Equiv.Perm I => p i ∈ A ∧ p j ∈ A)).card =
        A.card * (A.card - 1) * L := by
  classical
  let fiber (a b : I) := Finset.univ.filter (fun p : Equiv.Perm I => p i = a ∧ p j = b)
  let L := (fiber i j).card
  refine ⟨L, Finset.card_pos.mpr ⟨1, by simp [fiber]⟩, ?_⟩
  have hf {a b : I} (hab : a ≠ b) : (fiber a b).card = L := by
    obtain ⟨g, hg, hg'⟩ := MulAction.is_two_pretransitive_iff.mp
      (Equiv.Perm.isMultiplyPretransitive I 2) hab hne
    change g a = i at hg
    change g b = j at hg'
    apply Finset.card_equiv (Equiv.mulLeft g)
    intro p
    simp [fiber, Equiv.Perm.mul_apply, ← hg, ← hg']
  have row (a : I) (B : Finset I) (ha : a ∈ B) :
      (Finset.univ.filter (fun p : Equiv.Perm I => p i = a ∧ p j ∈ B)).card =
        (B.card - 1) * L := by
    have H := Finset.sum_card_fiberwise_eq_card_filter
      (Finset.univ.filter (fun p : Equiv.Perm I => p i = a)) (B.erase a)
      (fun p => p j)
    have f (b) : ((Finset.univ.filter (fun p : Equiv.Perm I => p i = a)).filter
        (fun p => p j = b)) = fiber a b := by ext p; simp [fiber]
    have g : ((Finset.univ.filter (fun p : Equiv.Perm I => p i = a)).filter
        (fun p => p j ∈ B.erase a)) =
        Finset.univ.filter (fun p : Equiv.Perm I => p i = a ∧ p j ∈ B) := by
      ext p
      have ne := p.injective.ne hne
      simp; grind
    rw [← H.trans (congrArg Finset.card g)]
    simp only [f]
    rw [Finset.sum_const_nat (m := L) (by
      intro b hb
      exact hf (Ne.symm (Finset.ne_of_mem_erase hb))), Finset.card_erase_of_mem ha]
  intro A
  have many (B : Finset I) (sub : A ⊆ B) :
      (Finset.univ.filter (fun p : Equiv.Perm I => p i ∈ A ∧ p j ∈ B)).card =
        A.card * (B.card - 1) * L := by
    have H := Finset.sum_card_fiberwise_eq_card_filter
      (Finset.univ.filter (fun p : Equiv.Perm I => p j ∈ B)) A (fun p => p i)
    simp only [Finset.filter_filter] at H
    rw [Finset.filter_congr (p := fun p : Equiv.Perm I => p i ∈ A ∧ p j ∈ B)
      (fun _ _ => and_comm), ← H, mul_assoc]
    apply Finset.sum_const_nat
    intro a ha
    simpa [and_comm] using row a B (sub ha)
  exact ⟨by simpa using many Finset.univ (Finset.subset_univ _), many A (Finset.Subset.refl _)⟩

private noncomputable def density {n} (F : Family n) (x : Fin n) : ℚ :=
  (column F x).card / (F.card : ℚ)

-- Each permutation is a coordinate of the product. Q is an upper bound on
-- a mixed join on one coordinate and is exact for a singleton label.
private theorem permutation_product (fc : Frankl) {I : Type} [Fintype I] [DecidableEq I] {n}
    (Q : Finset I → Family n)
    (closed : ∀ S T, ∀ A ∈ Q S, ∀ B ∈ Q T, A ∪ B ∈ Q (S ∪ T))
    (N3 : 3 ≤ Fintype.card I)
    (pos : ∀ i, 0 < (Q {i}).card)
    (margin : ∀ x, 2 * ∑ i : I, density (Q {i}) x < Fintype.card I)
    (mixed : ∀ S : Multi I, ∃ i : I,
      (∏ p : Equiv.Perm I, (Q (S.val.image p)).card) <
        ∏ p : Equiv.Perm I, (Q {p i}).card) : False := by
  classical
  let P (S : Finset I) := Fintype.piFinset (fun p : Equiv.Perm I => Q (S.image p))
  let size (i : I) := ∏ p : Equiv.Perm I, (Q {p i}).card
  obtain ⟨i₀⟩ := Fintype.card_pos_iff.mp (by omega : 0 < Fintype.card I)
  have same (i : I) : size i = size i₀ := by
    simpa [size, Equiv.Perm.mul_apply] using
      Equiv.prod_comp (Equiv.mulRight (Equiv.swap i₀ i)) (fun p : Equiv.Perm I => (Q {p i₀}).card)
  have hsize (i : I) : (P {i}).card = size i₀ := by simpa [P, size] using same i
  have hpos : 0 < size i₀ := Finset.prod_pos (fun p _ => pos (p i₀))
  refine tagged_product fc P (fun r (e : Equiv.Perm I × Fin n) => e.2 ∈ r e.1)
    (fun r s h => funext (fun p => Finset.ext (fun x => h (p,x)))) (fun _ _ _ => Finset.mem_union)
    ?_ N3 hpos hsize ?_ ?_
  · intro S T r hr s hs
    apply Fintype.mem_piFinset.mpr
    intro p
    rw [Finset.image_union]
    exact closed _ _ _ (Fintype.mem_piFinset.mp hr p) _ (Fintype.mem_piFinset.mp hs p)
  · intro S
    obtain ⟨i, hi⟩ := mixed S
    simpa only [P, Fintype.card_piFinset, ← same i, size] using hi
  · rintro ⟨p,x⟩
    let d (i : I) := (Q {p i}).card
    let rest (i : I) := ∏ q ∈ Finset.univ.erase p, (Q {q i}).card
    have fac (i : I) : rest i * d i = size i₀ :=
      (Finset.prod_erase_mul _ (fun q : Equiv.Perm I => (Q {q i}).card) (Finset.mem_univ p)).trans (same i)
    have count (i : I) :
        (((P {i}).filter (fun r => x ∈ r p)).card : ℚ) = density (Q {p i}) x * size i₀ := by
      have eq := box_filter_card (fun q : Equiv.Perm I => Q {q i}) p (fun R => x ∈ R)
      simp only [P, Finset.image_singleton]
      rw [eq, ← fac i]
      change (((column (Q {p i}) x).card * rest i : ℕ) : ℚ) = _
      push_cast
      dsimp [density, d]
      field_simp [Nat.ne_of_gt (pos (p i))]
    have hm := mul_lt_mul_of_pos_right (margin x) (show (0 : ℚ) < size i₀ by exact_mod_cast hpos)
    rw [← Equiv.sum_comp p (fun i => density (Q {i}) x)] at hm
    suffices H : 2 * (∑ i : I, ((P {i}).filter (fun r => x ∈ r p)).card) < Fintype.card I * size i₀ by
      convert H using 2
      congr 1
      funext i
      apply congrArg Finset.card
      ext r
      simp
    exact_mod_cast (by
      push_cast
      simp_rw [count]
      simpa [← Finset.sum_mul, mul_assoc] using hm :
      (2 : ℚ) * ↑(∑ i : I, ((P {i}).filter (fun r => x ∈ r p)).card) <
        (Fintype.card I : ℚ) * size i₀)

private theorem prod_flag {C : Type} [Fintype C] (A : Finset C) (v : ℚ) :
    (∏ c : C, if c ∈ A then v else 1) = v ^ A.card := by
  simp

-- Z counts blanks in the single row, H its large factors, G the large factors
-- in a mixed row. Each group of u lost large factors pays for one blank.
private theorem smaller_box {C : Type} [Fintype C] (a b : C → ℕ) (Z H G : Finset C)
    {l h u : ℕ} (hl : 0 < l) (hh : l < h)
    (hu : (l : ℚ) < ((h : ℚ) / l) ^ u) (hz : 0 < Z.card)
    (single : ∀ c, a c * (if c ∈ Z then l else 1) = if c ∈ H then h else l)
    (mixed : ∀ c, b c ≤ if c ∈ G then h else l)
    (gap : G.card + u * Z.card ≤ H.card) :
    (∏ c, b c) < ∏ c, a c := by
  let r : ℚ := h / (l : ℚ)
  have lpos : (0 : ℚ) < l := by exact_mod_cast hl
  have rone : 1 < r := (one_lt_div lpos).mpr (by exact_mod_cast hh)
  have flags (B : Finset C) :
      (∏ c : C, ((if c ∈ B then h else l : ℕ) : ℚ)) = r ^ B.card * (l : ℚ) ^ Fintype.card C := by
    calc
      _ = ∏ c : C, (if c ∈ B then r else 1) * (l : ℚ) := by
        apply Finset.prod_congr rfl
        intro c _
        by_cases hB : c ∈ B <;> simp [hB, r, ne_of_gt lpos]
      _ = _ := by rw [Finset.prod_mul_distrib, prod_flag]; simp
  have hs : (∏ c, (a c : ℚ)) * (l : ℚ) ^ Z.card =
      r ^ H.card * (l : ℚ) ^ Fintype.card C := by
    rw [← prod_flag Z, ← Finset.prod_mul_distrib, ← flags]
    apply Finset.prod_congr rfl
    intro c _
    have e := congrArg (Nat.cast : ℕ → ℚ) (single c)
    push_cast at e
    simpa using e
  have hm : (∏ c, (b c : ℚ)) ≤ r ^ G.card * (l : ℚ) ^ Fintype.card C := by
    rw [← flags]
    exact_mod_cast (Finset.prod_le_prod (s := Finset.univ) (fun c _ => mixed c))
  have gain : r ^ G.card * (l : ℚ) ^ Z.card < r ^ H.card := calc
    _ < r ^ G.card * (r ^ u) ^ Z.card := by
      apply mul_lt_mul_of_pos_left _ (pow_pos (by linarith) _)
      exact pow_lt_pow_left₀ hu lpos.le (Nat.ne_of_gt hz)
    _ = r ^ (G.card + u * Z.card) := by rw [pow_add, pow_mul]
    _ ≤ _ := pow_le_pow_right₀ rone.le gap
  have result : (∏ c, (b c : ℚ)) < ∏ c, (a c : ℚ) := by
    apply lt_of_mul_lt_mul_right (a := (l : ℚ) ^ Z.card) _ (by positivity)
    rw [hs]
    calc
      _ ≤ (r ^ G.card * (l : ℚ) ^ Fintype.card C) * (l : ℚ) ^ Z.card :=
        mul_le_mul_of_nonneg_right hm (by positivity)
      _ = (r ^ G.card * (l : ℚ) ^ Z.card) * (l : ℚ) ^ Fintype.card C := by ring
      _ < _ := mul_lt_mul_of_pos_right gain (pow_pos lpos _)
  exact_mod_cast result

/-! ### Fibers indexed by a join-preserving pattern

A letter is a labeled copy of a row, or the unique blank. For any set of
letters containing a nonblank, `bin` allows all rows with the joined pattern.
-/

private abbrev Letter {n} (F : Family n) (t : ℕ) := Option (Fin t × ↥F)

private noncomputable def fiberOf {n} {V : Type} (F : Family n) (g : Finset (Fin n) → V) (v : V) : Family n :=
  F.filter (fun A => g A = v)

private def letterValue {n} {V : Type} [Bot V] {F : Family n} {t : ℕ}
    (g : Finset (Fin n) → V) : Letter F t → V
  | none => ⊥
  | some (_, A) => g A.val

private noncomputable def bin {n} {V : Type} [SemilatticeSup V] [OrderBot V] (F : Family n)
    (g : Finset (Fin n) → V) {t : ℕ} (S : Finset (Letter F t)) : Family n :=
  if S ⊆ {none} then {∅} else fiberOf F g (S.sup (letterValue g))

private theorem bin_none {n V} [SemilatticeSup V] [OrderBot V] {F : Family n}
    (g : Finset (Fin n) → V) (t : ℕ) : bin F g ({none} : Finset (Letter F t)) = {∅} := by
  simp [bin]

private theorem bin_some {n V} [SemilatticeSup V] [OrderBot V] {F : Family n}
    (g : Finset (Fin n) → V) {t : ℕ} (x : Fin t × ↥F) :
    bin F g {some x} = fiberOf F g (g x.2.val) := by simp [bin, letterValue]

private theorem bin_closed {n V} [SemilatticeSup V] [OrderBot V] {F : Family n}
    (g : Finset (Fin n) → V) (gb : g ∅ = ⊥) (gu : ∀ a b, g (a ∪ b) = g a ⊔ g b)
    (hu : UnionClosed F) (he : ∅ ∈ F) {t : ℕ} (S T : Finset (Letter F t)) :
    ∀ A ∈ bin F g S, ∀ B ∈ bin F g T, A ∪ B ∈ bin F g (S ∪ T) := by
  have val {s : Finset (Letter F t)} (h : s ⊆ {none}) : s.sup (letterValue g) = ⊥ := by
    apply bot_unique
    apply Finset.sup_le
    intro i hi
    rw [Finset.mem_singleton.mp (h hi)]
    exact le_rfl
  have prop {s : Finset (Letter F t)} {A} (h : A ∈ bin F g s) :
      A ∈ F ∧ g A = s.sup (letterValue g) := by
    by_cases hs : s ⊆ {none}
    · simp [bin, hs] at h
      subst A
      exact ⟨he, gb.trans (val hs).symm⟩
    · simpa [bin, hs, fiberOf] using h
  intro A hA B hB
  by_cases hs : S ∪ T ⊆ {none}
  · have hS := Finset.subset_union_left.trans hs
    have hT := Finset.subset_union_right.trans hs
    simp [bin, hS] at hA
    simp [bin, hT] at hB
    simp [bin, hs, hA, hB]
  · obtain ⟨ha, h₁⟩ := prop hA
    obtain ⟨hb, h₂⟩ := prop hB
    simp [bin, hs, fiberOf, hu _ ha _ hb, gu, h₁, h₂, Finset.sup_union]

private theorem fiber_density_sum {n V} (F : Family n) (g : Finset (Fin n) → V) (x : Fin n) :
    (∑ A ∈ F, density (fiberOf F g (g A)) x) = (column F x).card := by
  let T := F.image g
  have row (v) (hv : v ∈ T) : 0 < (fiberOf F g v).card := by
    obtain ⟨A, hA, e⟩ := Finset.mem_image.mp hv
    exact Finset.card_pos.mpr ⟨A, Finset.mem_filter.mpr ⟨hA,e⟩⟩
  rw [← Finset.sum_fiberwise_of_maps_to (g := g) (t := T)
    (fun A hA => Finset.mem_image_of_mem g hA)]
  have fiber_sum (v) (hv : v ∈ T) :
      (∑ A ∈ F.filter (fun A => g A = v), density (fiberOf F g (g A)) x) =
        ((column F x).filter (fun A => g A = v)).card := by
    calc
      _ = ∑ _A ∈ fiberOf F g v, density (fiberOf F g v) x :=
        Finset.sum_congr rfl (fun A hA => by rw [(Finset.mem_filter.mp hA).2])
      _ = ((column (fiberOf F g v) x).card : ℚ) := by
        simp only [Finset.sum_const, nsmul_eq_mul, density]
        field_simp [ne_of_gt (row v hv)]
      _ = _ := by simp [column, fiberOf, Finset.filter_filter, and_comm]
  rw [Finset.sum_congr rfl fiber_sum, ← Nat.cast_sum]
  congr 1
  exact (Finset.card_eq_sum_card_fiberwise (fun A hA =>
    Finset.mem_image_of_mem g (Finset.mem_filter.mp hA).1)).symm

private theorem bin_margin {n V} [SemilatticeSup V] [OrderBot V] (F : Family n)
    (g : Finset (Fin n) → V) (t : ℕ)
    (half : ∀ x ∈ support F, 2 * (column F x).card ≤ F.card) (x : Fin n) :
    2 * (∑ i : Letter F t, density (bin F g {i}) x) < Fintype.card (Letter F t) := by
  have h : 2 * (column F x).card ≤ F.card := by
    by_cases hx : x ∈ support F
    · exact half x hx
    · have H : column F x = ∅ := Finset.eq_empty_iff_forall_notMem.mpr (fun A hA =>
        hx (active_iff.mpr ⟨A, (Finset.mem_filter.mp hA).1, (Finset.mem_filter.mp hA).2⟩))
      simp [H]
  have sm : (∑ A : ↥F, density (fiberOf F g (g A.val)) x) = (column F x).card := by
    exact (Finset.sum_attach F (fun A => density (fiberOf F g (g A)) x)).trans (fiber_density_sum F g x)
  rw [Fintype.sum_option, Fintype.sum_prod_type]
  simp only [bin_none, bin_some, sm, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  have hzero : density ({∅} : Family n) x = 0 := by simp [density, column]
  simp [hzero, Letter, Fintype.card_option, Fintype.card_prod]
  have H : (2 : ℚ) * (column F x).card ≤ F.card := by exact_mod_cast h
  nlinarith [mul_le_mul_of_nonneg_left H (show (0 : ℚ) ≤ t by positivity)]

private def marked {n} {F : Family n} {t} (p : Finset (Fin n) → Prop) (blank : Prop) :
    Letter F t → Prop
  | none => blank
  | some (_, A) => p A.val

private theorem letter_count {n} (F : Family n) (t : ℕ) (p : Finset (Fin n) → Prop)
    (blank : Prop) :
    (Finset.univ.filter (marked (F := F) (t := t) p blank)).card =
        (if blank then 1 else 0) + t * (F.filter p).card := by
  have sm : (∑ A : ↥F, if p A.val then 1 else 0) = (F.filter p).card := by
    calc
      _ = ∑ A ∈ F, if p A then 1 else 0 := Finset.sum_attach _ _
      _ = _ := by simp
  rw [Finset.card_eq_sum_ones, Finset.sum_filter, Fintype.sum_option, Fintype.sum_prod_type]
  simp only [marked]
  congr 1
  calc
    _ = ∑ _k : Fin t, (F.filter p).card := Finset.sum_congr rfl (fun _ _ => sm)
    _ = _ := by simp

private theorem bin_multi {n V} [SemilatticeSup V] [OrderBot V] (F : Family n)
    (g : Finset (Fin n) → V) {t : ℕ} (S : Multi (Letter F t)) (p : Equiv.Perm (Letter F t)) :
    bin F g (S.val.image p) = fiberOf F g ((S.val.image p).sup (letterValue g)) := by
  have hn : ¬ S.val.image p ⊆ {none} := by
    intro sub
    have := Finset.card_le_card sub
    rw [Finset.card_image_of_injective _ p.injective, Finset.card_singleton] at this
    have := S.prop
    omega
  simp [bin, hn]

-- The q avoidance events cover the large output patterns. Each event is
-- downward closed, so it must hold at both sampled inputs when it holds at
-- the output. If each event contains m original rows, the strict inequality
-- q*m² < big*M gives the surplus of large single factors after repetition.
private theorem pattern_obstruction (fc : Frankl) {V J : Type} [Fintype J]
    [SemilatticeSup V] [OrderBot V] {d : ℕ} (F : Family d)
    (g : Finset (Fin d) → V) (gb : g ∅ = ⊥) (gu : ∀ a b, g (a ∪ b) = g a ⊔ g b)
    (hne : F.Nonempty) (closed : UnionClosed F)
    (half : ∀ x ∈ support F, 2 * (column F x).card ≤ F.card)
    (large : V → Prop) (avoid : J → V → Prop)
    (cover : ∀ v, large v → ∃ j, avoid j v)
    (antitone : ∀ j a b, a ≤ b → avoid j b → avoid j a)
    {l h m : ℕ} (hl : 0 < l) (hh : l < h)
    (sz : ∀ v, (fiberOf F g v).card = if large v then h else l)
    (sizes : ∀ j, (F.filter (fun A => avoid j (g A))).card = m)
    (strict : Fintype.card J * m * m < (F.filter (fun A => large (g A))).card * F.card) :
    False := by
  classical
  let q := Fintype.card J
  let M := F.card
  let big := (F.filter (fun A => large (g A))).card
  have Mpos : 0 < M := Finset.card_pos.mpr hne
  have hlq : (0 : ℚ) < l := by exact_mod_cast hl
  obtain ⟨u, hu⟩ := pow_unbounded_of_one_lt (l : ℚ)
    ((one_lt_div hlq).mpr (show (l : ℚ) < h by exact_mod_cast hh))
  let t := q * m + u * M + 3
  let I := Letter F t
  have N : Fintype.card I = t * M + 1 := by simp [I, Letter, M, Fintype.card_option]
  have Nt : Fintype.card I - 1 = t * M := by omega
  have tpos : 3 ≤ t := by dsimp [t]; omega
  have N3 : 3 ≤ Fintype.card I := by rw [N]; nlinarith
  have arithmetic : q * (1+t*m) * (t*m) + u*(t*M) ≤ (t*big)*(t*M) := by
    have h : q * m * m + 1 ≤ big * M := strict
    have h' := Nat.mul_le_mul_left t h
    have h'' : q * m + u * M ≤ t := by dsimp [t]; omega
    have bound : q * (1+t*m) * m + u*M ≤ t*big*M := by nlinarith
    nlinarith [Nat.mul_le_mul_left t bound]
  refine permutation_product (I := I) fc (bin F g)
    (bin_closed g gb gu closed (empty_row fc hne closed half)) N3 ?_ (bin_margin F g t half) ?_
  · intro i
    cases i with
    | none => rw [bin_none g t]; simp
    | some x =>
      rw [bin_some]
      exact Finset.card_pos.mpr ⟨x.2.val, Finset.mem_filter.mpr ⟨x.2.prop,rfl⟩⟩
  · intro S
    obtain ⟨i, hi, j, hj, hneij⟩ := Finset.one_lt_card.mp S.prop
    obtain ⟨L, Lpos, counts⟩ := permutation_counts hneij
    let Z₀ : Finset I := {none}
    let H₀ : Finset I := Finset.univ.filter (marked (fun A => large (g A)) False)
    let A₀ (k : J) : Finset I := Finset.univ.filter (marked (fun A => avoid k (g A)) True)
    let Z := Finset.univ.filter (fun p : Equiv.Perm I => p i ∈ Z₀)
    let H := Finset.univ.filter (fun p : Equiv.Perm I => p i ∈ H₀)
    let G := Finset.univ.filter (fun p : Equiv.Perm I =>
      large ((S.val.image p).sup (letterValue g)))
    let A₂ (k : J) := Finset.univ.filter (fun p : Equiv.Perm I => p i ∈ A₀ k ∧ p j ∈ A₀ k)
    have Zcard : Z.card = t*M*L := by
      calc
        _ = Z₀.card * (Fintype.card I - 1) * L := (counts Z₀).1
        _ = _ := by rw [Nt, show Z₀.card = 1 from Finset.card_singleton _, one_mul]
    have H₀card : H₀.card = t*big := by
      exact (letter_count F t (fun A => large (g A)) False).trans (by simp [big])
    have Hcard : H.card = t*big*(t*M)*L := by
      exact ((counts H₀).1).trans (by rw [H₀card, Nt])
    have A₀card (k : J) : (A₀ k).card = 1+t*m := by
      simpa [A₀, sizes] using letter_count F t (fun A => avoid k (g A)) True
    have A₂card (k : J) : (A₂ k).card = (1+t*m)*(t*m)*L := by
      exact ((counts (A₀ k)).2).trans (by rw [A₀card]; simp)
    have down (k : J) (z : I) : avoid k (letterValue g z) → z ∈ A₀ k := by
      cases z <;> simp [A₀, marked, letterValue]
    have sub : G ⊆ Finset.univ.biUnion A₂ := by
      intro p hp
      obtain ⟨k, hk⟩ := cover _ (Finset.mem_filter.mp hp).2
      have mem (a : I) (ha : a ∈ S.val) : p a ∈ A₀ k := down k _ (antitone k _ _
        (Finset.le_sup (f := letterValue g) (Finset.mem_image_of_mem p ha)) hk)
      exact Finset.mem_biUnion.mpr ⟨k, Finset.mem_univ _, Finset.mem_filter.mpr
        ⟨Finset.mem_univ _, mem _ hi, mem _ hj⟩⟩
    have Gcard : G.card ≤ q*((1+t*m)*(t*m)*L) := by
      exact ((Finset.card_le_card sub).trans Finset.card_biUnion_le).trans_eq (by simp [A₂card, q])
    refine ⟨i, smaller_box (fun p : Equiv.Perm I => (bin F g {p i}).card)
      (fun p : Equiv.Perm I => (bin F g (S.val.image p)).card) Z H G hl hh hu
      (Zcard ▸ Nat.mul_pos (Nat.mul_pos (by omega) Mpos) Lpos) ?_ ?_ ?_⟩
    · intro p
      cases e : p i with
      | none => simp [Z, H, Z₀, H₀, e, marked, bin_none (F := F) g t]
      | some a =>
        simp [Z, H, Z₀, H₀, e, marked, bin_some (F := F) g a, sz]
    · intro p
      simp [bin_multi F g S p, sz, G]
    · rw [Hcard, Zcard]
      nlinarith [Nat.mul_le_mul_right L arithmetic]

/-! ### The one-point and two-point obstructions -/

private def present {n} (x : Fin n) (A : Finset (Fin n)) := decide (x ∈ A)

private theorem present_union {n} (x : Fin n) (A B : Finset (Fin n)) :
    present x (A ∪ B) = present x A ⊔ present x B := by
  by_cases hA : x ∈ A <;> by_cases hB : x ∈ B <;> simp [present, hA, hB]

private theorem fair_of_frankl (fc : Frankl) : FairLaw := by
  intro n F hu half x hx
  classical
  obtain ⟨A, ha, hxa⟩ := active_iff.mp hx
  have pos : 0 < (column F x).card := Finset.card_pos.mpr
    ⟨A, Finset.mem_filter.mpr ⟨ha,hxa⟩⟩
  let a := (F.filter (fun R => x ∉ R)).card
  let b := (column F x).card
  have split : b + a = F.card := Finset.card_filter_add_card_filter_not _
  have le := half x hx
  by_contra h
  have hab : b < a := by change 2*b ≠ F.card at h; change 2*b ≤ F.card at le; omega
  have sizes : ∀ v, (fiberOf F (present x) v).card = if v = false then a else b := by
    intro v
    cases v <;> simp [fiberOf, present, a, b, column]
  refine pattern_obstruction (J := Unit) (m := a) (h := a) (l := b) fc F (present x) (by simp [present])
    (present_union x) ⟨A,ha⟩ hu half (· = false) (fun _ v => v = false)
    (fun _ hv => ⟨(),hv⟩) ?_ pos hab (fun v => by by_cases hv : v = false <;> simpa [hv] using sizes v) ?_ ?_
  · rintro _ u _ h rfl
    exact bot_unique h
  · intro _
    simp [present, a]
  · have less : a < F.card := by change 0 < b at pos; omega
    simpa [present, ← (show (F.filter (fun R => x ∉ R)).card = a from rfl)]
      using Nat.mul_lt_mul_of_pos_left less (by omega : 0 < a)

private theorem pair_of_frankl (fc : Frankl) (fair : FairLaw) : PairLaw := by
  intro n F hu half x hx y hy
  classical
  obtain ⟨A, hA, _⟩ := active_iff.mp hx
  have he := empty_row fc ⟨A,hA⟩ hu half
  let g (R : Finset (Fin n)) := (present x R, present y R)
  let s (a b : Bool) := (fiberOf F g (a,b)).card
  let px := column F x
  let ax := F.filter (fun R => x ∉ R)
  let py := column F y
  have top : s true true = (column px y).card := by
    simp [s, fiberOf, g, px, column, present, Finset.filter_filter]
  have sx : s true true + s true false = px.card := by
    simpa [s, fiberOf, g, present, px, column, Finset.filter_filter] using
      Finset.card_filter_add_card_filter_not (s := px) (fun R => y ∈ R)
  have sy : s true true + s false true = py.card := by
    simpa [s, fiberOf, g, present, py, column, Finset.filter_filter, and_comm] using
      Finset.card_filter_add_card_filter_not (s := py) (fun R => x ∈ R)
  have sx' : s false true + s false false = ax.card := by
    simpa [s, fiberOf, g, present, ax, Finset.filter_filter] using
      Finset.card_filter_add_card_filter_not (s := ax) (fun R => y ∈ R)
  have sumx : px.card + ax.card = F.card := Finset.card_filter_add_card_filter_not _
  have fx : 2 * px.card = F.card := fair F hu half x hx
  have fy : 2 * py.card = F.card := fair F hu half y hy
  have d00 : s false false = s true true := by omega
  have d01 : s false true = s true false := by omega
  have nonempty : 0 < s false false := Finset.card_pos.mpr
    ⟨∅, by simp [fiberOf, he, g, present]⟩
  by_contra bad
  change ¬ F.card ≤ 4 * (column px y).card at bad
  let d := s true true
  let e := s true false
  have dpos : 0 < d := by change 0 < s true true; omega
  have de : d < e := by change s true true < s true false; omega
  let large (v : Bool × Bool) := v.1 ≠ v.2
  let avoid (k : Bool) (v : Bool × Bool) := (if k then v.1 else v.2) = false
  have sz : ∀ v, (fiberOf F g v).card = if large v then e else d := by
    rintro ⟨a,b⟩
    change s a b = _
    cases a <;> cases b <;> simp [large, d, e, d00, d01]
  have cover (v) (hv : large v) : ∃ k, avoid k v := by
    obtain ⟨a,b⟩ := v
    cases a <;> cases b <;> simp_all [large, avoid]
  have down (k) (a b : Bool × Bool) (hab : a ≤ b) (h : avoid k b) : avoid k a := by
    cases k with
    | true => exact bot_unique (hab.1.trans (by simpa [avoid] using le_of_eq h))
    | false => exact bot_unique (hab.2.trans (by simpa [avoid] using le_of_eq h))
  have sizes (k) : (F.filter (fun A => avoid k (g A))).card = px.card := by
    cases k with
    | true =>
      have eq : (F.filter (fun A => avoid true (g A))).card = ax.card := by simp [avoid, g, present, ax]
      omega
    | false =>
      have split := Finset.card_filter_add_card_filter_not (s := F) (fun R => y ∈ R)
      change py.card + _ = F.card at split
      simp only [avoid, g, Bool.false_eq_true, ite_false, present, decide_eq_false_iff_not]
      omega
  have big : (F.filter (fun A => large (g A))).card = e + e := by
    let U := F.filter (fun A => large (g A))
    have a : U.filter (fun A => x ∈ A) = fiberOf F g (true,false) := by
      ext R
      by_cases hxR : x ∈ R <;> by_cases hyR : y ∈ R <;> simp [U, g, large, fiberOf, present, hxR, hyR]
    have b : U.filter (fun A => x ∉ A) = fiberOf F g (false,true) := by
      ext R
      by_cases hxR : x ∈ R <;> by_cases hyR : y ∈ R <;> simp [U, g, large, fiberOf, present, hxR, hyR]
    have eq := Finset.card_filter_add_card_filter_not (s := U) (fun R => x ∈ R)
    rw [a,b] at eq
    exact eq.symm.trans (congrArg (e + ·) d01)
  refine pattern_obstruction (m := px.card) fc F g (by ext <;> simp [g, present]) (fun a b =>
    Prod.ext (present_union x a b) (present_union y a b)) ⟨A,hA⟩ hu half large avoid cover down
    dpos de (fun v => by by_cases hv : large v <;> simpa [hv] using sz v) (fun k => by
      convert sizes k using 2
      ext R
      simp) ?_
  have hpx : px.card < e + e := by change px.card < s true false + s true false; omega
  have pp : 0 < px.card := by omega
  calc
    _ < (e + e) * F.card := by
      simp only [Fintype.card_bool, ← fx]
      nlinarith [Nat.mul_lt_mul_of_pos_right hpx pp]
    _ = _ := by
      congr 1
      convert big.symm using 2
      ext R
      simp

theorem classification_of_frankl (hF : Frankl) : Classification := by
  have fair : FairLaw := @fair_of_frankl hF
  exact classification_from_laws hF fair (pair_of_frankl hF fair)

theorem theorem_T : Frankl ↔ Classification :=
  ⟨classification_of_frankl, frankl_of_classification⟩

end FranklClassification

#print axioms FranklClassification.theorem_T
