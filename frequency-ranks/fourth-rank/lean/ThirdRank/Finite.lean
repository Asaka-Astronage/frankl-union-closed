import Rank.Counts
import ThirdRank.ThirdTables

/-! The pair-budget and singleton estimates adapt Rank/Finite.lean to two
head points. Three transverse points suffice for a pair to be proper. -/

namespace NagelRank.Three
open Finset ThirdTable
variable {α : Type*} [DecidableEq α]

private def budget (t q d : ℕ) := d-(2^(t-1)+q)
private def otherBound (t q d s : ℕ) := 2^(2+q)*(t-1+budget t q d-s)/(1+s)
private def singleBound (t q d s : ℕ) := min (t*s) (s+otherBound t q d s-(t-1))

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
    (closed : Closed F) (tr : Transversal F L T) (h4 : 3 ≤ T.card)
    (outside : ((support F) \ T).card = 2+(L \ T).card)
    (cap : ∀ i ∈ T, ∑ S ∈ through T i, extra F L T S ≤ budget T.card (L \ T).card d) :
    ∃ s ≤ budget T.card (L \ T).card d,
      (∑ i ∈ T, extra F L T {i}) ≤ singleBound T.card (L \ T).card d s := by
  let e := extra F L T
  let t := T.card
  let q := (L \ T).card
  let B := budget t q d
  let H := 2^(2+q)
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

private theorem family_bound {F : Family α} {L T : Finset α} {d : ℕ}
    (closed : Closed F) (tr : Transversal F L T) (low : L ⊆ support F)
    (heads : ((support F) \ L).card = 2) (degrees : ∀ i ∈ L, degree F i ≤ d) :
    ∃ s ≤ budget T.card (L \ T).card d, F.card ≤ rowBound T.card (L \ T).card d s := by
  let t := T.card
  let q := (L \ T).card
  let B := budget t q d
  let e := extra F L T
  have cap (j) (hj : j ∈ T) : ∑ S ∈ through T j, e S ≤ B := by
    have z := incidence_extra tr degrees hj
    dsimp only [B,budget,t,q,e]; omega
  obtain ⟨weak,strong⟩ := residual_bounds e B cap
  have n0 := tr.empty_le
  rw [heads] at n0
  have row := total_extra tr
  change F.card = _ + ((2^t-1)+q) + ∑ S ∈ pieces T, e S at row
  have powPos : 0 < 2^t := by positivity
  have rows : F.card ≤ 4+2^t-1+q+∑ S ∈ pieces T, e S := by omega
  by_cases small : t ≤ 2
  · refine ⟨0,Nat.zero_le _,?_⟩
    change F.card ≤ rowBound t q d 0
    simp only [rowBound,ite_eq_left small]
    exact rows.trans (Nat.add_le_add_left weak _)
  have outside : ((support F) \ T).card = 2+q := by
    rw [card_sdiff_of_subset (tr.subset.trans low)]
    rw [card_sdiff_of_subset low] at heads
    dsimp [q]; rw [card_sdiff_of_subset tr.subset]
    have := card_le_card low; have := card_le_card tr.subset; omega
  obtain ⟨s,hs,hX⟩ := bound_singles closed tr (by omega : 3 ≤ t) outside cap
  refine ⟨s,hs,?_⟩
  change F.card ≤ rowBound t q d s
  simp only [rowBound,ite_eq_right small]
  have z := strong.trans (Nat.add_le_add_left hX _)
  change 2*(∑ S ∈ pieces T, e S) ≤ t*B+singleBound t q d s at z
  change F.card ≤ 4+2^t-1+q+(t*B+singleBound t q d s)/2
  omega

/-- Two rows with the same trace differ on a coordinate outside T. -/
private theorem split_coordinate {F : Family α} {T S : Finset α}
    (two : 1 < (cell F T S).card) :
    ∃ h ∈ support F \ T, ∃ A ∈ cell F T S, ∃ B ∈ cell F T S, h ∈ A ∧ h ∉ B := by
  obtain ⟨A,ha,B,hb,ne⟩ := one_lt_card.mp two
  have diff : ∃ h, ¬ (h ∈ A ↔ h ∈ B) := by
    by_contra! same
    exact ne (ext same)
  obtain ⟨h,hh⟩ := diff
  have ht : h ∉ T := by
    intro ht; apply hh
    have z := congrArg (fun s : Finset α => h ∈ s) ((mem_cell.mp ha).2.trans (mem_cell.mp hb).2.symm)
    simpa [ht] using Iff.of_eq z
  by_cases a : h ∈ A
  · exact ⟨h,mem_sdiff.mpr ⟨row_subset_support (mem_cell.mp ha).1 a,ht⟩,A,ha,B,hb,a,fun b => hh (iff_of_true a b)⟩
  · have b : h ∈ B := by by_contra hb; exact hh (iff_of_false a hb)
    exact ⟨h,mem_sdiff.mpr ⟨row_subset_support (mem_cell.mp hb).1 b,ht⟩,B,hb,A,ha,b,a⟩

