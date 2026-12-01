module

public import Clock0905.PrefixTail
public import Clock0905.CommonTail

@[expose] public section

namespace Frankl.Clock0905
open Finset History Frankl.Order Real
noncomputable section
variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (H : Finset (Coords n))
abbrev Slots (n : ℕ) := Fin (n+1) × Fin (n+2)

def tailRaw (menu : List PaidTable) (θ : Coords n → Fin 122) (σ : Ranks n)
    (j : Fin 122) (k : Fin (n+2)) (i : Coords n) :=
  let S := cutSet H θ σ j k
  let T := earlier H (priorityKey θ σ) i
  if i ∈ S then 0 else actualTail F (menuValue menu) S T i - input (FamilyLaw.p F) (FamilyLaw.member F) T i

def stageNet (menu : List PaidTable) (inside : Bool) (j b : Fin 122)
    (i : Coords n) (θ : OtherStages i 122) (τ : Equiv.Perm (Fin n)) :=
  slotMean n fun p => tailRaw F H menu (labelsAt i b θ) (insertRank i p.1 τ) j (if inside then p.2 else 0) i

theorem weighted_tail_budget (closed : Closed F) (menu : List PaidTable) (mid : GridValue)
    (hm : MiddleValue mid) (low : Finset (Coords n) → Coords n → ℝ) (M L : List (Coords n))
    (middle : Reads (fun _ _ => True) H M)
    (late : Reads (fun T i => Advances (FamilyLaw.p F) (FamilyLaw.member F) 1 T i (low T i)) (finish H M) L)
    (full : finish (finish H M) L = univ) (inside : Bool) (j : Fin 122) :
    (∑ b, clockLaw.mass b * overRanks H (stageNet F H menu inside j b)) +
      cost (midPay F mid) H M + cost low (finish H M) L ≤
      cost (input (FamilyLaw.p F) (FamilyLaw.member F)) H M +
      cost (input (FamilyLaw.p F) (FamilyLaw.member F)) (finish H M) L := by
  let μ := labelLaw (Coords n) clockLaw
  let U := Law.uniform (Ranks n)
  let V := Law.uniform (Fin (n+2))
  let f := fun θ σ (k : Fin (n+2)) i => tailRaw F H menu θ σ j (if inside then k else 0) i
  let cap := cost (input (FamilyLaw.p F) (FamilyLaw.member F)) H M +
      cost (input (FamilyLaw.p F) (FamilyLaw.member F)) (finish H M) L -
      cost (midPay F mid) H M - cost low (finish H M) L
  have fixed (θ σ k) : ∑ i∈H, f θ σ k i ≤ cap := by
    let cut := if inside then k else 0
    have h := fixed_tail_budget F closed H (cutSet H θ σ j cut) (priorityKey θ σ)
      (fun _ _ e => σ.injective (congrArg (fun z => (ofLex z).2) e)) (filter_subset ..)
      (cut_down H θ σ j cut) menu mid hm low M L middle late full
    change (∑ i∈H, f θ σ k i) + _ + _ ≤ _ at h
    dsimp only [cap]; linarith only [h]
  have eq : (∑ b, clockLaw.mass b * overRanks H (stageNet F H menu inside j b)) =
      μ.mean (fun θ => U.mean (fun σ => V.mean (fun k => ∑ i∈H, f θ σ k i))) := by
    have dis (i : Coords n) :
        μ.mean (fun θ => U.mean (fun σ => V.mean (fun k => f θ σ k i))) =
        clockLaw.mean (fun b => (labelLaw {v : Coords n // v ≠ i} clockLaw).mean fun θ =>
          (Law.uniform (Equiv.Perm (Fin n))).mean (stageNet F H menu inside j b i θ)) := by
      rw [split_labels clockLaw i]
      congr 1; funext b
      congr 1; funext θ
      rw [rank_disintegrate i]
      rfl
    calc
      _ = ∑ i∈H, clockLaw.mean (fun b => (labelLaw {v : Coords n // v ≠ i} clockLaw).mean fun θ =>
          (Law.uniform (Equiv.Perm (Fin n))).mean (stageNet F H menu inside j b i θ)) := by
            unfold overRanks Law.mean
            simp_rw [mul_sum]; rw [sum_comm]
      _ = ∑ i∈H, μ.mean (fun θ => U.mean (fun σ => V.mean (fun k => f θ σ k i))) := sum_congr rfl fun i _ => (dis i).symm
      _ = _ := by
        have move {Y : Type} [Fintype Y] (q : Law Y) (g : Coords n → Y → ℝ) :
            (∑ i∈H, q.mean (g i)) = q.mean (fun y => ∑ i∈H, g i y) := by
          unfold Law.mean; simp_rw [mul_sum]; exact sum_comm
        rw [move μ (fun i θ => U.mean (fun σ => V.mean (fun k => f θ σ k i)))]
        congr 1; funext θ
        rw [move U (fun i σ => V.mean (fun k => f θ σ k i))]
        congr 1; funext σ
        exact move V _
  have h := μ.mean_mono (fun θ => U.mean_mono (fun σ => V.mean_mono (fixed θ σ)))
  simp only [Law.mean_const] at h
  rw [eq]; dsimp only [cap] at h; linarith only [h]

variable (i : Coords n) (θ : OtherStages i 122) (τ : Equiv.Perm (Fin n))

def readInput (b : Fin 122) (r : ℕ) :=
  input (FamilyLaw.p F) (FamilyLaw.member F) (readPast H i θ τ b r) i

theorem raw_unread (hi : i ∈ H) (menu : List PaidTable) (j b : Fin 122) (p : Slots n) :
    tailRaw F H menu (labelsAt i b θ) (insertRank i p.1 τ) j p.2 i =
      if b < j ∨ b=j ∧ p.1.val < p.2.val then 0 else
        actualTail F (menuValue menu) (readPast H i θ τ j (exchangeSlots p).1.val)
          (readPast H i θ τ b p.1.val) i - readInput F H i θ τ b p.1.val := by
  let S := cutSet H (labelsAt i b θ) (insertRank i p.1 τ) j p.2
  have mem : i∈S ↔ b < j ∨ b=j ∧ p.1.val<p.2.val := by simp [S,cutSet,labelsAt,hi]
  unfold tailRaw
  change (if i∈S then 0 else _) = _
  simp only [mem,earlier_inserted]
  split_ifs with yes
  · rfl
  · have e : S = readPast H i θ τ j (exchangeSlots p).1.val := by
      rw [← cut_erase_inserted H i p.1 b j θ τ p.2]
      exact (erase_eq_of_notMem (mem.not.mpr yes)).symm
    change actualTail F _ S _ i - _ = _
    rw [e]; rfl

theorem stage_before (hi : i ∈ H) (menu : List PaidTable) (j b : Fin 122) (lt : b < j) (inside : Bool) :
    stageNet F H menu inside j b i θ τ = 0 := by
  unfold stageNet
  have e (p : Slots n) : tailRaw F H menu (labelsAt i b θ) (insertRank i p.1 τ) j
      (if inside then p.2 else 0) i = 0 := by
    simpa only [lt,true_or,ite_true] using raw_unread F H i θ τ hi menu j b (p.1,if inside then p.2 else 0)
  rw [show (fun p : Slots n => tailRaw F H menu (labelsAt i b θ) (insertRank i p.1 τ) j
      (if inside then p.2 else 0) i) = (fun _ => 0) from funext e]
  simp [slotMean]

theorem stage_current (hi : i ∈ H) (menu : List PaidTable) (j : Fin 121) {D C : Table0905} (profile : Fin 12)
    (base : ∀ Q, Q.mean (fun v => (D v:ℝ)) ≤ menuValue menu Q) (cert : CellSupport D C (menuValue menu)) :
    insideTerm F H i θ τ j D C profile ≤ stageNet F H menu true j.castSucc j.castSucc i θ τ := by
  apply (current_tail_paid F H i θ τ j D C profile _ base cert).trans_eq
  unfold stageNet; congr 1; funext p
  rw [if_pos rfl,raw_unread F H i θ τ hi]
  simp only [lt_irrefl,true_and,false_or]
  by_cases early : p.2 ≤ p.1.castSucc
  · simp only [early,ite_true,Nat.not_lt.mpr (show p.2.val ≤ p.1.val from early),ite_false]; rfl
  · simp [early,show p.1.val < p.2.val from Nat.lt_of_not_ge early]

/-- The future debit uses the usual read marginal, even though the shared
prefix and the read rank come from one common random permutation. -/
theorem stage_later (hi : i ∈ H) (menu : List PaidTable) (j b : Fin 122) (inside : Bool)
    (ord : if inside then j < b else j ≤ b) :
    stageNet F H menu inside j b i θ τ =
      (if inside then interiorTail F H i θ τ (menuValue menu) j b else boundaryTail F H i θ τ (menuValue menu) j b)
        - rankMean n (readInput F H i θ τ b) := by
  let P := readPast H i θ τ
  let gain := actualTail F (menuValue menu)
  let input := readInput F H i θ τ b
  have one (p : Slots n) := raw_unread F H i θ τ hi menu j b (p.1,if inside then p.2 else 0)
  have marginal (f : ℕ → ℝ) : slotMean n (fun p => f p.1.val) = rankMean n f := by
    simpa [rankMean] using slot_marginals (n:=n) f (fun _ => 0)
  cases inside with
  | false =>
    have h : j ≤ b := ord
    have z (p : Slots n) : (exchangeSlots (p.1,(0 : Fin (n+2)))).1.val = 0 := by simp [exchangeSlots]
    simp only [Bool.false_eq_true,ite_false,not_lt.mpr h,Fin.val_zero,Nat.not_lt_zero,and_false,or_self,z] at one ⊢
    unfold stageNet
    simp only [Bool.false_eq_true,ite_false,one]
    change slotMean n (fun p => gain (P j 0) (P b p.1.val) i - input p.1.val) = _
    rw [slot_sub,marginal input,marginal (fun r => gain (P j 0) (P b r) i)]
    rfl
  | true =>
    have h : j < b := ord
    simp only [ite_true,not_lt.mpr h.le,h.ne',false_and,or_self,ite_false] at one ⊢
    unfold stageNet
    simp only [ite_true,one]
    change slotMean n (fun p => gain (P j (exchangeSlots p).1.val) (P b p.1.val) i - input p.1.val) = _
    rw [slot_sub,marginal]
    rfl

end
end Frankl.Clock0905
