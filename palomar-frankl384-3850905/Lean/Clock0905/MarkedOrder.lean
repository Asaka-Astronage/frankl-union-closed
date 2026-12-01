module

public import Clock0905.SharedCut
public import Mathlib.Logic.Equiv.Fin.Basic

@[expose] public section

namespace Clock0905Private.MarkedOrder
end Clock0905Private.MarkedOrder
open Clock0905Private.MarkedOrder

namespace Frankl.Clock0905
open Finset
noncomputable section
variable {n S : ℕ}

def insertRank (i r : Coords n) (τ : Equiv.Perm (Fin n)) : Ranks n :=
  ((finSuccEquiv' i).trans τ.optionCongr).trans (finSuccEquiv' r).symm

@[simp] theorem insertRank_at (i r : Coords n) (τ : Equiv.Perm (Fin n)) :
    insertRank i r τ i = r := by simp [insertRank]
@[simp] theorem insertRank_other (i r : Coords n) (τ : Equiv.Perm (Fin n)) (z : Fin n) :
    insertRank i r τ (i.succAbove z) = r.succAbove (τ z) := by simp [insertRank]

theorem _root_.Clock0905Private.MarkedOrder.rank_bijective (i : Coords n) :
    Function.Bijective (fun p : Coords n × Equiv.Perm (Fin n) => insertRank i p.1 p.2) := by
  rw [Nat.bijective_iff_injective_and_card]
  constructor
  · rintro ⟨r,τ⟩ ⟨s,σ⟩ e
    have eq : r=s := by simpa using congrArg (fun a : Ranks n => a i) e
    subst s
    congr 1; ext v : 1
    simpa using congrArg (fun a : Ranks n => a (i.succAbove v)) e
  · simp [Coords,Ranks,Nat.card_eq_fintype_card,Fintype.card_perm,Nat.factorial_succ]

theorem mean_commute {α β : Type*} [Fintype α] [Fintype β]
    (p : Law α) (q : Law β) (f : α → β → ℝ) :
    (p.mean fun a => q.mean (f a)) = q.mean fun b => p.mean fun a => f a b := by
  unfold Law.mean; simp only [mul_sum]; rw [sum_comm]
  apply sum_congr rfl; intro b _
  apply sum_congr rfl; intro a _; ring

theorem rank_disintegrate (i : Coords n) (f : Ranks n → ℝ) :
    (Law.uniform _).mean f = (Law.uniform (Equiv.Perm (Fin n))).mean fun τ =>
      (Law.uniform (Coords n)).mean fun r => f (insertRank i r τ) := by
  let e := Equiv.ofBijective _ (rank_bijective i)
  have card := Fintype.card_congr e
  rw [Fintype.card_prod] at card
  rw [mean_commute]
  simp only [Law.mean,Law.uniform,← mul_sum,← card,Nat.cast_mul,← mul_assoc]
  rw [← e.sum_comp f,Fintype.sum_prod_type]
  simp [e,one_div,mul_assoc,mul_left_comm, mul_sum]

abbrev OtherStages (i : Coords n) (S : ℕ) := {v : Coords n // v ≠ i} → Fin S
def labelsAt (i : Coords n) (b : Fin S) (θ : OtherStages i S) :=
  (Equiv.funSplitAt i (Fin S)).symm (b,θ)

def readPast (H : Finset (Coords n)) (i : Coords n) (θ : OtherStages i S)
    (τ : Equiv.Perm (Fin n)) (b : Fin S) (r : ℕ) :=
  H.filter fun v => ∃ hv : v ≠ i, θ ⟨v,hv⟩ < b ∨
    θ ⟨v,hv⟩ = b ∧ (τ ((finSuccAboveEquiv i).symm ⟨v,hv⟩)).val < r

theorem readPast_stage {H : Finset (Coords n)} {i : Coords n} {θ : OtherStages i S}
    {τ : Equiv.Perm (Fin n)} {a b : Fin S} (h : a < b) (r s : ℕ) :
    readPast H i θ τ a r ⊆ readPast H i θ τ b s := by
  intro v hv
  obtain ⟨vH,ne,early⟩ := mem_filter.mp hv
  exact mem_filter.mpr ⟨vH,ne,Or.inl ((early.elim (·.le) (fun e => e.1.le)).trans_lt h)⟩

theorem readPast_rank {H : Finset (Coords n)} {i : Coords n} {θ : OtherStages i S}
    {τ : Equiv.Perm (Fin n)} {b : Fin S} {r s : ℕ} (h : r ≤ s) :
    readPast H i θ τ b r ⊆ readPast H i θ τ b s := by
  intro v hv
  obtain ⟨vH,ne,early⟩ := mem_filter.mp hv
  exact mem_filter.mpr ⟨vH,ne,early.imp_right (fun e => ⟨e.1,e.2.trans_le h⟩)⟩

theorem _root_.Clock0905Private.MarkedOrder.val_other (r : Coords n) (k : Fin (n+2)) (v : Fin n) :
    (r.succAbove v).val < k.val ↔ v.val < (exchangeSlots (r,k)).1.val := by
  by_cases early : v.castSucc < r
  · rw [Fin.succAbove_of_castSucc_lt _ _ early]
    change v.val < r.val at early
    simp only [exchangeSlots]; split <;> dsimp <;> omega
  · rw [Fin.succAbove_of_le_castSucc _ _ (le_of_not_gt early)]
    change ¬v.val < r.val at early
    simp only [exchangeSlots]; split <;> dsimp <;> omega

theorem earlier_inserted (H : Finset (Coords n)) (i r : Coords n) (b : Fin S)
    (θ : OtherStages i S) (τ : Equiv.Perm (Fin n)) :
    earlier H (priorityKey (labelsAt i b θ) (insertRank i r τ)) i = readPast H i θ τ b r := by
  ext v; simp only [earlier,readPast,mem_filter,and_congr_right_iff]
  intro _
  by_cases e : v=i
  · subst v; simp
  · obtain ⟨z,hz⟩ := (finSuccAboveEquiv i).surjective ⟨v,e⟩
    have ve := congrArg Subtype.val hz
    change i.succAbove z = v at ve
    subst v
    have back : (finSuccAboveEquiv i).symm ⟨i.succAbove z,e⟩ = z := (finSuccAboveEquiv i).symm_apply_eq.mpr hz.symm
    simp [priorityKey,Prod.Lex.toLex_lt_toLex,labelsAt,e,back]
    rfl

theorem cut_erase_inserted (H : Finset (Coords n)) (i r : Coords n) (b j : Fin S)
    (θ : OtherStages i S) (τ : Equiv.Perm (Fin n)) (k : Fin (n+2)) :
    (cutSet H (labelsAt i b θ) (insertRank i r τ) j k).erase i =
      readPast H i θ τ j (exchangeSlots (r,k)).1.val := by
  ext v; by_cases e : v=i
  · subst v; simp [readPast]
  · obtain ⟨z,hz⟩ := (finSuccAboveEquiv i).surjective ⟨v,e⟩
    have ve := congrArg Subtype.val hz
    change i.succAbove z = v at ve
    subst v
    have back : (finSuccAboveEquiv i).symm ⟨i.succAbove z,e⟩ = z := (finSuccAboveEquiv i).symm_apply_eq.mpr hz.symm
    simp [cutSet,readPast,labelsAt,e,val_other,back]

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.rank_disintegrate
