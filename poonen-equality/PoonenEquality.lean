import BalancedTraces

namespace TightEquality
open Finset FranklCyclic

variable {X : Type} [Fintype X] [DecidableEq X]

/-- All coordinates with exactly the same occurrences as x. -/
def block (F : Finset (Finset X)) (x : X) : Finset X :=
  univ.filter fun y => slice F y true = slice F x true

theorem mem_block_iff (F : Finset (Finset X)) (x y : X) :
    y ∈ block F x ↔ ∀ R ∈ F, (y ∈ R ↔ x ∈ R) := by
  simp only [block,mem_filter,mem_univ,true_and]
  constructor
  · intro h R hr
    have hh := Finset.ext_iff.mp h R
    simpa [slice,hr] using hh
  · intro h
    ext R
    by_cases hr : R ∈ F <;> simp [slice,hr,h]

private theorem remove_common (h : ¬Counterexample) (H : Finset (Finset X)) (C : Finset X)
    (hne : H.Nonempty) (hc : Closed H) (contained : ∀ R ∈ H, C ⊆ R)
    (ht : ∀ y ∉ C, 2*freq H y ≤ H.card) : C ∈ H := by
  classical
  let f := fun R : Finset X => R \ C
  have inj : Set.InjOn f (↑H) := by
    intro U hu V hv eq
    have e : U \ C = V \ C := eq
    ext y
    by_cases hy : y ∈ C
    · simp [contained U hu hy,contained V hv hy]
    · simpa [hy] using Finset.ext_iff.mp e y
  let K := H.image f
  have kc : K.card = H.card := card_image_of_injOn inj
  have close : Closed K := by
    intro U hu V hv
    obtain ⟨u,hu0,eu⟩ := mem_image.mp hu
    obtain ⟨v,hv0,ev⟩ := mem_image.mp hv
    subst U; subst V
    refine mem_image.mpr ⟨u∪v,hc _ hu0 _ hv0,?_⟩
    ext y
    simp [f]; tauto
  have kt : Tight K := by
    intro y
    rw [kc]
    change 2*(K.filter fun R => y∈R).card ≤ _
    rw [show K = H.image f from rfl,filter_image]
    by_cases hy : y ∈ C
    · simp [f,hy]
    · simpa [f,hy,card_image_of_injOn (inj.mono (filter_subset (fun R => y∈R) H)),freq]
        using ht y hy
  obtain ⟨R,hr,e⟩ := mem_image.mp (empty_of_tight h (hne.image _) close kt)
  have sub : R ⊆ C := sdiff_eq_empty_iff_subset.mp e
  exact (Subset.antisymm sub (contained _ hr)) ▸ hr

/-- Under ordinary Frankl, every active coordinate block is present as a row. -/
theorem block_mem (h : ¬Counterexample) {F : Finset (Finset X)} (hc : Closed F)
    (ht : Tight F) (x : X) (hx : 0 < freq F x) : block F x ∈ F := by
  classical
  let O := slice F x false
  let B := slice F x true
  have ex := every_half h hc ht x hx
  have sb : B.card = freq F x := slice_true_card _ _
  have so : O.card + B.card = F.card := slice_sum F x
  have sc : O.card = B.card := by omega
  have positive (y : X) (hy : 0 < freq F y) := every_half h hc ht y hy
  have z (U : Finset (Finset X)) (s : U ⊆ F) (y : X) (hy : freq F y=0) :
      freq U y=0 := by
    have le : freq U y ≤ freq F y := card_le_card (filter_subset_filter _ s)
    omega
  have toO : Tight O := by
    intro y
    by_cases hy : 0 < freq F y
    · by_cases e : x=y
      · subst y
        simp [O,slice,freq,filter_filter]
      · have q := joint_quarter h hc ht x y e ex (positive y hy)
        have v := slice_freq_sum F x y
        change freq O y + freq B y = freq F y at v
        change F.card ≤ 4*freq B y at q
        have hh := positive y hy
        omega
    · rw [z O (filter_subset ..) y (by omega)]
      simp
  have outside (y : X) (hy : y ∉ block F x) : 2*freq B y ≤ B.card := by
    by_cases active : 0 < freq F y
    · have eq := positive y active
      have inc : ¬ slice F y true ⊆ B := by
        intro sub
        have same : slice F y true = B := eq_of_subset_of_card_le sub (by
          rw [sb,slice_true_card]; omega)
        exact hy (mem_filter.mpr ⟨mem_univ _,same⟩)
      obtain ⟨U,hU,hub⟩ := not_subset.mp inc
      have inF : U ∈ F ∧ y∈U := by simpa [slice] using hU
      have nx : x∉U := by simpa [B,slice,inF.1] using hub
      have yup : 0 < freq O y := card_pos.mpr ⟨U,mem_filter.mpr
        ⟨by simpa [O,slice,inF.1] using nx,inF.2⟩⟩
      have fair := every_half h (slice_closed hc x false) toO y yup
      change 2*freq O y = O.card at fair
      have sum := slice_freq_sum F x y
      change freq O y + freq B y = freq F y at sum
      omega
    · rw [z B (filter_subset ..) y (by omega)]
      simp
  have bmem := remove_common h B (block F x) (card_pos.mp (sb ▸ hx))
    (slice_closed hc x true) (by
      intro R hr y hy
      have inF : R ∈ F ∧ x∈R := by simpa [B,slice] using hr
      exact ((mem_block_iff F x y).mp hy R inF.1).mpr inF.2) outside
  exact (filter_subset ..) bmem