private theorem union_in_pair {F : Family α} (closed : Closed F) {T A B : Finset α} {i j : α}
    (ha : A ∈ cell F T {i}) (hb : B ∈ cell F T {j}) : A ∪ B ∈ cell F T {i,j} := by
  obtain ⟨a,at'⟩ := mem_cell.mp ha
  obtain ⟨b,bt⟩ := mem_cell.mp hb
  exact mem_cell.mpr ⟨closed _ a _ b,by rw [union_inter_distrib_right,at',bt,singleton_union]⟩

/-- With fourteen rows all three residual incidences must be singleton rows.
Two of their split coordinates coincide, forcing a second row in a pair cell. -/
private theorem no_fourteen {F : Family α} {L T : Finset α} (closed : Closed F)
    (tr : Transversal F L T) (heads : ((support F) \ L).card = 2)
    (degrees : ∀ i ∈ L, degree F i ≤ 5) (tc : T.card=3) (qc : (L \ T).card=0)
    (rows : 14 ≤ F.card) : False := by
  classical
  have LT : L=T := Subset.antisymm (sdiff_eq_empty_iff_subset.mp (card_eq_zero.mp qc)) tr.subset
  subst L
  let e := extra F T T
  have cap (i) (it : i ∈ T) : ∑ S ∈ through T i, e S ≤ 1 := by
    have z := incidence_extra tr degrees it
    rw [tc,qc] at z; dsimp only [e]; omega
  have bounds := residual_bounds e 1 cap
  rw [tc] at bounds
  have n0 := tr.empty_le
  rw [heads] at n0
  have row := total_extra tr
  rw [tc,qc] at row
  change F.card = _ + ((2^3-1)+0) + ∑ S ∈ pieces T, e S at row
  have total : 3 ≤ ∑ i ∈ T, e {i} := by omega
  have pb (i) (it : i ∈ T) := (pair_budget T it e).trans (cap i it)
  have e1 (i) (it : i ∈ T) : e {i} ≤ 1 := (Nat.le_add_right ..).trans (pb i it)
  have full (i) (it : i ∈ T) : e {i}=1 := by
    have all := sum_le_sum (s:=T.erase i) (fun j hj => e1 j (mem_of_mem_erase hj))
    simp only [sum_const,nsmul_eq_mul,mul_one,card_erase_of_mem it,tc] at all
    have z := sum_erase_add T (fun j => e {j}) it
    have := e1 i it; omega
  have singletonSize (i) (it : i ∈ T) : 1 < (cell F T {i}).card := by
    have ord := ordinary_cell tr (singleton_subset_iff.mpr it) (singleton_nonempty i)
      (show ({i}:Finset α) ≠ T by intro z; have := congrArg card z; simp [tc] at this)
    change _ = 1+e {i} at ord; rw [full i it] at ord; omega
  have pairSize (i j) (it : i ∈ T) (jt : j ∈ T) (ne : i ≠ j) :
      (cell F T {i,j}).card = 1 := by
    have z := pb i it
    rw [full i it] at z
    have jt' : j ∈ T.erase i := mem_erase.mpr ⟨ne.symm,jt⟩
    have a := single_le_sum (f:=fun j => e {i,j}) (fun _ _ => Nat.zero_le _) jt'
    have zero : e {i,j}=0 := by omega
    have ord := ordinary_cell tr (insert_subset it (singleton_subset_iff.mpr jt)) (insert_nonempty i {j})
      (show ({i,j}:Finset α) ≠ T by intro z; have := congrArg card z; simp [ne,tc] at this)
    change _ = 1+e {i,j} at ord; simpa [zero] using ord
  let H := support F \ T
  have split (i : ↥T) : ∃ h : ↥H, ∃ A ∈ cell F T {i.val}, ∃ B ∈ cell F T {i.val}, h.val ∈ A ∧ h.val ∉ B := by
    obtain ⟨h,hh,rest⟩ := split_coordinate (singletonSize _ i.property)
    exact ⟨⟨h,hh⟩,rest⟩
  choose w A ha B hb yes no using split
  obtain ⟨i,j,ne,eq⟩ := Fintype.exists_ne_map_eq_of_card_lt w
    (show Fintype.card ↥H < Fintype.card ↥T by simp [H,tc,heads])
  have hbig := union_in_pair closed (ha i) (ha j)
  have hsmall := union_in_pair closed (hb i) (hb j)
  have diff : A i ∪ A j ≠ B i ∪ B j := by
    intro z
    have mem := z ▸ (mem_union_left (A j) (yes i))
    rcases mem_union.mp mem with a | b
    · exact no i a
    · exact no j (eq ▸ b)
  have two := one_lt_card.mpr ⟨_,hbig,_,hsmall,diff⟩
  rw [pairSize _ _ i.property j.property (fun h => ne (Subtype.ext h))] at two
  omega

theorem finite_equality {F : Family α} (closed : Closed F) {L T : Finset α} (tr : Transversal F L T)
    (low : L ⊆ support F) (heads : ((support F) \ L).card = 2) (many : 3 ≤ L.card)
    (d : ℕ) (degrees : ∀ i ∈ L, degree F i ≤ d) (dcap : d ≤ 22) (bad : 11*d ≤ 4*F.card) :
    T.card=3 ∧ (L \ T).card=0 ∧ d=4 ∧ F.card=11 := by
  obtain ⟨s,hs,rows⟩ := family_bound closed tr low heads degrees
  obtain ⟨i,it⟩ := tr.nonempty
  have inc := incidence_extra tr degrees it
  have base : 2^(T.card-1)+(L \ T).card ≤ d := (Nat.le_add_right ..).trans inc
  have sum : T.card+(L \ T).card=L.card := by
    rw [card_sdiff_of_subset tr.subset]; have := card_le_card tr.subset; omega
  obtain ⟨t,q,h | h⟩ := third_candidates (card_pos.mpr tr.nonempty) (sum ▸ many) base dcap hs
    (bad.trans (Nat.mul_le_mul_left 4 rows))
  · obtain ⟨rfl,rfl⟩ := h
    rw [t,q] at rows; norm_num [rowBound] at rows
    exact ⟨t,q,rfl,by omega⟩
  · obtain ⟨rfl,rfl⟩ := h
    exact (no_fourteen closed tr heads degrees t q (by omega)).elim

end NagelRank.Three
