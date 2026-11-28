import TriplePairs

namespace FranklCyclic
open Finset
variable {I V : Type*} [Fintype I] [DecidableEq I] [DecidableEq V]

def gatePos (A : I → Finset V) (t : V) : Finset (I → V) :=
  Fintype.piFinset A \ Fintype.piFinset (fun i => (A i).erase t)

def gateSingle (A : I → Finset V) (t : V) (i : I) : Finset (I → V) :=
  Fintype.piFinset fun j => if j=i then {t} else (A j).erase t

def gateMany (A : I → Finset V) (t : V) : Finset (I → V) :=
  gatePos A t \ univ.biUnion (gateSingle A t)

theorem mem_gatePos (A : I → Finset V) (t : V) (w : I → V) :
    w ∈ gatePos A t ↔ (∀ i, w i ∈ A i) ∧ ∃ i, w i=t := by
  classical
  simp only [gatePos,mem_sdiff,Fintype.mem_piFinset,mem_erase]
  grind

theorem mem_gateSingle (A : I → Finset V) (t : V) (ht : ∀ i, t ∈ A i) (i : I) (w : I → V) :
    w ∈ gateSingle A t i ↔ (∀ j, w j ∈ A j) ∧ w i=t ∧ ∀ j, w j=t → j=i := by
  simp only [gateSingle,Fintype.mem_piFinset]
  constructor
  · intro h
    have hk (j : I) (hn : j ≠ i) : w j ≠ t ∧ w j ∈ A j := by
      simpa [hn] using h j
    have hi : w i=t := by simpa using h i
    refine ⟨fun j => ?_,hi, fun j he => by_contra fun hn => (hk j hn).1 he⟩
    by_cases he : j=i
    · simpa [he,hi] using ht i
    · exact (hk j he).2
  · rintro ⟨h,hi,hu⟩ j
    by_cases hj : j=i
    · simp [hj,hi]
    · simpa [hj] using (show w j ≠ t ∧ w j ∈ A j from ⟨fun he => hj (hu j he),h j⟩)

theorem gateSingle_sub (A : I → Finset V) (t : V) (ht : ∀ i, t ∈ A i) (i : I) :
    gateSingle A t i ⊆ gatePos A t := by
  intro w hw
  obtain ⟨h,hi,_⟩ := (mem_gateSingle A t ht i w).mp hw
  exact (mem_gatePos A t w).mpr ⟨h,i,hi⟩

theorem gateSingle_disj (A : I → Finset V) (t : V) (ht : ∀ i, t ∈ A i) {i j : I} (hn : i ≠ j) :
    Disjoint (gateSingle A t i) (gateSingle A t j) := by
  rw [disjoint_left]
  intro w hi hj
  exact hn (((mem_gateSingle A t ht j w).mp hj).2.2 i ((mem_gateSingle A t ht i w).mp hi).2.1)

theorem mem_gateMany (A : I → Finset V) (t : V) (ht : ∀ i, t ∈ A i) (w : I → V) :
    w ∈ gateMany A t ↔ (∀ i, w i ∈ A i) ∧ ∃ i j, i ≠ j ∧ w i=t ∧ w j=t := by
  simp only [gateMany,mem_sdiff,mem_gatePos,mem_biUnion,mem_univ,true_and,mem_gateSingle A t ht]
  grind

theorem gatePos_card (A : I → Finset V) (t : V) :
    (gatePos A t).card + ∏ i, ((A i).erase t).card = ∏ i, (A i).card := by
  have hs : Fintype.piFinset (fun i => (A i).erase t) ⊆ Fintype.piFinset A :=
    fun w hw => Fintype.mem_piFinset.mpr fun i => (mem_erase.mp (Fintype.mem_piFinset.mp hw i)).2
  have := card_sdiff_add_card_eq_card hs
  simpa [gatePos,Fintype.card_piFinset] using this