/-- A tight family with all its active blocks present has an abundant point. -/
theorem abundant_of_block {F : Finset (Finset X)} (hc : Closed F) (x : X)
    (hb : block F x ∈ F) : F.card ≤ 2*freq F x := by
  classical
  let C := block F x
  have xC : x ∈ C := (mem_block_iff F x x).mpr (by simp)
  have dis (R : Finset X) (hR : R ∈ slice F x false) (y : X) (hy : y ∈ C) :
      y ∉ R := by
    have hr : R ∈ F ∧ x∉R := by simpa [slice] using hR
    exact fun hyt => hr.2 (((mem_block_iff F x y).mp hy R hr.1).mp hyt)
  have le : (slice F x false).card ≤ (slice F x true).card := by
    apply card_le_card_of_injOn (fun R => R ∪ C)
    · intro R hr
      have hrF : R∈F := (mem_filter.mp hr).1
      have inc : R ∪ C ∈ F := hc _ hrF _ hb
      simp [slice,inc,xC]
    · intro R hr T ht he
      ext y
      by_cases hy : y ∈ C
      · simp [dis R hr y hy,dis T ht y hy]
      · simpa [hy] using Finset.ext_iff.mp he y
  have s := slice_sum F x
  rw [slice_true_card] at s le
  omega

def BlocksPresent : Prop :=
  ∀ (Y : Type) [Fintype Y] [DecidableEq Y] (F : Finset (Finset Y)),
    Closed F → Tight F → ∀ x, 0 < freq F x → block F x ∈ F

theorem ordinary_iff_blocks : ¬Counterexample ↔ BlocksPresent := by
  constructor
  · intro h Y _ _ F hc ht x hx
    exact block_mem h hc ht x hx
  · rintro blocks ⟨Y,_,_,F,hc,⟨R,hr,⟨x,hx⟩⟩,bad⟩
    have active : 0 < freq F x := card_pos.mpr ⟨R,mem_filter.mpr ⟨hr,hx⟩⟩
    have hb := blocks Y F hc (fun y => (bad y).le) x active
    exact (Nat.not_lt_of_ge (abundant_of_block hc x hb)) (bad x)

/-- Separating, active columns make each block a singleton. -/
theorem separating_powerset (h : ¬Counterexample) {F : Finset (Finset X)}
    (ne : F.Nonempty) (hc : Closed F) (ht : Tight F) (active : ∀ x, 0 < freq F x)
    (sep : ∀ x y, (∀ R ∈ F, x∈R ↔ y∈R) → x=y) : F=univ := by
  classical
  have single (x : X) : {x} ∈ F := by
    have eq : block F x = {x} := by
      ext y
      rw [mem_block_iff,mem_singleton]
      exact ⟨sep y x,fun he => by simp [he]⟩
    exact eq ▸ block_mem h hc ht x (active x)
  apply eq_univ_iff_forall.mpr
  intro R
  induction R using Finset.induction_on with
  | empty => exact empty_of_tight h ne hc ht
  | @insert x R _ ih => simpa using hc _ (single x) _ ih

#print axioms ordinary_iff_blocks
#print axioms separating_powerset
end TightEquality
