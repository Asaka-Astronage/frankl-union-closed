import Mathlib

/-!
補題E（主任 Claude、2026-12-03）。
F が和で閉じた有限族、L が F の行で覆われ F で分離される点集合、L の各点の次数が D 以下なら、
L と交わる F の行の数 R は R + b² ≤ b + 1 + b·D（b = |L|）、すなわち R ≤ b+1+b(D−b) を満たす。
（重みつき版は、L への射影が同じで別の行を重複度とみなすことに当たる。ここでは元の族で直接述べる。）
-/

namespace Stairs
open Finset

variable {α : Type*} [DecidableEq α]

def Closed (F : Finset (Finset α)) : Prop := ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F

/-- `F` separates the points of `L`. -/
def SepOn (F : Finset (Finset α)) (L : Finset α) : Prop :=
  ∀ x ∈ L, ∀ y ∈ L, x ≠ y → ∃ A ∈ F, (x ∈ A ∧ y ∉ A) ∨ (y ∈ A ∧ x ∉ A)

def deg (F : Finset (Finset α)) (x : α) : ℕ := (F.filter (fun A => x ∈ A)).card

lemma sup_mem {F : Finset (Finset α)} (hC : Closed F) :
    ∀ G : Finset (Finset α), G ⊆ F → G.Nonempty → G.sup id ∈ F := by
  intro G
  induction G using Finset.induction_on with
  | empty => intro _ h; simp at h
  | insert a s ha ih =>
    intro hG _
    rw [Finset.sup_insert]
    by_cases hs : s.Nonempty
    · exact hC _ (hG (mem_insert_self _ _)) _ (ih ((subset_insert _ _).trans hG) hs)
    · rw [not_nonempty_iff_eq_empty] at hs
      subst hs
      simpa using hG (mem_insert_self _ _)

/-- union of the rows avoiding `x` -/
def U (F : Finset (Finset α)) (x : α) : Finset α := (F.filter (fun A => x ∉ A)).sup id

lemma mem_U_iff {F : Finset (Finset α)} {x z : α} :
    z ∈ U F x ↔ ∃ A ∈ F, x ∉ A ∧ z ∈ A := by
  unfold U
  rw [mem_sup]
  constructor
  · rintro ⟨A, hA, hz⟩
    exact ⟨A, (mem_filter.1 hA).1, (mem_filter.1 hA).2, hz⟩
  · rintro ⟨A, hA, hx, hz⟩
    exact ⟨A, mem_filter.2 ⟨hA, hx⟩, hz⟩

lemma subset_U {F : Finset (Finset α)} {x : α} {A : Finset α} (hA : A ∈ F) (hx : x ∉ A) :
    A ⊆ U F x := fun z hz => mem_U_iff.2 ⟨A, hA, hx, hz⟩

lemma not_mem_U {F : Finset (Finset α)} {x : α} : x ∉ U F x := by
  intro h
  obtain ⟨A, _, hx, hxA⟩ := mem_U_iff.1 h
  exact hx hxA

lemma U_mem {F : Finset (Finset α)} (hC : Closed F) {x : α} (h : ∃ A ∈ F, x ∉ A) :
    U F x ∈ F := by
  obtain ⟨A, hA, hx⟩ := h
  exact sup_mem hC _ (filter_subset _ _) ⟨A, mem_filter.2 ⟨hA, hx⟩⟩

