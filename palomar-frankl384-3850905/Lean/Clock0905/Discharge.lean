module

public import Clock0905.FinalSum
public import Clock0905.Batches
public import Clock0905.TailData.Floors

@[expose] public section

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data NodeBook WideVector
noncomputable section
set_option maxRecDepth 8000

theorem combine_batches {m n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)
    (lists : Fin m → List BookPart) (tabs : Fin m → Fin 123 → IntTable)
    (cover : (List.ofFn lists).flatten=allParts)
    (valid : ∀ k b, batchTest (lists k) b (tabs k b) = true)
    (sums : ∀ b, below (minus (ofTable columns[b].nodes) (constant 64)) (sigma (fun k => ofTable (tabs k b))) = true) :
    (∑ b : Fin 123, (nodal F G b columns[b].nodes.real - 64*(contexts F G b).size)) ≤ amount F G (physicalBook roundingBank) := by
  have a := sum_le_sum (s:=univ) (fun b _ => stage_batch F G (fun k => tabs k b) b 64 (sums b))
  have c := sum_le_sum (s:=univ) (fun k _ => batch_sound F G (lists k) (tabs k) (valid k))
  rw [sum_comm] at a
  rw [← total_batches F G lists cover]
  exact a.trans c

theorem finite_from_books (n : ℕ)
    (paid : ∀ (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F),
      (∑ b : Fin 123, (nodal F G b columns[b].nodes.real - 64*(contexts F G b).size)) ≤ amount F G (physicalBook roundingBank)) :
    FamilyBound (770181/2000000) (Fin (n+1)) := by
  intro F closed occupied
  obtain ⟨A,hA,nonempty⟩ := occupied
  letI : Nonempty ↥F := ⟨⟨A,hA⟩⟩
  by_cases one : F.card=1
  · exact singleton_frequent ⟨A,hA,nonempty⟩ one (by norm_num)
  have size : 1 < F.card := by have := F.card_pos.mpr ⟨A,hA⟩; omega
  by_contra no
  have fail (i : Coords n) (h : Frequent (770181/2000000) F i) : False := no ⟨i,h⟩
  obtain ⟨G⟩ := groups_exist F
  apply contradiction_of_checks F G roundingBank closed fail size _ (paid F G)
  intro b i j
  exact (columns[b]).physical columnAxes i j (commonRows b)[i] (allFloors b i) (by
    rw [columnStages]; exact commonRowsValid b i j)
end
end Frankl.Clock0905
