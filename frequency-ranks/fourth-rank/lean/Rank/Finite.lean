import Rank.Counts
import Rank.Integer

namespace NagelRank
open Finset IntCheck
variable {α : Type*} [DecidableEq α]

private theorem pair_budget (T : Finset α) {i : α} (it : i ∈ T) (e : Finset α → ℕ) :
    e {i} + ∑ j ∈ T.erase i, e {i,j} ≤ ∑ S ∈ through T i, e S := by
  let pairs := (T.erase i).image (fun j => ({i,j} : Finset α))
  have inj : Set.InjOn (fun j => ({i,j} : Finset α)) (↑(T.erase i) : Set α) := by
    intro j hj k _ eq
    change ({i,j} : Finset α) = {i,k} at eq
    have hm : j ∈ ({i,k} : Finset α) := eq ▸ mem_insert_of_mem (mem_singleton_self j)
    simpa [((mem_erase.mp hj).1)] using hm
  have proper : {i} ∉ pairs := by
    intro hm
    obtain ⟨j,hj,eq⟩ := mem_image.mp hm
    have h : j ∈ ({i} : Finset α) := eq ▸ mem_insert_of_mem (mem_singleton_self j)
    exact (mem_erase.mp hj).1 (mem_singleton.mp h)
  have sub : insert {i} pairs ⊆ through T i := by
    intro S hs
    rcases mem_insert.mp hs with rfl | hs
    · simp [it]
    obtain ⟨j,hj,rfl⟩ := mem_image.mp hs
    exact mem_through.mpr ⟨mem_insert_self ..,insert_subset it (singleton_subset_iff.mpr (mem_erase.mp hj).2)⟩
  have h := sum_le_sum_of_subset (f:=e) sub
  simpa only [sum_insert proper,pairs,sum_image inj] using h

private theorem bound_singles {F : Family α} {L T : Finset α} {d : ℕ}
    (closed : Closed F) (tr : Transversal F L T) (h4 : 4 ≤ T.card)
    (outside : ((support F) \ T).card = 3+(L \ T).card)
    (cap : ∀ i ∈ T, ∑ S ∈ through T i, extra F L T S ≤ budget T.card (L \ T).card d) :
    ∃ s ≤ budget T.card (L \ T).card d,
      (∑ i ∈ T, extra F L T {i}) ≤ singleBound T.card (L \ T).card d s := by
  let e := extra F L T
  let t := T.card
  let q := (L \ T).card
  let B := budget t q d
  let H := 2^(3+q)
  obtain ⟨i,it,mx⟩ := T.exists_max_image (fun j => e {j}) tr.nonempty
  let s := e {i}
  have pb := (pair_budget T it e).trans (cap i it)
  change s + ∑ j ∈ T.erase i, e {i,j} ≤ B at pb
  have sg (j) (jt : j ∈ T) : (cell F T {j}).card = 1+e {j} := by
    apply ordinary_cell tr (singleton_subset_iff.mpr jt) (singleton_nonempty _)
    intro eq
    have hc := congrArg card eq; simp at hc; omega
  have ad (j) (jt : j ∈ T.erase i) :
      (1+s)*(1+e {j}) ≤ H*(1+e {i,j}) := by
    have ij := (mem_erase.mp jt).1
    have jm := (mem_erase.mp jt).2
    have small : ({i,j} : Finset α) ≠ T := by
      intro eq
      have hc := congrArg card eq
      simp [Ne.symm ij] at hc; omega
    have pair := ordinary_cell tr (insert_subset it (singleton_subset_iff.mpr jm) : ({i,j} : Finset α) ⊆ T)
      (insert_nonempty ..) small
    have z := cell_mul F closed T {i} {j}
    rw [sg i it,sg j jm,outside] at z
    simpa only [singleton_union,pair] using z
  have sums := sum_le_sum ad
  simp only [← mul_sum,sum_add_distrib,sum_const,nsmul_eq_mul,mul_one,card_erase_of_mem it] at sums
  let O := ∑ j ∈ T.erase i, e {j}
  change (1+s)*(t-1+O) ≤ H*(t-1+∑ j ∈ T.erase i, e {i,j}) at sums
  have R : t-1+O ≤ otherBound t q d s := by
    change t-1+O ≤ (H*(t-1+B-s))/(1+s)
    apply (Nat.le_div_iff_mul_le (by omega : 0 < 1+s)).2
    rw [mul_comm (t-1+O)]
    apply sums.trans
    exact Nat.mul_le_mul_left H (by omega)
  have total := sum_erase_add T (fun j => e {j}) it
  change O+s = _ at total
  change ∃ s ≤ B, (∑ j ∈ T, e {j}) ≤ singleBound t q d s
  refine ⟨s,Nat.le_trans (Nat.le_add_right ..) pb,le_min ?_ ?_⟩
  · change (∑ j ∈ T, e {j}) ≤ T.card * e {i}
    calc
      _ ≤ ∑ _j ∈ T, e {i} := Finset.sum_le_sum mx
      _ = _ := by simp
  · change (∑ j ∈ T, e {j}) ≤ s + otherBound t q d s - (t-1)
    omega