theorem lemmaE (F : Finset (Finset α)) (L : Finset α) (D : ℕ)
    (hC : Closed F) (hS : SepOn F L) (hcov : ∀ x ∈ L, ∃ A ∈ F, x ∈ A)
    (hdeg : ∀ x ∈ L, deg F x ≤ D) (hL : L.Nonempty) :
    (F.filter (fun A => (A ∩ L).Nonempty)).card + L.card * L.card
      ≤ L.card + 1 + L.card * D ∧ L.card ≤ D := by
  classical
  obtain ⟨x1, hx1L, hmin⟩ := exists_min_image L (fun x => (U F x ∩ L).card) hL
  -- (1) x1 は x1 以外の各 y の U_y に入る
  have c1 : ∀ y ∈ L, y ≠ x1 → x1 ∈ U F y := by
    intro y hy hne
    by_contra hcon
    obtain ⟨A, hA, h⟩ := hS y hy x1 hx1L hne
    rcases h with ⟨hyA, hx1A⟩ | ⟨hx1A, hyA⟩
    · have hyU : y ∈ U F x1 := subset_U hA hx1A hyA
      have hsub0 : U F y ∩ L ⊆ U F x1 ∩ L := by
        intro z hz
        obtain ⟨hzU, hzL⟩ := mem_inter.1 hz
        obtain ⟨B, hB, hyB, hzB⟩ := mem_U_iff.1 hzU
        have hx1B : x1 ∉ B := fun h => hcon (subset_U hB hyB h)
        exact mem_inter.2 ⟨subset_U hB hx1B hzB, hzL⟩
      have hsub : U F y ∩ L ⊂ U F x1 ∩ L :=
        (ssubset_iff_of_subset hsub0).2
          ⟨y, mem_inter.2 ⟨hyU, hy⟩, fun h => not_mem_U (mem_inter.1 h).1⟩
      exact absurd (hmin y hy) (not_le.2 (card_lt_card hsub))
    · exact hcon (subset_U hA hyA hx1A)
  -- (2) U は L 上で単射
  have inj : ∀ y ∈ L, ∀ y' ∈ L, U F y = U F y' → y = y' := by
    intro y hy y' hy' heq
    by_contra hne
    obtain ⟨A, hA, h⟩ := hS y hy y' hy' hne
    rcases h with ⟨hyA, hy'A⟩ | ⟨hy'A, hyA⟩
    · have := subset_U hA hy'A hyA
      rw [← heq] at this
      exact not_mem_U this
    · have := subset_U hA hyA hy'A
      rw [heq] at this
      exact not_mem_U this
  -- (3) 全体の和 V
  have hFne : F.Nonempty := by
    obtain ⟨x, hx⟩ := hL
    obtain ⟨A, hA, _⟩ := hcov x hx
    exact ⟨A, hA⟩
  have hV : F.sup id ∈ F := sup_mem hC F subset_rfl hFne
  have hLV : L ⊆ F.sup id := by
    intro x hx
    obtain ⟨A, hA, hxA⟩ := hcov x hx
    exact mem_sup.2 ⟨A, hA, hxA⟩
  have Umem : ∀ y ∈ L, y ≠ x1 → U F y ∈ F := by
    intro y hy hne
    obtain ⟨A, hA, hyA, _⟩ := mem_U_iff.1 (c1 y hy hne)
    exact U_mem hC ⟨A, hA, hyA⟩
  -- (4) 数え上げの道具
  have count : ∀ z ∈ L, ∀ Y ⊆ L.erase x1, (∀ y ∈ Y, z ∈ U F y) →
      ∀ E ⊆ F, (∀ A ∈ E, z ∈ A ∧ x1 ∉ A) → Y.card + 1 + E.card ≤ deg F z := by
    intro z hz Y hY hzY E hE hEp
    have hdisj1 : F.sup id ∉ Y.image (U F) := by
      rw [mem_image]
      rintro ⟨y, hyY, hUy⟩
      have hyL := (mem_erase.1 (hY hyY)).2
      have : y ∈ U F y := by rw [hUy]; exact hLV hyL
      exact not_mem_U this
    have himg : (Y.image (U F)).card = Y.card :=
      card_image_of_injOn (fun y hy y' hy' h =>
        inj y (mem_erase.1 (hY hy)).2 y' (mem_erase.1 (hY hy')).2 h)
    have hsub : insert (F.sup id) (Y.image (U F)) ∪ E ⊆ F.filter (fun A => z ∈ A) := by
      intro A hA
      rcases mem_union.1 hA with h | h
      · rcases mem_insert.1 h with h | h
        · subst h; exact mem_filter.2 ⟨hV, hLV hz⟩
        · obtain ⟨y, hyY, rfl⟩ := mem_image.1 h
          exact mem_filter.2 ⟨Umem y (mem_erase.1 (hY hyY)).2 (mem_erase.1 (hY hyY)).1,
            hzY y hyY⟩
      · exact mem_filter.2 ⟨hE h, (hEp A h).1⟩
    have hdisj2 : Disjoint (insert (F.sup id) (Y.image (U F))) E := by
      rw [disjoint_left]
      intro A hA hAE
      have hx1A := (hEp A hAE).2
      rcases mem_insert.1 hA with h | h
      · subst h; exact hx1A (hLV hx1L)
      · obtain ⟨y, hyY, rfl⟩ := mem_image.1 h
        exact hx1A (c1 y (mem_erase.1 (hY hyY)).2 (mem_erase.1 (hY hyY)).1)
    calc Y.card + 1 + E.card = (insert (F.sup id) (Y.image (U F))).card + E.card := by
          rw [card_insert_of_notMem hdisj1, himg]
      _ = (insert (F.sup id) (Y.image (U F)) ∪ E).card := (card_union_of_disjoint hdisj2).symm
      _ ≤ deg F z := card_le_card hsub
  -- (5) D ≥ b
  have hb1 : (L.erase x1).card = L.card - 1 := card_erase_of_mem hx1L
  have hbpos : 1 ≤ L.card := card_pos.2 hL
  have hDb : L.card ≤ D := by
    have := count x1 hx1L (L.erase x1) subset_rfl
      (fun y hy => c1 y (mem_erase.1 hy).2 (mem_erase.1 hy).1) ∅ (empty_subset _) (by simp)
    have := le_trans this (hdeg x1 hx1L)
    simp at this
    omega
  -- (6) R を x1 の有無で分ける
  set R := F.filter (fun A => (A ∩ L).Nonempty) with hRdef
  set Q := R.filter (fun A => x1 ∉ A) with hQdef
  have hsplit : (R.filter (fun A => x1 ∈ A)).card + Q.card = R.card :=
    card_filter_add_card_filter_not _
  have hR1 : (R.filter (fun A => x1 ∈ A)).card ≤ D := by
    refine le_trans (card_le_card ?_) (hdeg x1 hx1L)
    intro A hA
    exact mem_filter.2 ⟨(mem_filter.1 (mem_filter.1 hA).1).1, (mem_filter.1 hA).2⟩
  have hQF : ∀ A ∈ Q, A ∈ F := fun A hA => (mem_filter.1 (mem_filter.1 hA).1).1
  have hQx1 : ∀ A ∈ Q, x1 ∉ A := fun A hA => (mem_filter.1 hA).2
  have hQL : ∀ A ∈ Q, (A ∩ L).Nonempty := fun A hA => (mem_filter.1 (mem_filter.1 hA).1).2
  -- 目標を Q の評価に帰着: Q.card ≤ 1 + (b-1)(D-b)
  obtain ⟨c, hc⟩ : ∃ c, L.card = c + 1 := ⟨L.card - 1, by omega⟩
  obtain ⟨e, he⟩ : ∃ e, D = L.card + e := ⟨D - L.card, by omega⟩
  refine ⟨?_, hDb⟩
  suffices hQ : Q.card ≤ 1 + c * e by
    rw [← hsplit]
    rw [he, hc] at hR1 ⊢
    nlinarith
  rcases Q.eq_empty_or_nonempty with hQe | hQne
  · rw [hQe]; simp
  -- (7) Q が空でないとき
  have hU1 : U F x1 ∈ F := by
    obtain ⟨A, hA⟩ := hQne
    exact U_mem hC ⟨A, hQF A hA, hQx1 A hA⟩
  have hQsub : ∀ A ∈ Q, A ⊆ U F x1 := fun A hA => subset_U (hQF A hA) (hQx1 A hA)
  set N := U F x1 ∩ L with hNdef
  set QN := Q.filter (fun A => A ∩ L = N) with hQNdef
  have hU1QN : U F x1 ∈ QN := by
    obtain ⟨A, hA⟩ := hQne
    obtain ⟨w, hw⟩ := hQL A hA
    refine mem_filter.2 ⟨mem_filter.2 ⟨mem_filter.2 ⟨hU1, ?_⟩, not_mem_U⟩, rfl⟩
    exact ⟨w, mem_inter.2 ⟨hQsub A hA (mem_inter.1 hw).1, (mem_inter.1 hw).2⟩⟩
  set T := N.filter (fun z => ∀ y ∈ N, y ≠ z → ∃ A ∈ F, z ∈ A ∧ y ∉ A) with hTdef
  -- 各 Q の行は T の点を含む
  have c2 : ∀ A ∈ Q, ∃ z ∈ T, z ∈ A := by
    intro A hA
    obtain ⟨z, hz, hmax⟩ := exists_max_image (A ∩ L) (deg F) (hQL A hA)
    have hzA := (mem_inter.1 hz).1
    have hzL := (mem_inter.1 hz).2
    refine ⟨z, mem_filter.2 ⟨mem_inter.2 ⟨hQsub A hA hzA, hzL⟩, ?_⟩, hzA⟩
    intro y hyN hyz
    by_contra hcon
    push Not at hcon
    have hyL := (mem_inter.1 hyN).2
    have hle := hmax y (mem_inter.2 ⟨hcon A (hQF A hA) hzA, hyL⟩)
    obtain ⟨B, hB, h⟩ := hS y hyL z hzL hyz
    rcases h with ⟨hyB, hzB⟩ | ⟨hzB, hyB⟩
    · have hss : F.filter (fun C => z ∈ C) ⊂ F.filter (fun C => y ∈ C) := by
        refine (ssubset_iff_of_subset ?_).2
          ⟨B, mem_filter.2 ⟨hB, hyB⟩, fun h => hzB (mem_filter.1 h).2⟩
        intro C hC
        exact mem_filter.2 ⟨(mem_filter.1 hC).1, hcon C (mem_filter.1 hC).1 (mem_filter.1 hC).2⟩
      exact absurd hle (not_le.2 (card_lt_card hss))
    · exact hyB (hcon B hB hzB)
  -- T の点の次数
  have c3 : ∀ z ∈ T, (Q.filter (fun A => z ∈ A)).card + c ≤ D := by
    intro z hzT
    have hzN := (mem_filter.1 hzT).1
    have hzU := (mem_inter.1 hzN).1
    have hzL := (mem_inter.1 hzN).2
    have hzx1 : z ≠ x1 := fun h => not_mem_U (h ▸ hzU)
    have hzE : z ∈ L.erase x1 := mem_erase.2 ⟨hzx1, hzL⟩
    have hY := count z hzL ((L.erase x1).erase z) (erase_subset _ _)
      (by
        intro y hy
        have hyz := (mem_erase.1 hy).1
        have hyx1 := (mem_erase.1 (mem_erase.1 hy).2).1
        have hyL := (mem_erase.1 (mem_erase.1 hy).2).2
        by_cases hyU : y ∈ U F x1
        · obtain ⟨A, hA, hzA, hyA⟩ :=
            (mem_filter.1 hzT).2 y (mem_inter.2 ⟨hyU, hyL⟩) hyz
          exact subset_U hA hyA hzA
        · exact subset_U hU1 hyU hzU)
      (Q.filter (fun A => z ∈ A)) (fun A hA => hQF A (mem_filter.1 hA).1)
      (fun A hA => ⟨(mem_filter.1 hA).2, hQx1 A (mem_filter.1 hA).1⟩)
    have hYc : ((L.erase x1).erase z).card = L.card - 1 - 1 := by
      rw [card_erase_of_mem hzE, hb1]
    have hpos : 0 < (L.erase x1).card := card_pos.2 ⟨z, hzE⟩
    have := le_trans hY (hdeg z hzL)
    omega
  -- 数え上げ
  have hQN_sub : ∀ z ∈ T, QN ⊆ Q.filter (fun A => z ∈ A) := by
    intro z hzT A hA
    have hAN := (mem_filter.1 hA).2
    have hzN := (mem_filter.1 hzT).1
    refine mem_filter.2 ⟨(mem_filter.1 hA).1, ?_⟩
    rw [← hAN] at hzN
    exact (mem_inter.1 hzN).1
  have hcover : Q ⊆ QN ∪ T.biUnion (fun z => Q.filter (fun A => z ∈ A) \ QN) := by
    intro A hA
    by_cases h : A ∈ QN
    · exact mem_union.2 (Or.inl h)
    · obtain ⟨z, hzT, hzA⟩ := c2 A hA
      exact mem_union.2 (Or.inr (mem_biUnion.2 ⟨z, hzT, mem_sdiff.2 ⟨mem_filter.2 ⟨hA, hzA⟩, h⟩⟩))
  have hm : 1 ≤ QN.card := card_pos.2 ⟨_, hU1QN⟩
  set s : α → ℕ := fun z => (Q.filter (fun A => z ∈ A) \ QN).card with hsdef
  have hs : ∀ z ∈ T, s z + QN.card + c ≤ D := by
    intro z hzT
    have h1 : s z = (Q.filter (fun A => z ∈ A)).card - QN.card := card_sdiff_of_subset (hQN_sub z hzT)
    have h2 := card_le_card (hQN_sub z hzT)
    have h3 := c3 z hzT
    omega
  have hQle : Q.card ≤ QN.card + ∑ z ∈ T, s z :=
    le_trans (card_le_card hcover) (le_trans (card_union_le _ _)
      (Nat.add_le_add_left card_biUnion_le _))
  obtain ⟨A0, hA0⟩ := hQne
  obtain ⟨z0, hz0T, _⟩ := c2 A0 hA0
  have hsum := add_sum_erase T s hz0T
  have hrest : ∑ z ∈ T.erase z0, s z ≤ (T.erase z0).card * e := by
    have := sum_le_card_nsmul (T.erase z0) s e (by
      intro z hz
      have := hs z (mem_of_mem_erase hz)
      omega)
    simpa using this
  have hTc : T.card ≤ c := by
    have : T ⊆ L.erase x1 := by
      intro z hz
      have hzN := (mem_filter.1 hz).1
      exact mem_erase.2 ⟨fun h => not_mem_U (h ▸ (mem_inter.1 hzN).1), (mem_inter.1 hzN).2⟩
    have := card_le_card this
    omega
  have hTe : (T.erase z0).card = T.card - 1 := card_erase_of_mem hz0T
  have h0 := hs z0 hz0T
  have hTpos : 1 ≤ T.card := card_pos.2 ⟨z0, hz0T⟩
  have key : (T.erase z0).card * e ≤ c * e - e := by
    rw [hTe, ← Nat.sub_one_mul]
    exact Nat.mul_le_mul_right e (by omega)
  have hce : e ≤ c * e := Nat.le_mul_of_pos_left e (by omega)
  have hrest2 : ∑ z ∈ T.erase z0, s z ≤ c * e - e := le_trans hrest key
  have hD : D = c + 1 + e := by omega
  generalize hP : c * e = P at hrest2 hce ⊢
  omega


