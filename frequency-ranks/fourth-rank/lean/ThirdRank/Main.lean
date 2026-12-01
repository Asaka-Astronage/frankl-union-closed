import ThirdRank.Scalar
import ThirdRank.Size
import ThirdRank.Equality

namespace NagelRank.Three
open Finset ThirdTable
variable {α : Type*} [DecidableEq α]

/-- The highest threshold reached by at least three distinct support points. -/
def third (F : Family α) : ℕ :=
  ((range (F.card + 1)).filter (fun k => 3 ≤ ((support F).filter (k ≤ degree F ·)).card)).sup id

private theorem heads {F : Family α} (hsize : 5 ≤ (support F).card) :
    ∃ H ⊆ support F, H.card = 2 ∧ ∀ x ∈ support F \ H, degree F x ≤ third F := by
  let s := (support F).filter (third F + 1 ≤ degree F ·)
  have hs : s.card ≤ 2 := by
    by_contra! bad
    obtain ⟨i,hi⟩ := card_pos.mp (show 0 < s.card by omega)
    have hk := ((mem_filter.mp hi).2).trans (degree_le_size i)
    have imp : third F + 1 ≤ third F := Finset.le_sup (f:=id)
      (show third F+1 ∈ (range (F.card + 1)).filter
        (fun k => 3 ≤ ((support F).filter (k ≤ degree F ·)).card) by
        exact mem_filter.mpr ⟨mem_range.mpr (by omega),bad⟩)
    omega
  obtain ⟨H,hsub,hsupp,hcard⟩ := exists_subsuperset_card_eq
    (show s ⊆ support F from filter_subset ..) hs (by omega)
  refine ⟨H,hsupp,hcard,?_⟩
  intro x hx
  obtain ⟨xm,hn⟩ := mem_sdiff.mp hx
  by_contra! h
  exact hn (hsub (mem_filter.mpr ⟨xm,h⟩))

theorem size_bound (F : Family α) (closed : Closed F) (L : Finset α)
    (heads : ((support F) \ L).card = 2) (rare : ∀ i ∈ L, 11*degree F i ≤ 4*F.card) :
    F.card ≤ 63 :=
  size_bound_of_products (fun _ hc => ⟨slope_nonneg hc,ThirdTable.product hc⟩)
    F closed L heads rare

private theorem tight {F : Family α} (closed : Closed F) (sep : Separates F)
    (size : 5 ≤ (support F).card) (lowFreq : 11*third F ≤ 4*F.card) :
    ∃ L ⊆ support F, Transversal F L L ∧ L.card=3 ∧ ((support F) \ L).card=2 ∧
      (∀ x ∈ L, degree F x ≤ third F) ∧ third F=4 ∧ F.card=11 := by
  obtain ⟨H,hs,h2,lo⟩ := heads size
  let L := support F \ H
  have ls : L ⊆ support F := sdiff_subset
  have lc : L.card = (support F).card-2 := by dsimp only [L]; rw [card_sdiff_of_subset hs,h2]
  have hd : ((support F) \ L).card=2 := by dsimp only [L]; rw [Finset.sdiff_sdiff_eq_self hs,h2]
  have cap := size_bound F closed L hd (fun x hx => by have := lo x hx; omega)
  obtain ⟨T,tr⟩ := transversal_exists closed sep ls (card_pos.mp (by omega))
  obtain ⟨tc,q,d,m⟩ := finite_equality closed tr ls hd (by omega) (third F) lo (by omega) lowFreq
  have eq : L=T := Subset.antisymm (sdiff_eq_empty_iff_subset.mp (card_eq_zero.mp q)) tr.subset
  rw [← eq] at tr tc
  exact ⟨L,ls,tr,tc,hd,lo,d,m⟩

theorem third_frequency (F : Family α) (closed : Closed F) (sep : Separates F)
    (size : 5 ≤ (support F).card) : 4*F.card ≤ 11*third F := by
  by_contra! bad
  obtain ⟨_,_,_,_,_,_,d,m⟩ := tight closed sep size bad.le
  omega

/-- Equality determines the family up to relabeling of its two head and three low points. -/
theorem third_equality {F : Family α} (closed : Closed F) (sep : Separates F)
    (size : 5 ≤ (support F).card) (eq : 4*F.card = 11*third F) :
    ∃ L ⊆ support F, L.card=3 ∧ ((support F) \ L).card=2 ∧
      F = ((support F) \ L).powerset ∪ (pieces L).image (((support F) \ L) ∪ ·) := by
  obtain ⟨L,ls,tr,lc,hd,lo,d,m⟩ := tight closed sep size eq.ge
  rw [d] at lo
  exact ⟨L,ls,lc,hd,four_structure closed tr lc hd lo m⟩

def equalityFamily : Family (Fin 5) :=
  let H : Finset (Fin 5) := {0,1}
  H.powerset ∪ (pieces (univ \ H)).image (H ∪ ·)

set_option maxRecDepth 20000 in
theorem equalityFamily_spec : Closed equalityFamily ∧ Separates equalityFamily ∧
    (support equalityFamily).card=5 ∧ equalityFamily.card=11 ∧ third equalityFamily=4 := by
  unfold Closed Separates
  refine ⟨?_,?_,?_,?_,?_⟩ <;> decide +kernel

end NagelRank.Three

#print axioms NagelRank.Three.size_bound
#print axioms NagelRank.Three.third_frequency
#print axioms NagelRank.Three.third_equality
#print axioms NagelRank.Three.equalityFamily_spec
