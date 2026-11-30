import Mathlib

/-!
# Union entropy with a point-frequency bound

A member records the set of tournament types used, the initial segments on their
chains, and the marker points. Only a type with no incoming edge among the used
types can retain a variable height. For the union of two main members there is
always such a height, which bounds its multiplicity among *all* ordered pairs.
-/

open Finset
open scoped BigOperators

noncomputable section

abbrev Family := Finset (Finset ℕ)

def unionOf (p : Finset ℕ × Finset ℕ) := p.1 ∪ p.2

def unionCount (F : Family) (U : Finset ℕ) : ℕ :=
  ((F ×ˢ F).filter (fun p => unionOf p = U)).card

def H (F : Family) : ℝ :=
  -(∑ U ∈ (F ×ˢ F).image unionOf,
    ((unionCount F U : ℝ) / (F.card : ℝ)^2) *
      Real.log ((unionCount F U : ℝ) / (F.card : ℝ)^2))

def freq (F : Family) (i : ℕ) : ℝ :=
  ((F.filter (fun A => i ∈ A)).card : ℝ) / (F.card : ℝ)

namespace LambdaConstruction

-- Natural-number labels for the type, the chain points and the marker points.
abbrev Atom (t s : ℕ) := Fin t ⊕ ((Fin t × ℕ) ⊕ (Fin t × Fin s))

def code {t s} (a : Atom t s) : ℕ := Encodable.encode a

theorem code_inj {t s} : Function.Injective (@code t s) := Encodable.encode_injective

def chains {t} (h : Fin t → ℕ) : Finset (Fin t × ℕ) :=
  univ.biUnion fun i => {i} ×ˢ range (h i)

@[simp] theorem mem_chains {t} {h : Fin t → ℕ} {i k} :
    (i,k) ∈ chains h ↔ k < h i := by simp [chains]

def pack {t s} (S : Finset (Fin t)) (h : Fin t → ℕ) (M : Finset (Fin t × Fin s)) :
    Finset ℕ := ((S.disjSum ((chains h).disjSum M)).image code)

theorem mem_pack {t s} {S : Finset (Fin t)} {h M} (a : Atom t s) :
    code a ∈ pack S h M ↔ a ∈ S.disjSum ((chains h).disjSum M) := by
  exact code_inj.mem_finset_image

@[simp] theorem label_mem {t s} {S : Finset (Fin t)} {h i} {M : Finset (Fin t × Fin s)} :
    code (s := s) (Sum.inl i) ∈ pack S h M ↔ i ∈ S := by simp [mem_pack]

@[simp] theorem chain_mem {t s} {S : Finset (Fin t)} {h i k} {M : Finset (Fin t × Fin s)} :
    code (s := s) (Sum.inr (Sum.inl (i,k))) ∈ pack S h M ↔ k < h i := by simp [mem_pack]

@[simp] theorem mark_mem {t s} {S : Finset (Fin t)} {h M} {a : Fin t × Fin s} :
    code (Sum.inr (Sum.inr a)) ∈ pack S h M ↔ a ∈ M := by simp [mem_pack]

theorem coded_of_mem {t s} {S : Finset (Fin t)} {h M n} (hn : n ∈ pack (s := s) S h M) :
    ∃ a : Atom t s, code a = n := by
  obtain ⟨a, _, rfl⟩ := mem_image.mp hn
  exact ⟨a, rfl⟩

theorem pack_union {t s} (S T : Finset (Fin t)) (h k : Fin t → ℕ)
    (M N : Finset (Fin t × Fin s)) :
    pack S h M ∪ pack T k N = pack (S ∪ T) (fun i => max (h i) (k i)) (M ∪ N) := by
  ext n
  by_cases existsCode : ∃ a : Atom t s, code a = n
  · obtain ⟨a, rfl⟩ := existsCode
    rcases a with i | (⟨i,j⟩ | a) <;> simp [lt_max_iff]
  · simp only [mem_union]
    exact iff_of_false (fun h => h.elim (fun ha => existsCode (coded_of_mem ha))
      (fun hb => existsCode (coded_of_mem hb))) (fun hc => existsCode (coded_of_mem hc))

theorem pack_parts {t s} {S T : Finset (Fin t)} {h k : Fin t → ℕ}
    {M N : Finset (Fin t × Fin s)} (he : pack S h M = pack T k N) :
    S = T ∧ h = k ∧ M = N := by
  refine ⟨?_, ?_, ?_⟩
  · ext i
    simpa using (Iff.of_eq (congrArg (fun A => code (t:=t) (s:=s) (Sum.inl i) ∈ A) he))
  · funext i
    have hh (j : ℕ) : j < h i ↔ j < k i := by
      simpa using (Iff.of_eq (congrArg (fun A =>
        code (t:=t) (s:=s) (Sum.inr (Sum.inl (i,j))) ∈ A) he))
    have := hh (h i)
    have := hh (k i)
    omega
  · ext a
    simpa using (Iff.of_eq (congrArg (fun A =>
      code (t:=t) (s:=s) (Sum.inr (Sum.inr a)) ∈ A) he))

