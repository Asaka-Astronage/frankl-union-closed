import Mathlib

set_option maxRecDepth 1000000

/-!
Bouchard, "Conjectures on union-closed families of sets", Graduate J. Math. 9 (2024) 51–59
(arXiv 2310.02482v2), Conjecture 3.3:
For any union-closed family A with base set [n] = ⋃A, if y ∈ [n] has maximum frequency and there is
z ∈ [n] with A = A_{y} ∪ A_{z}, then |A_{y}| ≥ 2 |A_{\underline{y}}|
(A_{y} = members containing y, A_{\underline{y}} = members not containing y).
We refute it with an explicit 33-member family on 6 points.
-/

/-- Bouchard's Conjecture 3.3, stated for families on `Fin n` whose base set is all of `Fin n`. -/
def BouchardConj33 : Prop :=
  ∀ (n : ℕ) (A : Finset (Finset (Fin n))),
    (∀ X ∈ A, ∀ Y ∈ A, X ∪ Y ∈ A) →          -- union-closed
    (∃ X ∈ A, X.Nonempty) →                   -- at least one nonempty member
    (∀ i : Fin n, ∃ X ∈ A, i ∈ X) →           -- base set ⋃A = [n]
    ∀ y : Fin n,
      (∀ x : Fin n, (A.filter (fun X => x ∈ X)).card ≤ (A.filter (fun X => y ∈ X)).card) →
      (∃ z : Fin n, ∀ X ∈ A, y ∈ X ∨ z ∈ X) →
      2 * (A.filter (fun X => y ∉ X)).card ≤ (A.filter (fun X => y ∈ X)).card

/-- Points: 0 = y, 1 = z, {2,3} = U, {4,5} = V. Rows: contain y or z; y → meets U; z → meets V. -/
def bouchardCE : Finset (Finset (Fin 6)) :=
  (Finset.univ : Finset (Finset (Fin 6))).filter
    (fun S => (0 ∈ S ∨ 1 ∈ S) ∧ (0 ∈ S → (2 ∈ S ∨ 3 ∈ S)) ∧ (1 ∈ S → (4 ∈ S ∨ 5 ∈ S)))


theorem bouchardCE_card : bouchardCE.card = 33 := by decide

theorem bouchardCE_unionClosed : ∀ X ∈ bouchardCE, ∀ Y ∈ bouchardCE, X ∪ Y ∈ bouchardCE := by
  decide

theorem bouchardCE_maxdeg :
    ∀ x : Fin 6, (bouchardCE.filter (fun X => x ∈ X)).card ≤
      (bouchardCE.filter (fun X => (0 : Fin 6) ∈ X)).card := by
  decide

theorem bouchardCE_cover : ∀ X ∈ bouchardCE, (0 : Fin 6) ∈ X ∨ (1 : Fin 6) ∈ X := by decide

theorem bouchardCE_base : ∀ i : Fin 6, ∃ X ∈ bouchardCE, i ∈ X := by decide

theorem bouchardCE_degrees :
    (bouchardCE.filter (fun X => (0 : Fin 6) ∈ X)).card = 21 ∧
    (bouchardCE.filter (fun X => (0 : Fin 6) ∉ X)).card = 12 := by decide

theorem not_bouchardConj33 : ¬ BouchardConj33 := by
  intro h
  have := h 6 bouchardCE bouchardCE_unionClosed
    ⟨Finset.univ, by decide, by decide⟩ bouchardCE_base 0 bouchardCE_maxdeg ⟨1, bouchardCE_cover⟩
  rw [bouchardCE_degrees.1, bouchardCE_degrees.2] at this
  omega

#print axioms not_bouchardConj33
