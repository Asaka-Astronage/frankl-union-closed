import CyclicReduction

namespace FranklCyclic
open Finset
variable {ι α : Type*} [DecidableEq ι] [DecidableEq α]

/-- A finite lower bound on a union, with the overlap paid for by ordered pairs. -/
theorem sum_card_le_union_add_overlap (I : Finset ι) (S : ι → Finset α) (K : ℕ)
    (hcap : ∀ i ∈ I, ∀ j ∈ I, i ≠ j → (S i ∩ S j).card ≤ K) :
    (∑ i ∈ I, (S i).card) ≤ (I.biUnion S).card + I.card^2*K := by
  induction I using Finset.induction_on with
  | empty => simp
  | @insert i I hi ih =>
    have hrest := ih fun j hj k hk => hcap _ (mem_insert_of_mem hj) _ (mem_insert_of_mem hk)
    have hnew : (S i ∩ I.biUnion S).card ≤ I.card*K := by
      rw [inter_biUnion]
      calc
        _ ≤ ∑ j ∈ I, (S i ∩ S j).card := card_biUnion_le
        _ ≤ ∑ _j ∈ I, K := by
          apply sum_le_sum
          intro j hj
          exact hcap i (mem_insert_self _ _) j (mem_insert_of_mem hj) (fun he => hi (he ▸ hj))
        _ = _ := by simp
    have hsum := card_union_add_card_inter (S i) (I.biUnion S)
    rw [sum_insert hi, biUnion_insert, card_insert_of_notMem hi]
    nlinarith

/-- Numerical comparison for principal layers and a collection of small mixed layers.
The same comparison can be used after restricting every layer to an event. -/
theorem dominant_layer_bounds (I J : Finset ι) (S : ι → Finset α) (K : ℕ)
    (hcap : ∀ i ∈ I, ∀ j ∈ I, i ≠ j → (S i ∩ S j).card ≤ K)
    (hsmall : ∀ j ∈ J, (S j).card ≤ K) :
    let U := I.biUnion S ∪ J.biUnion S
    (∑ i ∈ I, (S i).card) ≤ U.card + I.card^2*K ∧
    U.card ≤ (∑ i ∈ I, (S i).card) + J.card*K := by
  dsimp only
  constructor
  · exact (sum_card_le_union_add_overlap I S K hcap).trans
      (Nat.add_le_add_right (card_le_card subset_union_left) _)
  · calc
      _ ≤ (I.biUnion S).card + (J.biUnion S).card := card_union_le _ _
      _ ≤ (∑ i ∈ I, (S i).card) + (∑ j ∈ J, (S j).card) :=
        Nat.add_le_add card_biUnion_le card_biUnion_le
      _ ≤ (∑ i ∈ I, (S i).card) + J.card*K := by
        exact Nat.add_le_add_left (by simpa using sum_le_sum hsmall) _

def repeatRows (S : Finset α) (k : ℕ) : Finset (Fin k → α) :=
  Fintype.piFinset fun _ => S

theorem repeatRows_card (S : Finset α) (k : ℕ) : (repeatRows S k).card = S.card^k := by
  exact Fintype.card_piFinset_const _ _

theorem repeatRows_inter (S T : Finset α) (k : ℕ) :
    repeatRows S k ∩ repeatRows T k = repeatRows (S ∩ T) k := by
  ext w
  simp [repeatRows, Fintype.mem_piFinset, forall_and]

theorem repeatRows_event (S : Finset α) (k : ℕ) (j : Fin (k+1)) (P : α → Prop)
    [DecidablePred P] :
    ((repeatRows S (k+1)).filter fun w => P (w j)).card = (S.filter P).card * S.card^k := by
  classical
  let f : (Fin (k+1) → α) → α := fun w => w j
  let V := (repeatRows S (k+1)).filter fun w => P (w j)
  have hu : V ⊆ (S.filter P).biUnion (fun x => V.filter fun w => f w = x) := by
    intro w hw
    have hm := mem_filter.mp hw
    exact mem_biUnion.mpr ⟨w j, mem_filter.mpr ⟨Fintype.mem_piFinset.mp hm.1 j, hm.2⟩,
      mem_filter.mpr ⟨hw, rfl⟩⟩
  have hv : (S.filter P).biUnion (fun x => V.filter fun w => f w = x) ⊆ V := by
    intro w hw
    obtain ⟨_, _, h⟩ := mem_biUnion.mp hw
    exact (mem_filter.mp h).1
  have hdis : (↑(S.filter P) : Set α).PairwiseDisjoint (fun x => V.filter fun w => f w = x) := by
    intro x _ y _ hxy
    rw [Function.onFun, disjoint_left]
    intro w hx hy
    exact hxy ((mem_filter.mp hx).2.symm.trans (mem_filter.mp hy).2)
  have hcount (x : α) (hx : x ∈ S.filter P) :
      (V.filter fun w => f w = x).card = S.card^k := by
    have he : (V.filter fun w => f w = x) = (repeatRows S (k+1)).filter fun w => w j = x := by
      ext w
      simp only [V, f, mem_filter]
      obtain ⟨_, hp⟩ := mem_filter.mp hx
      grind
    rw [he]
    simpa [repeatRows] using Fintype.card_filter_piFinset_const_eq_of_mem S j (mem_filter.mp hx).1
  change V.card = _
  rw [Finset.Subset.antisymm hu hv, card_biUnion hdis, sum_congr rfl hcount]
  simp

/-- Counts of length-z product words meeting an arbitrary event can be compared to
the sum over dominant modes using just one-letter collision and overlap bounds. -/
theorem product_layer_bounds (I J : Finset ι) (S : ι → Finset α) (b z : ℕ)
    (P : (Fin z → α) → Prop) [DecidablePred P]
    (hcap : ∀ i ∈ I, ∀ j ∈ I, i ≠ j → (S i ∩ S j).card ≤ b)
    (hsmall : ∀ j ∈ J, (S j).card ≤ b) :
    let E := fun i => (repeatRows (S i) z).filter P
    let U := I.biUnion E ∪ J.biUnion E
    (∑ i ∈ I, (E i).card) ≤ U.card + I.card^2*b^z ∧
    U.card ≤ (∑ i ∈ I, (E i).card) + J.card*b^z := by
  apply dominant_layer_bounds
  · intro i hi j hj hne
    calc
      _ ≤ (repeatRows (S i) z ∩ repeatRows (S j) z).card :=
        card_le_card (inter_subset_inter (filter_subset _ _) (filter_subset _ _))
      _ = (S i ∩ S j).card^z := by rw [repeatRows_inter, repeatRows_card]
      _ ≤ b^z := Nat.pow_le_pow_left (hcap _ hi _ hj hne) _
  · intro j hj
    calc
      _ ≤ (repeatRows (S j) z).card := card_le_card (filter_subset _ _)
      _ = _ := repeatRows_card _ _
      _ ≤ b^z := Nat.pow_le_pow_left (hsmall _ hj) _

#print axioms product_layer_bounds
#print axioms repeatRows_event
end FranklCyclic