theorem gateSingle_card (A : I → Finset V) (t : V) (i : I) :
    (gateSingle A t i).card = ∏ j ∈ univ.erase i, ((A j).erase t).card := by
  rw [gateSingle,Fintype.card_piFinset]
  rw [← mul_prod_erase (univ : Finset I) _ (mem_univ i)]
  simp only [ite_true,card_singleton,one_mul]
  apply prod_congr rfl
  intro j hj
  simp [(mem_erase.mp hj).1]

theorem gateMany_card (A : I → Finset V) (t : V) (ht : ∀ i, t ∈ A i) :
    (gateMany A t).card + (∑ i, (gateSingle A t i).card) = (gatePos A t).card := by
  have hs : univ.biUnion (gateSingle A t) ⊆ gatePos A t := by
    intro w hw
    obtain ⟨i,_,hi⟩ := mem_biUnion.mp hw
    exact gateSingle_sub A t ht i hi
  have hd : (↑(univ : Finset I) : Set I).PairwiseDisjoint (gateSingle A t) :=
    fun _ _ _ _ h => gateSingle_disj A t ht h
  rw [gateMany,← card_biUnion hd]
  exact card_sdiff_add_card_eq_card hs

/-- Marking an event at one block amounts to changing only that block's alphabet. -/
theorem gatePos_filter (A : I → Finset V) (t : V) (P : V → Prop) [DecidablePred P] (j : I) :
    (gatePos A t).filter (fun w => P (w j)) = gatePos (Function.update A j ((A j).filter P)) t := by
  classical
  ext w
  simp only [mem_filter,mem_gatePos]
  constructor
  · rintro ⟨⟨hw,ht⟩,hp⟩
    refine ⟨fun i => ?_,ht⟩
    by_cases he : i=j
    · subst i; simpa using And.intro (hw j) hp
    · simpa [Function.update_of_ne he] using hw i
  · rintro ⟨hw,ht⟩
    have hp : w j ∈ A j ∧ P (w j) := by simpa using hw j
    refine ⟨⟨fun i => ?_,ht⟩,hp.2⟩
    by_cases he : i=j
    · simpa [he] using hp.1
    · simpa [Function.update_of_ne he] using hw i

theorem gateSingle_filter (A : I → Finset V) (t : V) (ht : ∀ i, t ∈ A i) (P : V → Prop)
    [DecidablePred P] (hp : P t) (j i : I) :
    (gateSingle A t i).filter (fun w => P (w j)) =
      gateSingle (Function.update A j ((A j).filter P)) t i := by
  classical
  have ht' (k : I) : t ∈ Function.update A j ((A j).filter P) k := by
    by_cases he : k=j
    · subst k; simp [ht,hp]
    · simpa [Function.update_of_ne he] using ht k
  ext w
  simp only [mem_filter,mem_gateSingle A t ht,mem_gateSingle _ t ht']
  constructor
  · rintro ⟨⟨hw,hi,hu⟩,h⟩
    refine ⟨fun k => ?_,hi,hu⟩
    by_cases he : k=j
    · subst k; simpa using And.intro (hw j) h
    · simpa [Function.update_of_ne he] using hw k
  · rintro ⟨hw,hi,hu⟩
    have h : w j ∈ A j ∧ P (w j) := by simpa using hw j
    refine ⟨⟨fun k => ?_,hi,hu⟩,h.2⟩
    by_cases he : k=j
    · simpa [he] using h.1
    · simpa [Function.update_of_ne he] using hw k

theorem gateMany_filter (A : I → Finset V) (t : V) (ht : ∀ i, t ∈ A i) (P : V → Prop)
    [DecidablePred P] (hp : P t) (j : I) :
    (gateMany A t).filter (fun w => P (w j)) =
      gateMany (Function.update A j ((A j).filter P)) t := by
  have h : ∀ (B C : Finset (I → V)), ((B \ C).filter (fun w => P (w j))) =
      B.filter (fun w => P (w j)) \ C.filter (fun w => P (w j)) := by
    intro B C
    ext w
    simp only [mem_filter,mem_sdiff]
    tauto
  simp only [gateMany, h,filter_biUnion,gatePos_filter,gateSingle_filter A t ht P hp]

end FranklCyclic