/-! ## 定理3'（台ちょうど k−1+b、2^{k−1}+b+1 ≥ b² なら f_k ≥ b/(2^{k−1}+b+1)） -/

def support (F : Finset (Finset α)) : Finset α := F.biUnion id

def Separates (F : Finset (Finset α)) : Prop := ∀ x ∈ support F, ∀ y ∈ support F,
  (∀ A ∈ F, (x ∈ A ↔ y ∈ A)) → x = y

/-- 第k次数: 次数 m 以上の台の点が k 個以上ある最大の m（Rank/Basic.lean の fourth と同じ形）。 -/
def kth (F : Finset (Finset α)) (k : ℕ) : ℕ :=
  ((range (F.card + 1)).filter
    (fun m => k ≤ ((support F).filter (fun x => m ≤ deg F x)).card)).sup id

lemma deg_le_card (F : Finset (Finset α)) (x : α) : deg F x ≤ F.card :=
  card_le_card (filter_subset _ _)

lemma few_above (F : Finset (Finset α)) (k : ℕ) (hk : 1 ≤ k) :
    ((support F).filter (fun x => kth F k + 1 ≤ deg F x)).card < k := by
  by_contra h
  push Not at h
  have hd : kth F k + 1 ≤ F.card := by
    by_contra hd
    push Not at hd
    have hempty : ((support F).filter (fun x => kth F k + 1 ≤ deg F x)) = ∅ :=
      filter_eq_empty_iff.2 (fun x _ hx => by have := deg_le_card F x; omega)
    rw [hempty] at h
    simp at h
    omega
  have hmem : kth F k + 1 ∈ (range (F.card + 1)).filter
      (fun m => k ≤ ((support F).filter (fun x => m ≤ deg F x)).card) :=
    mem_filter.2 ⟨mem_range.2 (by omega), h⟩
  have h2 : kth F k + 1 ≤ kth F k := le_sup (f := id) hmem
  omega