-- The cyclic tournament on 2d+1 vertices. The interval test avoids modular arithmetic.
abbrev V (d : ℕ) := Fin (2*d+1)

def beats {d} (i j : V d) : Prop :=
  (i.val < j.val ∧ j.val ≤ i.val+d) ∨ j.val+d < i.val

instance {d} (i j : V d) : Decidable (beats i j) := by unfold beats; infer_instance

theorem beats_irrefl {d} (i : V d) : ¬beats i i := by simp [beats]

theorem beats_flip {d} {i j : V d} (hne : i ≠ j) : beats i j ↔ ¬ beats j i := by
  have h : i.val ≠ j.val := fun hh => hne (Fin.ext hh)
  unfold beats
  omega

theorem incoming_card {d} (j : V d) :
    (univ.filter (fun i => i = j ∨ beats i j)).card ≤ d+1 := by
  let dist (i : V d) := if i.val ≤ j.val then j.val-i.val else j.val+(2*d+1)-i.val
  rw [← card_range (d+1)]
  apply card_le_card_of_injOn dist
  · intro i hi
    simp only [Finset.mem_coe, mem_filter, mem_univ, true_and] at hi
    simp only [Finset.mem_coe, mem_range, dist]
    rcases hi with rfl | hb
    · simp
    · unfold beats at hb
      split <;> omega
  · intro i hi k hk h
    apply Fin.ext
    have hiB := i.isLt
    have hkB := k.isLt
    by_cases h1 : i.val ≤ j.val <;> by_cases h2 : k.val ≤ j.val <;>
      simp only [dist, h1, h2, ite_true, ite_false] at h <;> omega

def hit {d} (S : Finset (V d)) (j : V d) : Prop := ∃ i ∈ S, beats i j

instance {d} (S : Finset (V d)) (j : V d) : Decidable (hit S j) := by
  unfold hit; infer_instance

@[simp] theorem hit_union {d} (S T : Finset (V d)) (j : V d) :
    hit (S ∪ T) j ↔ hit S j ∨ hit T j := by
  simp only [hit, mem_union]; aesop

@[simp] theorem hit_single {d} (i j : V d) : hit {i} j ↔ beats i j := by simp [hit]

def height {d L} (S : Finset (V d)) (x : Fin L) (j : V d) : ℕ :=
  if hit S j then L+1 else if j ∈ S then x.val+1 else 0

theorem source_unique {d} {S : Finset (V d)} {i j : V d}
    (hi : i ∈ S) (hj : j ∈ S) (hni : ¬ hit S i) (hnj : ¬ hit S j) : i = j := by
  by_contra hn
  have hij : beats i j := (beats_flip hn).mpr (fun hb => hni ⟨j,hj,hb⟩)
  exact hnj ⟨i,hi,hij⟩

theorem heights_union {d L} (S T : Finset (V d)) (x y : Fin L) :
    ∃ z : Fin L, (fun j => max (height S x j) (height T y j)) = height (S ∪ T) z := by
  classical
  by_cases hex : ∃ j ∈ S ∪ T, ¬hit (S ∪ T) j
  · obtain ⟨k,hk,hn⟩ := hex
    let z := if k ∈ S then (if k ∈ T then max x y else x) else y
    refine ⟨z, ?_⟩
    funext j
    by_cases hj : hit (S ∪ T) j
    · rcases (hit_union _ _ _).mp hj with h | h
      · simp [height, hj, h]; split <;> (try split) <;> omega
      · simp [height, hj, h]; split <;> (try split) <;> omega
    · have h := not_or.mp ((hit_union S T j).not.mp hj)
      by_cases hjm : j ∈ S ∪ T
      · have he := source_unique hk hjm hn hj
        subst j
        simp only [height, hj, h.1, h.2, ite_false, hk, ite_true, z]
        rcases mem_union.mp hk with hk | hk <;> by_cases hs : k ∈ S <;> by_cases ht : k ∈ T <;>
          simp_all [Fin.val_max, max_add_add_right]
      · have hu := not_or.mp (mem_union.not.mp hjm)
        simp [height, hj, h.1, h.2, hjm, hu.1, hu.2]
  · refine ⟨x, ?_⟩
    funext j
    by_cases hj : hit (S ∪ T) j
    · rcases (hit_union _ _ _).mp hj with h | h
      · simp [height, hj, h]; split <;> (try split) <;> omega
      · simp [height, hj, h]; split <;> (try split) <;> omega
    · have hjm : j ∉ S ∪ T := fun hh => hex ⟨j, hh, hj⟩
      have hu := not_or.mp (mem_union.not.mp hjm)
      have h := not_or.mp ((hit_union S T j).not.mp hj)
      simp [height, hj, h.1, h.2, hjm, hu.1, hu.2]

abbrev Bits (d s : ℕ) := Finset (V d × Fin s)

def forced {d} (s : ℕ) (S : Finset (V d)) : Bits d s := S ×ˢ univ

