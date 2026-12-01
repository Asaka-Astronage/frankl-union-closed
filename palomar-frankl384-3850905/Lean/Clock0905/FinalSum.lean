module

public import Clock0905.AllBooks
public import Clock0905.TailData.Columns
public import Clock0905.FamilyTarget

@[expose] public section

namespace Clock0905Private.FinalSum
end Clock0905Private.FinalSum
open Clock0905Private.FinalSum

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data NodeBook
noncomputable section
set_option maxRecDepth 8000
def highFloor : ℤ := (List.ofFn (fun b : Fin 122 => columns[b.castSucc].floor-64)).sum
def midFloor := columns[Fin.last 122].floor-64
theorem highFloor_exact : highFloor = 14658525 := by decide +kernel
theorem midFloor_exact : midFloor = 120712 := by decide +kernel
theorem _root_.Clock0905Private.FinalSum.moment_total :
    (List.ofFn (fun b : Fin 122 => columns[b.castSucc].w.moment)).sum=0 ∧
    (List.ofFn (fun b : Fin 122 => columns[b.castSucc].w.second)).sum=0 ∧
    columns[Fin.last 122].w.moment=0 ∧ columns[Fin.last 122].w.second=0 := by decide +kernel

variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)
theorem _root_.Clock0905Private.FinalSum.moment_zero :
    (∑ b : Fin 123, ((columns[b].w.moment:ℝ)*fstMoment F G b + (columns[b].w.second:ℝ)*sndMoment F G b)) = 0 := by
  rw [Fin.sum_univ_castSucc]
  simp only [fst_same F G,snd_same F G,sum_add_distrib,← sum_mul,moment_total.2.2.1,moment_total.2.2.2,Int.cast_zero,zero_mul,add_zero]
  have a : (∑ b : Fin 122, (columns[b.castSucc].w.moment:ℝ))=0 := by
    have h := moment_total.1; rw [List.sum_ofFn] at h; exact_mod_cast h
  have d : (∑ b : Fin 122, (columns[b.castSucc].w.second:ℝ))=0 := by
    have h := moment_total.2.1; rw [List.sum_ofFn] at h; exact_mod_cast h
  rw [a,d]; ring

theorem margin_formula :
    (∑ b : Fin 123, ((columns[b].floor:ℝ)-64)*(contexts F G b).size) =
      14658525*((G.high.card:ℝ)/122) + 120712*(G.middle.length:ℝ) := by
  rw [Fin.sum_univ_castSucc]
  simp only [high_size,middle_size,← sum_mul]
  have hi : (∑ b : Fin 122, ((columns[b.castSucc].floor:ℝ)-64)) = 14658525 := by
    have e := highFloor_exact; unfold highFloor at e; rw [List.sum_ofFn] at e; exact_mod_cast e
  have mi : (columns[Fin.last 122].floor:ℝ)-64=120712 := by exact_mod_cast midFloor_exact
  rw [hi,mi]

theorem contradiction_of_checks (K : RoundingBank) (closed : Closed F) (fail : ∀ i, ¬Frequent (770181/2000000) F i)
    (size : 1 < F.card)
    (valid : ∀ (b : Fin 123) i j, (columns[b].floor:ℝ) ≤ columns[b].value columnAxes i j)
    (nodes : (∑ b : Fin 123, (nodal F G b columns[b].nodes.real - 64*(contexts F G b).size)) ≤ amount F G (physicalBook K)) : False := by
  have each (b : Fin 123) := integrate_floor F G columnAxes columns[b] fail (valid b)
  simp only [columnStages] at each
  have total := sum_le_sum (s:=univ) (fun b _ => each b)
  simp only [sum_add_distrib] at total
  have mom := moment_zero F G
  rw [sum_add_distrib] at mom
  have nonpos := book_nonpos F G K closed fail
  have coeff := margin_formula F G
  simp only [sub_mul,one_mul,sum_sub_distrib] at coeff
  rw [sum_sub_distrib] at nodes
  have price := low_floor F G
  have bound : 14658525*((G.high.card:ℝ)/122)+120712*(G.middle.length:ℝ)+9998*lowInput F G ≤ 0 := by
    linarith only [total,mom,nonpos,coeff,nodes,price]
  have eg := low_input_ge F G
  have hp : 0 ≤ (G.high.card:ℝ) := Nat.cast_nonneg _
  have mp : 0 ≤ (G.middle.length:ℝ) := Nat.cast_nonneg _
  have hz : G.high=∅ := card_eq_zero.mp (by exact_mod_cast (show (G.high.card:ℝ)=0 by linarith only [bound,eg,hp,mp]))
  have mz : G.middle=[] := List.length_eq_zero_iff.mp (by exact_mod_cast (show (G.middle.length:ℝ)=0 by linarith only [bound,eg,hp,mp]))
  have inp := total_input_eq F G
  unfold rawTotal at inp
  change _ + _ + lowInput F G = _ at inp
  simp only [hz,mz,highColumn,overRanks,sum_empty,mul_zero,sum_const_zero,cost,add_zero,zero_add] at inp
  have pos : 0 < Real.log (F.card:ℝ) := Real.log_pos (Nat.one_lt_cast.mpr size)
  linarith only [bound,inp,pos,hp,mp]
end
end Frankl.Clock0905