theorem stairs (F : Finset (Finset α)) (k b : ℕ) (hk : 1 ≤ k) (hb : 1 ≤ b)
    (hC : Closed F) (hS : Separates F)
    (hn : (support F).card = k - 1 + b)
    (hcond : b * b ≤ 2 ^ (k - 1) + b + 1) :
    b * F.card ≤ (2 ^ (k - 1) + b + 1) * kth F k := by
  classical
  set d := kth F k with hd
  set S := support F with hSdef
  -- 次数 ≤ d の点が b 個以上
  have hlow : b ≤ (S.filter (fun x => ¬ (d + 1 ≤ deg F x))).card := by
    have h1 := few_above F k hk
    rw [← hd, ← hSdef] at h1
    have h2 := card_filter_add_card_filter_not (s := S) (fun x => d + 1 ≤ deg F x)
    omega
  obtain ⟨L, hLsub, hLc⟩ := exists_subset_card_eq hlow
  have hLS : L ⊆ S := fun x hx => (mem_filter.1 (hLsub hx)).1
  have hLdeg : ∀ x ∈ L, deg F x ≤ d := fun x hx => by
    have := (mem_filter.1 (hLsub hx)).2; omega
  have hLne : L.Nonempty := card_pos.1 (by omega)
  have hcov : ∀ x ∈ L, ∃ A ∈ F, x ∈ A := fun x hx => by
    have := hLS hx
    obtain ⟨A, hA, hxA⟩ := mem_biUnion.1 this
    exact ⟨A, hA, hxA⟩
  have hsep : SepOn F L := by
    intro x hx y hy hne
    by_contra hcon
    push Not at hcon
    apply hne
    apply hS x (hLS hx) y (hLS hy)
    intro A hA
    constructor
    · intro hxA; exact (hcon A hA).1 hxA
    · intro hyA; exact (hcon A hA).2 hyA
  obtain ⟨hE, hdb⟩ := lemmaE F L d hC hsep hcov hLdeg hLne
  rw [hLc] at hE hdb
  -- L と交わらない行は S \ L の部分集合
  have hsplit := card_filter_add_card_filter_not (s := F) (fun A => (A ∩ L).Nonempty)
  have hHc : (S \ L).card = k - 1 := by rw [card_sdiff_of_subset hLS]; omega
  have hrest : (F.filter (fun A => ¬ (A ∩ L).Nonempty)).card ≤ 2 ^ (k - 1) := by
    rw [← hHc, ← card_powerset]
    apply card_le_card
    intro A hA
    obtain ⟨hAF, hAL⟩ := mem_filter.1 hA
    rw [mem_powerset]
    intro x hxA
    refine mem_sdiff.2 ⟨mem_biUnion.2 ⟨A, hAF, hxA⟩, fun hxL => hAL ⟨x, mem_inter.2 ⟨hxA, hxL⟩⟩⟩
  -- 算術
  set R := (F.filter (fun A => (A ∩ L).Nonempty)).card
  set C := 2 ^ (k - 1)
  obtain ⟨t, ht⟩ : ∃ t, d = b + t := ⟨d - b, by omega⟩
  obtain ⟨u, hu⟩ : ∃ u, C + b + 1 = b * b + u := ⟨C + b + 1 - b * b, by omega⟩
  have hR : R ≤ b + 1 + b * t := by
    rw [ht] at hE; nlinarith
  have hM : F.card ≤ C + R := by omega
  calc b * F.card ≤ b * (C + (b + 1 + b * t)) := Nat.mul_le_mul_left b (by omega)
    _ ≤ (C + b + 1) * d := by rw [hu, ht]; nlinarith

end Stairs
