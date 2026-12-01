import Extension.Size
import Rank.Counts

namespace NagelRank.Five
open Finset
variable {α : Type*} [DecidableEq α]

def fifth (F : Family α) : ℕ :=
  ((range (F.card + 1)).filter (fun k => 5 ≤ ((support F).filter (k ≤ degree F ·)).card)).sup id

private theorem heads {F : Family α} (hsize : 9 ≤ (support F).card) :
    ∃ H ⊆ support F, H.card = 4 ∧ ∀ x ∈ support F \ H, degree F x ≤ fifth F := by
  let s := (support F).filter (fifth F + 1 ≤ degree F ·)
  have hs : s.card ≤ 4 := by
    by_contra! bad
    obtain ⟨i,hi⟩ := card_pos.mp (show 0 < s.card by omega)
    have hk := ((mem_filter.mp hi).2).trans (degree_le_size i)
    have imp : fifth F + 1 ≤ fifth F := Finset.le_sup (f:=id)
      (show fifth F+1 ∈ (range (F.card + 1)).filter
        (fun k => 5 ≤ ((support F).filter (k ≤ degree F ·)).card) by
        exact mem_filter.mpr ⟨mem_range.mpr (by omega),bad⟩)
    omega
  obtain ⟨H,hsub,hsupp,hcard⟩ := exists_subsuperset_card_eq
    (show s ⊆ support F from filter_subset ..) hs (by omega)
  refine ⟨H,hsupp,hcard,?_⟩
  intro x hx
  obtain ⟨xm,hn⟩ := mem_sdiff.mp hx
  by_contra! h
  exact hn (hsub (mem_filter.mpr ⟨xm,h⟩))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem table : ∀ t : Fin 7, ∀ q d : Fin 35, 1 ≤ t.val → 5 ≤ t.val+q.val →
    2^(t.val-1)+q.val ≤ d.val →
    5*(16+(2^t.val-1)+q.val+t.val*(d.val-(2^(t.val-1)+q.val))) ≤ 22*d.val := by
  decide +kernel

theorem fifth_frequency (F : Family α) (closed : Closed F) (sep : Separates F)
    (size : 9 ≤ (support F).card) : 5*F.card ≤ 22*fifth F := by
  by_contra! bad
  obtain ⟨H,hs,h4,lo⟩ := heads size
  let L := support F \ H
  have ls : L ⊆ support F := sdiff_subset
  have lc : L.card = (support F).card-4 := by dsimp only [L]; rw [card_sdiff_of_subset hs,h4]
  have hd : ((support F) \ L).card = 4 := by dsimp only [L]; rw [Finset.sdiff_sdiff_eq_self hs,h4]
  have ln : L.Nonempty := card_pos.mp (by omega)
  obtain ⟨v,hv⟩ := ln
  obtain ⟨A,ha,_⟩ := mem_biUnion.mp (ls hv)
  have mcap := size_bound F closed ⟨A,ha⟩ L hd (fun x hx => by have := lo x hx; omega)
  obtain ⟨T,tr⟩ := transversal_exists closed sep ls ⟨v,hv⟩
  let t := T.card
  let q := (L \ T).card
  let d := fifth F
  let B := d-(2^(t-1)+q)
  have tpos : 1 ≤ t := card_pos.mpr tr.nonempty
  have tq : t+q = L.card := by
    dsimp [t,q]; rw [card_sdiff_of_subset tr.subset]
    have := card_le_card tr.subset; omega
  obtain ⟨u,hu⟩ := tr.nonempty
  have inc := incidence_extra tr lo hu
  have low : 2^(t-1)+q ≤ d := (Nat.le_add_right ..).trans inc
  have dc : d < 35 := by dsimp [d]; omega
  have tc : t < 7 := by
    by_contra! big
    have z := Nat.pow_le_pow_right (by decide : 0 < 2) (show 6 ≤ t-1 by omega)
    omega
  have cap (j) (hj : j ∈ T) : ∑ S ∈ through T j, extra F L T S ≤ B := by
    have h := incidence_extra tr lo hj
    dsimp [B,t,q,d]; omega
  have ext := (residual_bounds _ B cap).1
  have n0 := tr.empty_le
  rw [hd] at n0
  have rows := total_extra tr
  have qd : q ≤ d := (Nat.le_add_left ..).trans low
  have many : 5 ≤ t+q := by omega
  have v := table ⟨t,tc⟩ ⟨q,lt_of_le_of_lt qd dc⟩ ⟨d,dc⟩ tpos many low
  change 5*(16+(2^t-1)+q+t*B) ≤ 22*d at v
  change _ ≤ t*B at ext
  change F.card = _ + ((2^t-1)+q) + _ at rows
  change 22*d < 5*F.card at bad
  omega

def equalityFamily : Family (Fin 9) :=
  let H : Finset (Fin 9) := {0,1,2,3}
  H.powerset ∪ (univ.filter (fun i : Fin 9 => 4 ≤ i.val)).image (fun i => univ.erase i)
    ∪ {univ}

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem equalityFamily_spec : Closed equalityFamily ∧ Separates equalityFamily ∧
    (support equalityFamily).card = 9 ∧ equalityFamily.card = 22 ∧ fifth equalityFamily = 5 := by
  unfold Closed Separates
  refine ⟨?_,?_,?_,?_,?_⟩ <;> decide +kernel

end NagelRank.Five
#print axioms NagelRank.Five.fifth_frequency
#print axioms NagelRank.Five.equalityFamily_spec
