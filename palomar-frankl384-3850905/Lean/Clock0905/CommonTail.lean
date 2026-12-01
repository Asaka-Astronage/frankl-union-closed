module

public import Clock0905.InsideTail

@[expose] public section

namespace Clock0905Private.CommonTail
end Clock0905Private.CommonTail
open Clock0905Private.CommonTail

namespace Frankl.Clock0905
open Finset History
noncomputable section
variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (H : Finset (Coords n))

/-- Tail mass in certificate units. Taking the smaller of the two averaged
experiments provides one witness simultaneously for both upper budgets. -/
def boundaryMass (v : GridValue) (j b : Fin 122) :=
  clockLaw.mass b * overRanks H (fun i θ τ => boundaryTail F H i θ τ v j b)

def interiorMass (v : GridValue) (j b : Fin 122) :=
  clockLaw.mass b * overRanks H (fun i θ τ => interiorTail F H i θ τ v j b)

def commonTail (v : GridValue) (j b : Fin 122) :=
  if hz : j.val = 0 then boundaryMass F H v j b else
    min (boundaryMass F H v j b) (interiorMass F H v ⟨j.val-1,by omega⟩ b)

theorem common_le_boundary (v : GridValue) (j b : Fin 122) :
    commonTail F H v j b ≤ boundaryMass F H v j b := by
  unfold commonTail; split_ifs <;> simp

theorem common_le_interior (v : GridValue) (j : Fin 121) (b : Fin 122) :
    commonTail F H v j.succ b ≤ interiorMass F H v j.castSucc b := by
  simp only [commonTail,Fin.val_succ,Nat.add_one_ne_zero,↓reduceDIte,Nat.add_sub_cancel]
  exact min_le_right ..

theorem _root_.Clock0905Private.CommonTail.mean_over_mono {f g : (i : Coords n) → OtherStages i 122 → Equiv.Perm (Fin n) → ℝ}
    (h : ∀ i θ τ, f i θ τ ≤ g i θ τ) : overRanks H f ≤ overRanks H g :=
  sum_le_sum fun i _ => Law.mean_mono _ fun θ => Law.mean_mono _ (h i θ)

theorem common_nonneg {v : GridValue} (pos : ∀ Q, 0 ≤ v Q) (j b : Fin 122) :
    0 ≤ commonTail F H v j b := by
  have base (P T : Finset (Coords n)) (i : Coords n) : 0 ≤ actualTail F v P T i := by
    unfold actualTail sharedValue
    apply Law.mean_nonneg; intro k; exact pos _
  have mean0 (f : ℕ → ℝ) (ok : ∀ r, 0 ≤ f r) : 0 ≤ rankMean n f := by
    rw [← rank_constant n 0]; exact rank_mono fun r _ => ok r
  have bd : 0 ≤ boundaryMass F H v j b := mul_nonneg (clockLaw.nonneg b)
    (sum_nonneg fun i _ => Law.mean_nonneg _ fun θ => Law.mean_nonneg _ fun τ =>
      mean0 _ fun r => base _ _ _)
  have ip (a b : Fin 122) (i : Coords n) (θ : OtherStages i 122) (τ : Equiv.Perm (Fin n)) :
      0 ≤ interiorTail F H i θ τ v a b := by
    unfold interiorTail slotMean
    apply Law.mean_nonneg; intro r; apply Law.mean_nonneg; intro k; exact base _ _ _
  have ins (a : Fin 122) : 0 ≤ interiorMass F H v a b := mul_nonneg (clockLaw.nonneg b)
    (sum_nonneg fun i _ => Law.mean_nonneg _ fun θ => Law.mean_nonneg _ fun τ =>
      ip a b i θ τ)
  unfold commonTail; split_ifs
  · exact bd
  · exact le_min bd (ins _)

theorem _root_.Clock0905Private.CommonTail.weight_cancel (b : Fin 122) (x : ℝ) :
    columnWeight length0905 length0905_pos b * (x/122) = clockLaw.mass b * x := by
  unfold columnWeight; simp [clockLaw]; ring

/-- A single tail variable covers every offer, including after weights and
the actual high-coordinate multiplicity are applied. -/
theorem shared_affineTail (j : Fin 121) (b : Fin 122) (le : j.succ ≤ b)
    {D C : Table0905} {v : GridValue} (cert : CellSupport D C v) :
    columnWeight length0905 length0905_pos b *
      (gridMarginal F H b D + gridMarginal F H j.castSucc C) ≤ commonTail F H v j.succ b := by
  have lt : j.castSucc < b := (Fin.castSucc_lt_succ (i:=j)).trans_le le
  have eq : columnWeight length0905 length0905_pos b *
      (gridMarginal F H b D + gridMarginal F H j.castSucc C) =
      clockLaw.mass b * overRanks H (fun i θ τ =>
        rankPay F H i θ τ b D + rankPay F H i θ τ j.castSucc C) := by
    unfold gridMarginal
    rw [← add_div,weight_cancel]; simp [overRanks,rankPay,Law.mean_add,sum_add_distrib]
  rw [eq]
  simp only [commonTail,Fin.val_succ,Nat.add_one_ne_zero,↓reduceDIte,Nat.add_sub_cancel]
  apply le_min
  · exact mul_le_mul_of_nonneg_left
      (mean_over_mono H fun i θ τ => later_boundary_paid F H i θ τ j b le cert) (clockLaw.nonneg b)
  · exact mul_le_mul_of_nonneg_left
      (mean_over_mono H fun i θ τ => later_interior_paid F H i θ τ lt cert) (clockLaw.nonneg b)

theorem shared_affineTail_zero (b : Fin 122) {D : Table0905} {v : GridValue}
    (base : ∀ Q, Q.mean (fun k => (D k:ℝ)) ≤ v Q) :
    columnWeight length0905 length0905_pos b * gridMarginal F H b D ≤ commonTail F H v 0 b := by
  rw [gridMarginal,weight_cancel]
  simp only [commonTail,Fin.val_zero,dite_true]
  apply mul_le_mul_of_nonneg_left _ (clockLaw.nonneg b)
  apply mean_over_mono; intro i θ τ
  exact rank_mono fun r _ => paid_base F i _ _ base

end
end Frankl.Clock0905
