module

public import Conditioning
public import Peel
public import Mathlib.Logic.Equiv.Prod

@[expose] public section

namespace Frankl.Order
open Finset
noncomputable section

theorem sorted_reads {α β : Type*} [DecidableEq α] [LinearOrder β] (H : Finset α)
    (key : α → β) (inj : Function.Injective key) :
    ∃ xs : List α, finish ∅ xs=H ∧
      Reads (fun P i => P=H.filter (fun j => key j < key i)) ∅ xs := by
  classical
  induction H using Finset.strongInductionOn
  rename_i H ih
  rcases H.eq_empty_or_nonempty with h | ne
  · subst H; exact ⟨[],rfl,trivial⟩
  obtain ⟨i,hi,last⟩ := H.exists_max_image key ne
  obtain ⟨xs,cover,path⟩ := ih (H.erase i) (erase_ssubset hi)
  refine ⟨xs++[i],?_,?_⟩
  · rw [finish_append,cover,finish_cons,finish_nil,insert_erase hi]
  · rw [reads_append,cover]
    constructor
    · apply reads_mono path
      intro P v _ hv _ seen
      have vH : v∈H := by
        have : v∈H.erase i := cover ▸ (show v∈finish ∅ xs from mem_union_right _ (List.mem_toFinset.mpr hv))
        exact mem_of_mem_erase this
      rw [seen]; ext a; simp only [mem_filter,mem_erase]
      have notI (h : key a<key v) : a≠i := by rintro rfl; exact (not_lt_of_ge (last v vH)) h
      tauto
    · refine ⟨notMem_erase _ _,?_,trivial⟩
      ext a; simp only [mem_erase,mem_filter]
      constructor
      · rintro ⟨ne,mem⟩
        exact ⟨mem,lt_of_le_of_ne (last a mem) (fun h => ne (inj h))⟩
      · rintro ⟨mem,lt⟩
        exact ⟨fun e => lt.ne (congrArg key e),mem⟩

abbrev Labels (n : ℕ) := Fin n → Fin 96
abbrev Others {n : ℕ} (i : Fin n) := {j : Fin n // j≠i} → Fin 96

def place {n : ℕ} (i : Fin n) (b : Fin 96) (θ : Others i) : Labels n :=
  (Equiv.funSplitAt i (Fin 96)).symm (b,θ)

@[simp] theorem place_self {n : ℕ} (i : Fin n) (b : Fin 96) (θ : Others i) : place i b θ i=b := by
  simp [place]
theorem place_other {n : ℕ} (i : Fin n) (b : Fin 96) (θ : Others i) {j : Fin n} (ne : j≠i) :
    place i b θ j=θ ⟨j,ne⟩ := by simp [place,ne]

theorem split_average {n} (i : Fin n) (b : Fin 96) (f : Labels n → ℝ) :
    (Law.uniform (Labels n)).mean (fun θ => if θ i=b then f θ else 0) =
      (1/96)*(Law.uniform (Others i)).mean (fun θ => f (place i b θ)) := by
  classical
  let e := Equiv.funSplitAt i (Fin 96)
  have c := Fintype.card_congr e
  rw [Fintype.card_prod,Fintype.card_fin] at c
  unfold Law.mean Law.uniform
  rw [← mul_sum,← mul_sum,c,Nat.cast_mul,Nat.cast_ofNat]
  rw [← e.symm.sum_comp (fun θ => if θ i=b then f θ else (0:ℝ))]
  rw [Fintype.sum_prod_type]
  have inner (j : Fin 96) : (∑ θ : Others i, if (e.symm (j,θ)) i=b then f (e.symm (j,θ)) else 0) =
      if j=b then ∑ θ, f (place i b θ) else 0 := by
    change (∑ θ : Others i, if place i j θ i = b then f (place i j θ) else 0) = _
    simp only [place_self]; split_ifs with h
    · subst j; rfl
    · simp
  simp_rw [inner]
  simp only [Finset.sum_ite_eq',Finset.mem_univ,ite_true]
  ring

def before {n} (H : Finset (Fin n)) (θ : Labels n) (i : Fin n) :=
  H.filter (fun j => θ j < θ i ∨ θ j = θ i ∧ j < i)

def atBoundary {n} (H : Finset (Fin n)) (θ : Labels n) (j : ℕ) :=
  H.filter (fun v => (θ v).val<j)

def othersBoundary {n} (H : Finset (Fin n)) (i : Fin n) (θ : Others i) (j : ℕ) :=
  H.filter (fun v => ∃ ne : v≠i, (θ ⟨v,ne⟩).val<j)

theorem before_fresh {n} (H : Finset (Fin n)) (θ : Labels n) (i : Fin n) : i∉before H θ i := by
  simp [before]

theorem before_inside {n} (H : Finset (Fin n)) (θ : Labels n) (i : Fin n) : before H θ i ⊆ H := filter_subset .. 

theorem boundary_same {n} (H : Finset (Fin n)) (i : Fin n) (b : Fin 96)
    (θ : Others i) {j : ℕ} (le : j≤b) :
    atBoundary H (place i b θ) j = othersBoundary H i θ j := by
  ext v; simp only [atBoundary,othersBoundary,mem_filter,and_congr_right_iff]
  intro _
  by_cases eq : v=i
  · subst v; simp [not_lt_of_ge le]
  · simp [eq,place_other]

theorem previous_subset {n} (H : Finset (Fin n)) (i : Fin n) (b : Fin 96)
    (θ : Others i) {j : ℕ} (lt : (b:ℕ)<j) :
    before H (place i b θ) i ⊆ othersBoundary H i θ j := by
  intro v hv
  obtain ⟨mem,earlier⟩ := mem_filter.mp hv
  have ne : v≠i := fun eq => before_fresh H (place i b θ) i (eq ▸ hv)
  rw [place_self,place_other i b θ ne] at earlier
  exact mem_filter.mpr ⟨mem,ne,(show (θ ⟨v,ne⟩).val ≤ b by rcases earlier with h | ⟨h,_⟩; exact h.le; rw [h]).trans_lt lt⟩

theorem subsequent_superset {n} (H : Finset (Fin n)) (i : Fin n) (b : Fin 96)
    (θ : Others i) {j : ℕ} (le : j≤b) :
    othersBoundary H i θ j ⊆ before H (place i b θ) i := by
  intro v hv; obtain ⟨mem,ne,bound⟩ := mem_filter.mp hv
  apply mem_filter.mpr; refine ⟨mem,Or.inl ?_⟩
  rw [place_other i b θ ne,place_self]
  exact bound.trans_le le

theorem read_priority {n} (H : Finset (Fin n)) (θ : Labels n) :
    ∃ xs : List (Fin n), finish ∅ xs=H ∧ Reads (fun P i => P=before H θ i) ∅ xs := by
  let key := fun v : Fin n => toLex (θ v,v)
  have inj : Function.Injective key := fun _ _ h => congrArg (fun p => (ofLex p).2) h
  obtain ⟨xs,endp,read⟩ := sorted_reads H key inj
  refine ⟨xs,endp,reads_mono read ?_⟩
  intro P i _ _ _ h
  rw [h]; ext v
  simp only [mem_filter,before,and_congr_right_iff]
  intro _
  exact Prod.Lex.toLex_lt_toLex

end
end Frankl.Order
#print axioms Frankl.Order.split_average
#print axioms Frankl.Order.read_priority
