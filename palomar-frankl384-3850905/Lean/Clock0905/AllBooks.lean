module

public import Clock0905.CoreBook
public import Clock0905.TailData.Cash

@[expose] public section

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data NodeBook
noncomputable section

def physicalBook (K : RoundingBank) : NodeBook :=
  add (baseBook K)
    (add (all (fun i : Fin 2 => cutBook K clockTail (.boundary i) (bidIndex (.boundary i))))
    (add (all (fun i : Fin 77 => cutBook K clockTail (.inside i) (bidIndex (.inside i))))
    (add (all (fun i : Fin 72 => chargeBook K chargeRows[i])) (collect hingeRows (hingeBook K)))))

variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)
theorem book_nonpos (K : RoundingBank) (closed : Closed F) (fail : ∀ i, ¬Frequent (770181/2000000) F i) :
    (∑ b, commonAmount F G b) + amount F G (physicalBook K) + scalar (lowInput F G) (lowU F G) (lowTotal F G) ≤ 0 := by
  let D := midGain F G + lowTotal F G-lowInput F G
  have one (c : Cut) : amount F G (cutBook K clockTail c (bidIndex c)) + (c.price:ℝ)*D ≤ 0 :=
    (cut_book_paid K F G clockTail c (bidIndex c)).trans (certificate_cash F G closed fail c)
  have b1 := sum_nonpos (s:=univ) fun (i : Fin 2) _ => one (.boundary i)
  have b2 := sum_nonpos (s:=univ) fun (i : Fin 77) _ => one (.inside i)
  have ch := sum_nonpos (s:=univ) fun (i : Fin 72) _ => charge_paid K F G closed i
  have hinges (xs : List HingeRow) (sub : ∀ r∈xs, r∈hingeRows) :
      (xs.map (fun r => amount F G (hingeBook K r))).sum ≤ 0 := by
    induction xs with
    | nil => simp
    | cons r xs ih =>
      simp only [List.map_cons,List.sum_cons]
      exact add_nonpos (hinge_paid K F G r (sub r (by simp))) (ih (fun j hj => sub j (List.mem_cons_of_mem _ hj)))
  have bp : (budgetPrice:ℝ) = (∑ i : Fin 77, ((Cut.inside i).price:ℝ)) + ∑ i : Fin 2, ((Cut.boundary i).price:ℝ) := by
    unfold budgetPrice; rw [List.sum_ofFn,List.sum_ofFn]; push_cast; rfl
  have cp : (adaptivePrice:ℝ) = ∑ i : Fin 72, (chargeRows[i].price:ℝ) := by
    unfold adaptivePrice; rw [List.sum_ofFn]; push_cast; rfl
  simp only [sum_add_distrib,← sum_mul] at b1 b2
  simp only [sum_sub_distrib,← sum_mul] at ch
  have base := base_paid K F G closed fail
  change _ + _ + _ - (budgetPrice:ℝ)*D + (adaptivePrice:ℝ)*lowInput F G ≤ 0 at base
  rw [bp,cp] at base
  unfold physicalBook; simp only [amount_add,amount_all,amount_collect]
  linarith only [base,b1,b2,ch,hinges hingeRows (fun _ h => h)]

end
end Frankl.Clock0905
