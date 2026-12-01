import Rank.Size
import Rank.Finite

namespace NagelRank
open Finset

/-- The fourth largest point degree in a finite separating union-closed family
on at least seven support points is at least four thirteenths of its size. -/
theorem fourth_frequency {α : Type*} [DecidableEq α] (F : Family α)
    (closed : Closed F) (sep : Separates F) (size : 7 ≤ (support F).card) :
    4 * F.card ≤ 13 * fourth F := by
  by_contra! below
  obtain ⟨H,hs,h3,lo⟩ := exists_heads size
  let L := support F \ H
  have ls : L ⊆ support F := sdiff_subset
  have lc : L.card = (support F).card - 3 := by dsimp only [L]; rw [card_sdiff_of_subset hs,h3]
  have many : 4 ≤ L.card := by omega
  have heads : ((support F) \ L).card = 3 := by dsimp only [L]; rw [Finset.sdiff_sdiff_eq_self hs,h3]
  have ln : L.Nonempty := card_pos.mp (by omega)
  obtain ⟨i,hi⟩ := ln
  obtain ⟨A,ha,_⟩ := mem_biUnion.mp (ls hi)
  have small := size_bound F closed ⟨A,ha⟩ L heads (fun x hx => by
    have := lo x hx; omega)
  obtain ⟨T,tr⟩ := transversal_exists closed sep ls ⟨i,hi⟩
  have result := finite_bound F closed tr ls heads many (fourth F) lo (by omega)
  omega

end NagelRank
#print axioms NagelRank.fourth_frequency
