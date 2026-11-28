import TriplePairs

namespace FranklCyclic
open Finset

def lowTriple (i : Fin 3) : Finset (Finset (Fin 3)) :=
  insert univ ((coatom i).powerset)

def highTriple : Finset (Finset (Fin 3)) :=
  insert ∅ (univ.filter (fun S : Finset (Fin 3) => 2 ≤ S.card))

theorem lowTriple_closed (i : Fin 3) : Closed (lowTriple i) := by
  intro A hA B hB
  rcases mem_insert.mp hA with rfl|ha
  · simp [lowTriple]
  rcases mem_insert.mp hB with rfl|hb
  · simp [lowTriple]
  exact mem_insert_of_mem (mem_powerset.mpr (union_subset (mem_powerset.mp ha) (mem_powerset.mp hb)))

theorem highTriple_closed : Closed highTriple := by
  intro A hA B hB
  rcases mem_insert.mp hA with rfl|ha
  · simpa using hB
  exact mem_insert_of_mem (mem_filter.mpr ⟨mem_univ _,(mem_filter.mp ha).2.trans (card_le_card subset_union_left)⟩)

abbrev TripleIndex (l r : ℕ) := (Fin 3 × Fin l) ⊕ Fin r

def tripleTrace {l r : ℕ} : TripleIndex l r → Finset (Finset (Fin 3)) :=
  Sum.elim (fun p => lowTriple p.1) (fun _ => highTriple)

theorem tripleTrace_valid {l r : ℕ} (i : TripleIndex l r) :
    Closed (tripleTrace i) ∧ univ ∈ tripleTrace i ∧ (tripleTrace i).card=5 := by
  rcases i with ⟨s,j⟩|j
  · exact ⟨lowTriple_closed s, mem_insert_self _ _, by
      change (lowTriple s).card=5
      decide +revert⟩
  · exact ⟨highTriple_closed,by change univ ∈ highTriple; decide,by change highTriple.card=5; decide⟩

theorem tripleIndex_card (l r : ℕ) : Fintype.card (TripleIndex l r) = 3*l+r := by
  simp [TripleIndex,Fintype.card_sum,Fintype.card_prod]

theorem tripleTrace_mass (l r : ℕ) (s : Fin 3) :
    (∑ i : TripleIndex l r, freq (tripleTrace i) s) = 7*l+3*r := by
  have hl : (∑ a : Fin 3, freq (lowTriple a) s) = 7 := by decide +revert
  have hh : freq highTriple s = 3 := by decide +revert
  rw [Fintype.sum_sum_type, Fintype.sum_prod_type]
  simp only [tripleTrace, Sum.elim_inl, Sum.elim_inr, sum_const, card_univ,
     Fintype.card_fin, nsmul_eq_mul, hh]
  rw [← mul_sum,hl]
  simp only [Nat.cast_id]
  ring

theorem innerCube_counts (s : Fin 3) :
    (univ : Finset (Finset (Fin 3))).card = 8 ∧ freq univ s = 4 := by decide +revert

end FranklCyclic
