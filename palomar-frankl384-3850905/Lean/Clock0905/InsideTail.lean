module

public import Clock0905.FiberGrid

@[expose] public section

namespace Frankl.Clock0905
open Finset History
noncomputable section
variable {n : ℕ}
variable (F : Finset (Finset (Coords n))) [Nonempty ↥F] (H : Finset (Coords n))
variable (i : Coords n) (θ : OtherStages i 122) (τ : Equiv.Perm (Fin n))

abbrev GridValue := Law (Fin 233) → ℝ
def actualTail (value : GridValue) (S T : Finset (Coords n)) (i : Coords n) :=
  sharedValue (FamilyLaw.p F) (FamilyLaw.member F) value S T i

theorem paid_at_cut {P S T : Finset (Coords n)} (early : P ⊆ S) (late : S ⊆ T)
    {D C : Table0905} {value} (cert : CellSupport D C value) :
    nodePay F T i D + nodePay F P i C ≤ actualTail F value S T i := by
  simpa only [readLaw_nodePay,actualTail] using
    fiber_support (FamilyLaw.p F) (FamilyLaw.member F) early late i cert

theorem paid_base (S T : Finset (Coords n)) {D : Table0905} {value : GridValue}
    (base : ∀ Q, Q.mean (fun v => (D v:ℝ)) ≤ value Q) :
    nodePay F T i D ≤ actualTail F value S T i := by
  simpa only [readLaw_nodePay,actualTail] using
    fiber_base (FamilyLaw.p F) (FamilyLaw.member F) S T i base

def rankPay (j : Fin 122) (D : Table0905) := rankStat H i θ τ j (fun T => nodePay F T i D)

def insideTerm (j : Fin 121) (D C : Table0905) (profile : Fin 12) :=
  let pay := rankPay F H i θ τ
  (pay j.castSucc D - pay j.castSucc (costTable profile j.castSucc.castSucc))/2 +
    previousStat (fun t => pay t C) j.castSucc/2 -
    (pay j.succ (compensator D)-previousStat (fun t => pay t (compensator D)) j.castSucc)/8

/-- The rank of the cut ignores the designated coordinate. On the charged
triangle it is no later than the read rank. -/
theorem cut_rank_le (p : Fin (n+1) × Fin (n+2)) (h : p.2 ≤ p.1.castSucc) :
    (exchangeSlots p).1.val ≤ p.1.val := by
  change p.2.val ≤ p.1.val at h
  simp [exchangeSlots,h]

theorem current_tail_paid (j : Fin 121) (D C : Table0905) (profile : Fin 12) (value : GridValue)
    (base : ∀ Q, Q.mean (fun v => (D v:ℝ)) ≤ value Q) (cert : CellSupport D C value) :
    insideTerm F H i θ τ j D C profile ≤
      slotMean n (fun p => if p.2 ≤ p.1.castSucc then
        let P := readPast H i θ τ j.castSucc
        actualTail F value (P (exchangeSlots p).1.val) (P p.1.val) i -
          input (FamilyLaw.p F) (FamilyLaw.member F) (P p.1.val) i
        else 0) := by
  let b := j.castSucc
  let P := readPast H i θ τ
  let bonus := previousStat (fun t => rankPay F H i θ τ t C) b
  apply (physical_inside_triangle F H i θ τ j D profile bonus).trans
  apply Law.mean_mono; intro r; apply Law.mean_mono; intro k
  dsimp only
  split_ifs with before
  · apply sub_le_sub_right
    change nodePay F (P b r.val) i D + bonus ≤ actualTail F value (P b (exchangeSlots (r,k)).1.val) (P b r.val) i
    dsimp only [bonus,previousStat]
    split_ifs with first
    · rw [add_zero]; exact paid_base F i _ _ base
    · let a : Fin 122 := ⟨b.val-1,by omega⟩
      have hab : a < b := by change b.val-1 < b.val; omega
      let d := nodePay F (P b r.val) i D
      let v := actualTail F value (P b (exchangeSlots (r,k)).1.val) (P b r.val) i
      suffices rankMean n (fun u => nodePay F (P a u) i C) ≤ v-d by exact (le_sub_iff_add_le').mp this
      rw [← rank_constant n (v-d)]
      apply rank_mono; intro u _
      have h := paid_at_cut F i (readPast_stage (H:=H) (θ:=θ) (τ:=τ) hab u (exchangeSlots (r,k)).1.val)
        (readPast_rank (cut_rank_le (r,k) before)) cert
      exact (le_sub_iff_add_le').mpr h
  · rfl

theorem slot_marginals (f g : ℕ → ℝ) :
    slotMean n (fun p => f p.1.val + g (exchangeSlots p).1.val) = rankMean n f + rankMean n g := by
  have h := slot_past n f g (-1)
  simpa using h

def interiorTail (value : GridValue) (j b : Fin 122) :=
  slotMean n fun p => actualTail F value (readPast H i θ τ j (exchangeSlots p).1.val)
    (readPast H i θ τ b p.1.val) i

def boundaryTail (value : GridValue) (j b : Fin 122) :=
  rankMean n fun r => actualTail F value (readPast H i θ τ j 0) (readPast H i θ τ b r) i

theorem later_interior_paid {j b : Fin 122} (lt : j < b) {D C : Table0905} {value : GridValue}
    (cert : CellSupport D C value) :
    rankPay F H i θ τ b D + rankPay F H i θ τ j C ≤ interiorTail F H i θ τ value j b := by
  unfold rankPay rankStat
  rw [← slot_marginals]
  apply Law.mean_mono; intro r; apply Law.mean_mono; intro k
  exact paid_at_cut F i (Subset.rfl) (readPast_stage lt (exchangeSlots (r,k)).1.val r.val) cert

theorem later_boundary_paid (j : Fin 121) (b : Fin 122) (le : j.succ ≤ b)
    {D C : Table0905} {value : GridValue} (cert : CellSupport D C value) :
    rankPay F H i θ τ b D + rankPay F H i θ τ j.castSucc C ≤ boundaryTail F H i θ τ value j.succ b := by
  let P := readPast H i θ τ
  let bonus := rankPay F H i θ τ j.castSucc C
  have later (r : ℕ) : P j.succ 0 ⊆ P b r := by
    rcases le.eq_or_lt with eq|lt
    · subst b; exact readPast_rank (Nat.zero_le _)
    · exact readPast_stage lt _ _
  have each (r : ℕ) : nodePay F (P b r) i D + bonus ≤ actualTail F value (P j.succ 0) (P b r) i := by
    let diff := actualTail F value (P j.succ 0) (P b r) i - nodePay F (P b r) i D
    suffices bonus ≤ diff by linarith only [this]
    rw [← rank_constant n diff]
    apply rank_mono; intro s _
    exact (le_sub_iff_add_le').mpr (paid_at_cut F i
      (readPast_stage (Fin.castSucc_lt_succ (i:=j)) s 0) (later r) cert)
  have h := rank_mono (m:=n) (fun r _ => each r)
  have eq : rankMean n (fun r => nodePay F (P b r) i D + bonus) =
      rankPay F H i θ τ b D + bonus := by
    unfold rankPay rankStat rankMean
    simp only [sum_add_distrib,add_div,sum_const,card_range,nsmul_eq_mul,Nat.cast_add,Nat.cast_one]
    field_simp
    rfl
  rw [eq] at h
  exact h

end
end Frankl.Clock0905