def freeBits {d} (s : ℕ) (S : Finset (V d)) : Bits d s := (univ \ S) ×ˢ univ

@[simp] theorem mem_forced {d s} {S : Finset (V d)} {a : V d × Fin s} :
    a ∈ forced s S ↔ a.1 ∈ S := by simp [forced]
@[simp] theorem mem_freeBits {d s} {S : Finset (V d)} {a : V d × Fin s} :
    a ∈ freeBits s S ↔ a.1 ∉ S := by simp [freeBits]

def row {d s L} (S : Finset (V d)) (x : Fin L) (W : Bits d s) :=
  pack S (height S x) (forced s S ∪ W)

def layer {d} (s L : ℕ) (S : Finset (V d)) : Family :=
  (univ ×ˢ (freeBits s S).powerset).image (fun p : Fin L × Bits d s => row S p.1 p.2)

@[simp] theorem mem_layer {d s L} {S : Finset (V d)} {A : Finset ℕ} :
    A ∈ layer s L S ↔ ∃ (x : Fin L) (W : Bits d s), W ⊆ freeBits s S ∧ row S x W = A := by
  simp [layer]

def singleLayer (d s L : ℕ) (i : V d) := layer s L {i}

def main (d s L : ℕ) : Family := univ.biUnion (singleLayer d s L)

def extra (d s L : ℕ) : Family :=
  (univ.filter (fun S : Finset (V d) => 2 ≤ S.card)).biUnion (layer s L)

def family (d s L : ℕ) := main d s L ∪ extra d s L

theorem layer_subset {d s L} {S : Finset (V d)} (hne : S.Nonempty) :
    layer s L S ⊆ family d s L := by
  intro A ha
  by_cases hs : S.card = 1
  · obtain ⟨i,rfl⟩ := card_eq_one.mp hs
    exact mem_union_left _ (mem_biUnion.mpr ⟨i,mem_univ _,ha⟩)
  · have hp := card_pos.mpr hne
    exact mem_union_right _ (mem_biUnion.mpr ⟨S, mem_filter.mpr ⟨mem_univ _, by omega⟩, ha⟩)

theorem exists_layer {d s L} {A : Finset ℕ} (ha : A ∈ family d s L) :
    ∃ S : Finset (V d), S.Nonempty ∧ A ∈ layer s L S := by
  rcases mem_union.mp ha with hm | he
  · obtain ⟨i, _, hi⟩ := mem_biUnion.mp hm
    exact ⟨{i}, singleton_nonempty _, hi⟩
  · obtain ⟨S, hS, hi⟩ := mem_biUnion.mp he
    exact ⟨S, card_pos.mp (by have := (mem_filter.mp hS).2; omega), hi⟩

theorem family_closed {d s L} {A B} (ha : A ∈ family d s L) (hb : B ∈ family d s L) :
    A ∪ B ∈ family d s L := by
  classical
  obtain ⟨S, hs, ha⟩ := exists_layer ha
  obtain ⟨T, _, hb⟩ := exists_layer hb
  obtain ⟨x,W,_,rfl⟩ := mem_layer.mp ha
  obtain ⟨y,N,_,rfl⟩ := mem_layer.mp hb
  obtain ⟨z,hz⟩ := heights_union S T x y
  apply layer_subset (hs.mono (subset_union_left (s₂ := T)))
  let P := (W ∪ N).filter (fun a => a.1 ∉ S ∪ T)
  refine mem_layer.mpr ⟨z,P,?_,?_⟩
  · intro a ha
    exact mem_freeBits.mpr (mem_filter.mp ha).2
  · unfold row
    rw [pack_union, hz]
    congr 1
    ext a
    simp [P]
    tauto

theorem free_card {d} (s : ℕ) (S : Finset (V d)) :
    (freeBits s S).card = (2*d+1-S.card)*s := by
  simp [freeBits, card_sdiff_of_subset (subset_univ S), V]

def width (d s : ℕ) := 2^((2*d)*s)