theorem finite_bound (F : Family α) (closed : Closed F) {L T : Finset α} (tr : Transversal F L T)
    (low : L ⊆ support F) (heads : ((support F) \ L).card = 3) (many : 4 ≤ L.card)
    (d : ℕ) (degrees : ∀ i ∈ L, degree F i ≤ d) (dcap : d ≤ 30) :
    4*F.card ≤ 13*d := by
  let t := T.card
  let q := (L \ T).card
  let B := budget t q d
  let e := extra F L T
  have pos : 1 ≤ t := card_pos.mpr tr.nonempty
  obtain ⟨i,it⟩ := tr.nonempty
  have inc := incidence_extra tr degrees it
  have dmin : 2^(t-1)+q ≤ d := (Nat.le_add_right ..).trans inc
  have tcap : t ≤ 5 := by
    by_contra! ht
    have h := Nat.pow_le_pow_right (by decide : 0 < 2) (show 5 ≤ t-1 by omega)
    omega
  have mq : t+q = L.card := by
    dsimp [t,q]; rw [card_sdiff_of_subset tr.subset]
    have := card_le_card tr.subset; omega
  have cap (j) (hj : j ∈ T) : ∑ S ∈ through T j, e S ≤ B := by
    have z := incidence_extra tr degrees hj
    dsimp only [B,budget,t,q,e]; omega
  obtain ⟨weak,strong⟩ := residual_bounds e B cap
  have n0 := tr.empty_le
  rw [heads] at n0
  have row := total_extra tr
  have rows : F.card ≤ firstRows t q + ∑ S ∈ pieces T, e S := by
    change F.card = _ + ((2^t-1)+q) + ∑ S ∈ pieces T, e S at row
    unfold firstRows; omega
  by_cases h3 : t ≤ 3
  · apply le_trans _ (small pos h3 (by omega : 4 ≤ t+q) dmin dcap)
    change _ ≤ 4 * (firstRows t q + t*B)
    exact Nat.mul_le_mul_left 4 (rows.trans (Nat.add_le_add_left weak _))
  have outside : ((support F) \ T).card = 3+q := by
    rw [card_sdiff_of_subset (tr.subset.trans low)]
    rw [card_sdiff_of_subset low] at heads
    have := card_le_card low; have := card_le_card tr.subset
    dsimp only [t] at mq; omega
  obtain ⟨s,hs,hX⟩ := bound_singles closed tr (by omega : 4 ≤ t) outside cap
  apply le_trans _ (large (by omega : 4 ≤ t) tcap dmin dcap hs)
  have bound := strong.trans (Nat.add_le_add_left hX _)
  change 2*(∑ S ∈ pieces T, e S) ≤ t*B+singleBound t q d s at bound
  change _ ≤ 4*(firstRows t q + (t*B+singleBound t q d s)/2)
  omega

end NagelRank
#print axioms NagelRank.finite_bound