theorem card_singleLayer {d s L} (i : V d) :
    (singleLayer d s L i).card = L * width d s := by
  unfold singleLayer layer
  rw [card_image_of_injOn]
  · simp [free_card, width]
  · intro p hp q hq he
    have hp' : p.2 ⊆ freeBits s {i} := mem_powerset.mp (mem_product.mp hp).2
    have hq' : q.2 ⊆ freeBits s {i} := mem_powerset.mp (mem_product.mp hq).2
    obtain ⟨_, hh,hm⟩ := pack_parts he
    apply Prod.ext
    · apply Fin.ext
      have := congrFun hh i
      simpa [height, beats_irrefl] using this
    · ext a
      have hm' := Iff.of_eq (congrArg (fun M => a ∈ M) hm)
      by_cases ha : a.1 = i
      · have h1 : a ∉ p.2 := fun h => (mem_freeBits.mp (hp' h)) (by simpa using ha)
        have h2 : a ∉ q.2 := fun h => (mem_freeBits.mp (hq' h)) (by simpa using ha)
        simp [h1,h2]
      · simpa [ha] using hm'

theorem single_disjoint {d s L} {i j : V d} (hne : i ≠ j) :
    Disjoint (singleLayer d s L i) (singleLayer d s L j) := by
  rw [disjoint_left]
  intro A ha hb
  obtain ⟨x,W,_,rfl⟩ := mem_layer.mp ha
  obtain ⟨y,N,_,he⟩ := mem_layer.mp hb
  exact hne ((singleton_inj.mp (pack_parts he).1).symm)

theorem main_card (d s L : ℕ) : (main d s L).card = (2*d+1)*(L * width d s) := by
  rw [main, card_biUnion (fun _ _ _ _ hij => single_disjoint hij)]
  simp [card_singleLayer, V]

theorem card_layer_le {d s L} (S : Finset (V d)) :
    (layer s L S).card ≤ L * 2^((2*d+1-S.card)*s) := by
  unfold layer
  exact card_image_le.trans_eq (by simp [free_card])

def extraCoeff (d s : ℕ) := 2^(2*d+1) * 2^((2*d-1)*s)

theorem extra_card (d s L : ℕ) : (extra d s L).card ≤ L * extraCoeff d s := by
  let types := univ.filter (fun S : Finset (V d) => 2 ≤ S.card)
  have hc : types.card ≤ 2^(2*d+1) := (card_filter_le ..).trans_eq (by simp [V])
  calc
    (extra d s L).card ≤ ∑ S ∈ types, (layer s L S).card := card_biUnion_le
    _ ≤ ∑ _S ∈ types, L * 2^((2*d-1)*s) := by
      apply sum_le_sum
      intro S hS
      have h := (mem_filter.mp hS).2
      exact (card_layer_le _).trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide)
        (Nat.mul_le_mul_right _ (by omega))))
    _ ≤ L * extraCoeff d s := by
      simp only [sum_const, smul_eq_mul, extraCoeff]
      calc
        _ ≤ 2^(2*d+1) * (L * 2^((2*d-1)*s)) := Nat.mul_le_mul_right _ hc
        _ = _ := by ring

-- Half of the subsets of a block contain a specified point.
theorem twice_filter_powerset {α : Type*} [DecidableEq α] {D : Finset α} {a : α}
    (ha : a ∈ D) : 2 * (D.powerset.filter (fun W => a ∈ W)).card = D.powerset.card := by
  have he : D.powerset.filter (fun W => a ∈ W) =
      ((D.erase a).powerset).image (insert a) := by
    ext W
    simp only [mem_filter, mem_powerset, mem_image]
    constructor
    · rintro ⟨hW,h⟩
      exact ⟨W.erase a, erase_subset_erase _ hW, insert_erase h⟩
    · rintro ⟨N,hN,rfl⟩
      exact ⟨insert_subset ha (hN.trans (erase_subset ..)), mem_insert_self ..⟩
  rw [he, card_image_of_injOn, card_powerset, card_powerset,
    ← card_erase_add_one ha, pow_succ]
  · omega
  · intro W hW N hN h
    have haW : a ∉ W := fun h => notMem_erase a D (mem_powerset.mp hW h)
    have haN : a ∉ N := fun h => notMem_erase a D (mem_powerset.mp hN h)
    simpa [haW, haN] using congrArg (fun K : Finset α => K.erase a) h

theorem single_mark_bound {d s L} {a : V d × Fin s} {i : V d} (hi : a.1 ≠ i) :
    2 * ((singleLayer d s L i).filter
      (fun A => code (Sum.inr (Sum.inr a)) ∈ A)).card ≤ L * width d s := by
  classical
  unfold singleLayer layer
  rw [filter_image]
  apply (Nat.mul_le_mul_left 2 card_image_le).trans
  simp only [row, mark_mem, mem_union, mem_forced, mem_singleton, hi, false_or]
  rw [filter_product_right (fun W : Bits d s => a ∈ W), card_product]
  have h := twice_filter_powerset (D := freeBits s {i}) (a := a) (by simpa using hi)
  rw [Nat.mul_left_comm 2, h]
  simp [free_card, width]

theorem main_supported {d s L} {n : ℕ} (j : V d)
    (hs : ∀ (i : V d) (x : Fin L) (W : Bits d s), n ∈ row {i} x W → i = j ∨ beats i j) :
    ((main d s L).filter (fun A => n ∈ A)).card ≤ (d+1)*(L*width d s) := by
  let I := univ.filter (fun i => i = j ∨ beats i j)
  have sub : (main d s L).filter (fun A => n ∈ A) ⊆ I.biUnion (singleLayer d s L) := by
    intro A ha
    obtain ⟨hm,hn⟩ := mem_filter.mp ha
    obtain ⟨i,_,hi⟩ := mem_biUnion.mp hm
    refine mem_biUnion.mpr ⟨i, ?_, hi⟩
    obtain ⟨x,W,_,rfl⟩ := mem_layer.mp hi
    exact mem_filter.mpr ⟨mem_univ _,hs i x W hn⟩
  calc
    _ ≤ _ := card_le_card sub
    _ ≤ ∑ i ∈ I, (singleLayer d s L i).card := card_biUnion_le
    _ ≤ _ := by simp only [card_singleLayer, sum_const, smul_eq_mul]
                exact Nat.mul_le_mul_right _ (incoming_card j)

theorem main_freq (d s L n : ℕ) :
    ((main d s L).filter (fun A => n ∈ A)).card ≤ (d+1)*(L*width d s) := by
  classical
  by_cases hc : ∃ a : Atom (2*d+1) s, code a = n
  · obtain ⟨a,rfl⟩ := hc
    rcases a with j | (⟨j,k⟩ | a)
    · apply main_supported j
      intro i x W h
      exact Or.inl (by simpa [row, eq_comm] using h)
    · apply main_supported j
      intro i x W h
      by_contra! hn
      simp [row, height, hn.2, Ne.symm hn.1] at h
    · let N := L * width d s
      let K (i : V d) := (singleLayer d s L i).filter
        (fun A => code (Sum.inr (Sum.inr a)) ∈ A)
      have hh (i : V d) : 2 * (K i).card ≤ N + (if i = a.1 then N else 0) := by
        split
        · have hk := card_filter_le (singleLayer d s L i)
              (fun A => code (Sum.inr (Sum.inr a)) ∈ A)
          rw [card_singleLayer] at hk
          change 2 * _ ≤ _ + _
          dsimp [K,N]; omega
        · simpa [K,N] using (single_mark_bound (L:=L) (a:=a) (i:=i) (by tauto))
      have hsum : 2 * ((main d s L).filter (fun A =>
          code (Sum.inr (Sum.inr a)) ∈ A)).card ≤ (2*d+1)*N + N := by
        rw [main, filter_biUnion]
        calc
          _ ≤ 2 * ∑ i, (K i).card := Nat.mul_le_mul_left _ card_biUnion_le
          _ = ∑ i, 2 * (K i).card := mul_sum ..
          _ ≤ ∑ i, (N + if i = a.1 then N else 0) := sum_le_sum (fun i _ => hh i)
          _ = _ := by simp [sum_add_distrib]
      change _ ≤ (d+1)*N
      nlinarith only [hsum]
  · have he : (main d s L).filter (fun A => n ∈ A) = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro A ha
      obtain ⟨hm,hn⟩ := mem_filter.mp ha
      obtain ⟨i,_,hi⟩ := mem_biUnion.mp hm
      obtain ⟨x,W,_,rfl⟩ := mem_layer.mp hi
      exact hc (coded_of_mem hn)
    simp [he]

theorem family_freq (d s L n : ℕ) :
    ((family d s L).filter (fun A => n ∈ A)).card ≤
      (d+1)*(L*width d s) + L * extraCoeff d s := by
  rw [family, filter_union]
  exact (card_union_le ..).trans (Nat.add_le_add (main_freq ..)
    ((card_filter_le ..).trans (extra_card ..)))

-- Fixing the position leaves a number of possibilities independent of the chain length.
def fixedPos {d L : ℕ} (s : ℕ) (x : Fin L) : Family :=
  (univ : Finset (Finset (V d))).biUnion fun S => (freeBits s S).powerset.image (row S x)

def shapeCount (d s : ℕ) := 2^(2*d+1) * 2^((2*d+1)*s)

theorem fixedPos_card {d s L} (x : Fin L) :
    (fixedPos (d:=d) s x).card ≤ shapeCount d s := by
  calc
    _ ≤ ∑ S : Finset (V d), ((freeBits s S).powerset.image (row S x)).card := card_biUnion_le
    _ ≤ ∑ _S : Finset (V d), 2^((2*d+1)*s) := by
      apply sum_le_sum
      intro S _
      apply card_image_le.trans
      rw [card_powerset, free_card]
      exact Nat.pow_le_pow_right (by decide) (Nat.mul_le_mul_right _ (Nat.sub_le ..))
    _ = _ := by simp [shapeCount, V]

theorem row_mem_fixed {d s L} {S : Finset (V d)} {x : Fin L} {W : Bits d s}
    (hW : W ⊆ freeBits s S) : row S x W ∈ fixedPos (d:=d) s x :=
  mem_biUnion.mpr ⟨S, mem_univ _, mem_image_of_mem _ (mem_powerset.mpr hW)⟩

theorem surviving_pos {d L} (i j : V d) (x y : Fin L) :
    ∃ (k : V d) (r : Fin L), max (height {i} x k) (height {j} y k) = r.val+1 := by
  by_cases he : i = j
  · subst j
    exact ⟨i, max x y, by simp [height, beats_irrefl, Fin.val_max, max_add_add_right]⟩
  · by_cases hb : beats i j
    · refine ⟨i,x,?_⟩
      simp [height, beats_irrefl, (beats_flip he).mp hb, he]
    · refine ⟨j,y,?_⟩
      simp [height, beats_irrefl, hb, Ne.symm he]

theorem pos_of_height {d L} {S : Finset (V d)} {z r : Fin L} {k : V d}
    (h : height S z k = r.val+1) : z = r := by
  unfold height at h
  split at h <;> (try split at h) <;> apply Fin.ext <;> omega

theorem count_main_union {d s L} {A B} (ha : A ∈ main d s L) (hb : B ∈ main d s L) :
    unionCount (family d s L) (A ∪ B) ≤ 2 * shapeCount d s * (family d s L).card := by
  classical
  obtain ⟨i,_,hi⟩ := mem_biUnion.mp ha
  obtain ⟨j,_,hj⟩ := mem_biUnion.mp hb
  obtain ⟨x,W,_,rfl⟩ := mem_layer.mp hi
  obtain ⟨y,N,_,rfl⟩ := mem_layer.mp hj
  obtain ⟨k,r,hr⟩ := surviving_pos i j x y
  let F := family d s L
  let D := fixedPos (d:=d) s r
  have sub : (F ×ˢ F).filter (fun p => unionOf p = row {i} x W ∪ row {j} y N) ⊆
      (D ×ˢ F) ∪ (F ×ˢ D) := by
    rintro ⟨C,E⟩ h
    obtain ⟨hp,he⟩ := mem_filter.mp h
    obtain ⟨hc,he'⟩ := mem_product.mp hp
    obtain ⟨S,_,hs⟩ := exists_layer hc
    obtain ⟨T,_,ht⟩ := exists_layer he'
    obtain ⟨v,M,hM,rfl⟩ := mem_layer.mp hs
    obtain ⟨w,P,hP,rfl⟩ := mem_layer.mp ht
    change row S v M ∪ row T w P = _ at he
    unfold row at he
    rw [pack_union, pack_union] at he
    have hmax := congrFun (pack_parts he).2.1 k
    change max (height S v k) (height T w k) = max _ _ at hmax
    rw [hr] at hmax
    rcases le_total (height S v k) (height T w k) with hh | hh
    · rw [max_eq_right hh] at hmax
      obtain rfl := pos_of_height hmax
      exact mem_union_right _ (mem_product.mpr ⟨hc,row_mem_fixed hP⟩)
    · rw [max_eq_left hh] at hmax
      obtain rfl := pos_of_height hmax
      exact mem_union_left _ (mem_product.mpr ⟨row_mem_fixed hM,he'⟩)
  calc
    _ ≤ _ := card_le_card sub
    _ ≤ _ := card_union_le ..
    _ = 2 * D.card * F.card := by simp only [card_product]; ring
    _ ≤ _ := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (fixedPos_card r))

def info (F : Family) (U : Finset ℕ) : ℝ :=
  -Real.log ((unionCount F U : ℝ) / (F.card : ℝ)^2)

-- Grouping a sum over ordered pairs by their actual union recovers the specified H.
theorem entropy_pairs (F : Family) :
    H F = (∑ p ∈ F ×ˢ F, info F (unionOf p)) / (F.card : ℝ)^2 := by
  classical
  let P := F ×ˢ F
  have regroup := sum_fiberwise_of_maps_to (s:=P) (g:=unionOf) (t:=P.image unionOf)
    (fun p hp => mem_image_of_mem _ hp) (fun p => info F (unionOf p))
  change H F = (∑ p ∈ P, info F (unionOf p)) / _
  rw [← regroup, sum_div, H, ← sum_neg_distrib]
  apply sum_congr rfl
  intro U _
  have he : (∑ p ∈ P.filter (fun p => unionOf p = U), info F (unionOf p)) =
      (unionCount F U : ℝ) * info F U := by
    calc
      _ = ∑ _p ∈ P.filter (fun p => unionOf p = U), info F U :=
        sum_congr rfl (fun p hp => by rw [(mem_filter.mp hp).2])
      _ = _ := by simp [unionCount, P]
  rw [he]
  unfold info
  ring

theorem count_pos {F : Family} {p} (hp : p ∈ F ×ˢ F) :
    0 < unionCount F (unionOf p) :=
  card_pos.mpr ⟨p, mem_filter.mpr ⟨hp,rfl⟩⟩

theorem info_nonneg {F : Family} (hm : 0 < F.card) {p} (hp : p ∈ F ×ˢ F) :
    0 ≤ info F (unionOf p) := by
  have h : unionCount F (unionOf p) ≤ F.card^2 :=
    (card_filter_le ..).trans_eq (by simp [sq])
  have hm' : (0 : ℝ) < F.card := by exact_mod_cast hm
  have hp' : (0 : ℝ) < unionCount F (unionOf p) := by exact_mod_cast count_pos hp
  apply neg_nonneg.mpr
  apply Real.log_nonpos (by positivity)
  apply (div_le_one (by positivity)).mpr
  exact_mod_cast h

theorem entropy_lower {F G : Family} {K : ℕ} (hGF : G ⊆ F) (hm : 0 < F.card) (hK : 0 < K)
    (hcnt : ∀ A ∈ G, ∀ B ∈ G, unionCount F (A ∪ B) ≤ K * F.card) :
    ((G.card : ℝ)^2 / (F.card : ℝ)^2) * (Real.log F.card - Real.log K) ≤ H F := by
  classical
  have hm' : (0 : ℝ) < F.card := by exact_mod_cast hm
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  have hsub := product_subset_product hGF hGF
  have hgood (p) (hp : p ∈ G ×ˢ G) : Real.log F.card - Real.log K ≤ info F (unionOf p) := by
    have hc : (unionCount F (unionOf p) : ℝ) ≤ (K : ℝ) * F.card := by
      exact_mod_cast hcnt p.1 (mem_product.mp hp).1 p.2 (mem_product.mp hp).2
    have hpos : (0 : ℝ) < unionCount F (unionOf p) := by exact_mod_cast count_pos (hsub hp)
    have hlog := Real.log_le_log hpos hc
    rw [Real.log_mul hK'.ne' hm'.ne'] at hlog
    rw [info, Real.log_div hpos.ne' (by positivity), Real.log_pow]
    norm_num only [Nat.cast_ofNat]
    linarith only [hlog]
  rw [entropy_pairs, div_mul_eq_mul_div, div_le_div_iff_of_pos_right (by positivity)]
  calc
    _ = ∑ _p ∈ G ×ˢ G, (Real.log F.card - Real.log K) := by simp [sq, mul_sub]
    _ ≤ ∑ p ∈ G ×ˢ G, info F (unionOf p) := sum_le_sum hgood
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg hsub (fun _ hp _ => info_nonneg hm hp)

-- The marker multiplicity from two forced blocks loses a factor of 2^s.
theorem extraCoeff_mul {d : ℕ} (hd : 0 < d) (s : ℕ) :
    extraCoeff d s * 2^s = 2^(2*d+1) * width d s := by
  unfold extraCoeff width
  rw [Nat.mul_assoc, ← pow_add]
  congr 2
  have h : 2*d = (2*d-1)+1 := by omega
  conv_rhs => rw [h, Nat.add_mul, Nat.one_mul]

theorem choose_markers {d : ℕ} (hd : 0 < d) {e : ℝ} (he : 0 < e) :
    ∃ s : ℕ, (extraCoeff d s : ℝ) ≤ e * width d s := by
  obtain ⟨s,hs⟩ := pow_unbounded_of_one_lt ((2:ℝ)^(2*d+1) / e) (show (1:ℝ) < 2 by norm_num)
  refine ⟨s, ?_⟩
  have heq : (extraCoeff d s : ℝ) * 2^s = (2:ℝ)^(2*d+1) * (width d s : ℝ) := by
    exact_mod_cast extraCoeff_mul hd s
  apply le_of_mul_le_mul_right (a := (2:ℝ)^s) _ (by positivity)
  rw [heq]
  have h := (div_lt_iff₀ he).mp hs
  calc
    _ ≤ ((2:ℝ)^s * e) * (width d s : ℝ) := mul_le_mul_of_nonneg_right h.le (by positivity)
    _ = _ := by ring

theorem choose_length (K : ℕ) {e : ℝ} (he : 0 < e) :
    ∃ L : ℕ, 2 ≤ L ∧ Real.log K ≤ e * Real.log L := by
  obtain ⟨n,hn⟩ := exists_nat_gt (Real.exp (Real.log K / e))
  refine ⟨n+2, by omega, ?_⟩
  have hn' : Real.exp (Real.log K / e) ≤ ((n+2 : ℕ) : ℝ) := by push_cast; linarith
  have ht := (Real.le_log_iff_exp_le (by positivity)).mpr hn'
  linarith [(div_le_iff₀ he).mp ht]

theorem choose_types {e : ℝ} (he : 0 < e) :
    ∃ d : ℕ, 0 < d ∧ (d:ℝ)+1 ≤ (1/2+e)*(2*(d:ℝ)+1) := by
  obtain ⟨d,hd⟩ := exists_nat_gt (1/e)
  have h := (div_lt_iff₀ he).mp hd
  refine ⟨d, ?_, ?_⟩
  · by_contra! hz
    have : d = 0 := by omega
    norm_num [this] at h
  · nlinarith

end LambdaConstruction

open LambdaConstruction in
theorem lambda_u_eq_one (u : ℝ) (hu : 1/2 < u) (hu1 : u < 1) (lam : ℝ) (hlam : lam < 1) :
  ∃ F : Finset (Finset ℕ), 2 ≤ F.card ∧ (∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F) ∧
    (∀ i : ℕ, (F.filter (fun A => i ∈ A)).card ≤ u * F.card) ∧
    lam * Real.log F.card ≤ H F := by
  classical
  let e : ℝ := min ((u-1/2)/3) ((1-lam)/4)
  have he : 0 < e := lt_min (by linarith) (by linarith)
  have heu : 1/2 + 2*e ≤ u := by
    have h : e ≤ (u-1/2)/3 := min_le_left ..
    linarith only [h, hu]
  have hel : lam ≤ 1-3*e := by
    have h : e ≤ (1-lam)/4 := min_le_right ..
    linarith only [h, hlam]
  have he1 : e ≤ 1 := by linarith
  obtain ⟨d, hd, hd'⟩ := choose_types he
  obtain ⟨s, hs⟩ := choose_markers hd he
  let K := 2 * shapeCount d s
  obtain ⟨L,hL,hlogL⟩ := choose_length K he
  let F := family d s L
  let G := main d s L
  let N : ℝ := (L : ℝ) * width d s
  have hg : (G.card : ℝ) = (2*(d:ℝ)+1)*N := by
    dsimp [G,N]
    exact_mod_cast main_card d s L
  have hN : 0 ≤ N := by dsimp [N]; positivity
  have hNG : N ≤ G.card := by rw [hg]; nlinarith [mul_nonneg (Nat.cast_nonneg d) hN]
  have hGF : G ⊆ F := subset_union_left
  have hgm : (G.card : ℝ) ≤ F.card := by exact_mod_cast card_le_card hGF
  have hLG : L ≤ G.card := by
    rw [main_card]
    have hw : 0 < width d s := by dsimp [width]; positivity
    calc
      L ≤ L * width d s := Nat.le_mul_of_pos_right _ hw
      _ ≤ _ := Nat.le_mul_of_pos_left _ (by omega)
  have hLF : L ≤ F.card := hLG.trans (card_le_card hGF)
  have hm : 0 < F.card := by omega
  have hm' : (0:ℝ) < F.card := by exact_mod_cast hm
  have hbonus : (L:ℝ)*extraCoeff d s ≤ e*N := by
    calc
      _ ≤ (L:ℝ)*(e*width d s) := mul_le_mul_of_nonneg_left hs (by positivity)
      _ = _ := by dsimp [N]; ring
  have hextra : ((extra d s L).card : ℝ) ≤ e*N := by
    apply le_trans _ hbonus
    exact_mod_cast extra_card d s L
  have hmass : (F.card : ℝ) ≤ G.card + e*(F.card:ℝ) := by
    have huF : (F.card : ℝ) ≤ (G.card:ℝ) + (extra d s L).card := by
      exact_mod_cast card_union_le G (extra d s L)
    have hNF : N ≤ (F.card:ℝ) := le_trans hNG hgm
    have heNF : e*N ≤ e*(F.card:ℝ) := mul_le_mul_of_nonneg_left hNF he.le
    linarith only [huF, hextra, heNF]
  refine ⟨F, hL.trans hLF, fun _ hA _ hB => family_closed (d:=d) (s:=s) (L:=L) hA hB, ?_, ?_⟩
  · intro n
    calc
      _ ≤ ((d:ℝ)+1)*N + (L:ℝ)*extraCoeff d s := by
        dsimp [F,N]; exact_mod_cast family_freq d s L n
      _ ≤ ((1/2+e)*(2*(d:ℝ)+1))*N + e*N :=
        add_le_add (mul_le_mul_of_nonneg_right hd' hN) hbonus
      _ ≤ (1/2+2*e)*G.card := by
        rw [mul_assoc, ← hg]
        nlinarith only [mul_le_mul_of_nonneg_left hNG he.le]
      _ ≤ u*F.card := mul_le_mul heu hgm (by positivity) (by linarith only [hu])
  · let r := (G.card:ℝ)/(F.card:ℝ)
    have hr : 1-e ≤ r := (le_div_iff₀ hm').mpr (by linarith only [hmass])
    have hr2 : 1-2*e ≤ r^2 := by nlinarith only [hr, sq_nonneg (r-1)]
    have hlog : Real.log K ≤ e*Real.log F.card :=
      hlogL.trans (mul_le_mul_of_nonneg_left
        (Real.log_le_log (by exact_mod_cast (show 0 < L by omega)) (by exact_mod_cast hLF)) he.le)
    have hlog0 := Real.log_natCast_nonneg F.card
    have hdiff : 0 ≤ Real.log F.card - Real.log K := by
      nlinarith only [hlog, mul_le_mul_of_nonneg_right he1 hlog0]
    have hK : 0 < K := by dsimp [K,shapeCount]; positivity
    calc
      _ ≤ (1-3*e)*Real.log F.card := mul_le_mul_of_nonneg_right hel hlog0
      _ ≤ (1-2*e)*(Real.log F.card - Real.log K) := by
        nlinarith only [hlog, mul_nonneg he.le (Real.log_natCast_nonneg K)]
      _ ≤ r^2*(Real.log F.card - Real.log K) := mul_le_mul_of_nonneg_right hr2 hdiff
      _ ≤ H F := by
        simpa only [r, div_pow] using
          entropy_lower hGF hm hK (fun _ hA _ hB => count_main_union (d:=d) (s:=s) (L:=L) hA hB)

#print axioms lambda_u_eq_one
