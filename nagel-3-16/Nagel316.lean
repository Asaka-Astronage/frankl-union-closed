import Mathlib.Combinatorics.SetFamily.Compression.Down
import Mathlib.Data.Finset.NAry
import Mathlib.Tactic

/-! Ahlswede–Daykin, Bull. London Math. Soc. 11 (1979), 49–51, Theorem 2
in complementary form, and its application to Nagel's Question 3.16. -/

open Finset

namespace Nagel316

variable {α : Type*} [DecidableEq α]

private def proj (r : α) (A : Finset (Finset α)) := A.image (fun x => x.erase r)

private def both (r : α) (A : Finset (Finset α)) :=
  A.memberSubfamily r ∩ A.nonMemberSubfamily r

private lemma split_card (r : α) (A : Finset (Finset α)) :
    (proj r A).card + (both r A).card = A.card := by
  rw [proj, ← memberSubfamily_union_nonMemberSubfamily, both, card_union_add_card_inter,
    card_memberSubfamily_add_card_nonMemberSubfamily]

/-- Removing a coordinate commutes with taking mixed unions. -/
private lemma proj_join (r : α) (A B : Finset (Finset α)) :
    image₂ (· ∪ ·) (proj r A) (proj r B) ⊆ proj r (image₂ (· ∪ ·) A B) := by
  intro z hz
  obtain ⟨x, hx, y, hy, rfl⟩ := mem_image₂.mp hz
  obtain ⟨s, hs, rfl⟩ := mem_image.mp hx
  obtain ⟨t, ht, rfl⟩ := mem_image.mp hy
  exact mem_image.mpr ⟨s ∪ t, mem_image₂_of_mem hs ht, erase_union_distrib ..⟩

/-- A double left fibre and a right row missing the pivot give both lifts of the union. -/
private lemma both_join (r : α) (A B : Finset (Finset α)) :
    image₂ (· ∪ ·) (both r A) (B.nonMemberSubfamily r) ⊆
      both r (image₂ (· ∪ ·) A B) := by
  intro z hz
  obtain ⟨x, hx, y, hy, rfl⟩ := mem_image₂.mp hz
  obtain ⟨⟨hix, hrx⟩, hx', _⟩ := (by simpa [both] using hx :
    (insert r x ∈ A ∧ r ∉ x) ∧ x ∈ A ∧ r ∉ x)
  obtain ⟨hy', hry⟩ := mem_nonMemberSubfamily.mp hy
  have hr : r ∉ x ∪ y := by simp [hrx, hry]
  exact mem_inter.mpr ⟨mem_memberSubfamily.mpr
    ⟨by simpa [insert_union] using (mem_image₂_of_mem (f := (· ∪ ·)) hix hy'), hr⟩,
    mem_nonMemberSubfamily.mpr ⟨mem_image₂_of_mem hx' hy', hr⟩⟩

private theorem bound (s : Finset α) (A B : Finset (Finset α))
    (hs : ∀ x ∈ A, x ⊆ s) (h : ∀ x ∈ A, ∃ y ∈ B, Disjoint x y) :
    A.card ≤ (image₂ (· ∪ ·) A B).card := by
  classical
  induction s using Finset.induction_on generalizing A B with
  | empty =>
    by_cases ha : A.Nonempty
    · obtain ⟨x, hx⟩ := ha
      obtain ⟨y, hy, _⟩ := h x hx
      have hc : (image₂ (· ∪ ·) A B).Nonempty := ⟨_, mem_image₂_of_mem hx hy⟩
      have h1 : A ⊆ {∅} := fun z hz => by simpa using hs z hz
      simpa using (card_le_card h1).trans (by simpa using card_pos.mpr hc :
        ({∅} : Finset (Finset α)).card ≤ (image₂ (· ∪ ·) A B).card)
    · simp [Finset.not_nonempty_iff_eq_empty.mp ha]
  | insert r s hrs ih =>
    have hp : ∀ x ∈ proj r A, x ⊆ s := by
      intro x hx
      obtain ⟨t, ht, rfl⟩ := mem_image.mp hx
      intro i hi
      exact (mem_insert.mp (hs t ht (mem_of_mem_erase hi))).resolve_left (ne_of_mem_erase hi)
    have hd : ∀ x ∈ both r A, x ⊆ s := by
      intro x hx
      obtain ⟨hx', hrx⟩ := mem_nonMemberSubfamily.mp (mem_inter.mp hx).2
      exact hp x (mem_image.mpr ⟨x, hx', erase_eq_of_notMem hrx⟩)
    have h₁ := ih (proj r A) (proj r B) hp (by
      intro x hx
      obtain ⟨t, ht, rfl⟩ := mem_image.mp hx
      obtain ⟨y, hy, hty⟩ := h t ht
      exact ⟨y.erase r, mem_image_of_mem _ hy, hty.mono (erase_subset ..) (erase_subset ..)⟩)
    have h₂ := ih (both r A) (B.nonMemberSubfamily r) hd (by
      intro x hx
      obtain ⟨hix, _⟩ := mem_memberSubfamily.mp (mem_inter.mp hx).1
      obtain ⟨y, hy, hxy⟩ := h (insert r x) hix
      exact ⟨y, mem_nonMemberSubfamily.mpr ⟨hy,
        Finset.disjoint_left.mp hxy (mem_insert_self ..)⟩, hxy.mono_left (subset_insert ..)⟩)
    calc A.card = (proj r A).card + (both r A).card := (split_card r A).symm
         _ ≤ _ := add_le_add (h₁.trans (card_le_card (proj_join r A B)))
                    (h₂.trans (card_le_card (both_join r A B)))
         _ = _ := split_card r _

end Nagel316

variable {α : Type*} [Fintype α] [DecidableEq α]

theorem union_disjoint_partner (A B : Finset (Finset α))
    (h : ∀ X ∈ A, ∃ Y ∈ B, Disjoint X Y) :
    A.card ≤ (Finset.image₂ (· ∪ ·) A B).card :=
  Nagel316.bound univ A B (fun _ _ => subset_univ _) h

omit [Fintype α] in
/-- Inclusion maximality inside F supplies the disjoint witnesses, even for the
empty row. The existence of a nonempty member of F is needed in that case. -/
theorem disjoint_partner_of_maximal_intersecting (F E : Finset (Finset α))
    (hne : ∃ X ∈ F, X.Nonempty) (hEF : E ⊆ F)
    (hint : ∀ X ∈ E, ∀ Y ∈ E, (X ∩ Y).Nonempty)
    (hinc : ∀ D : Finset (Finset α), E ⊆ D → D ⊆ F →
      (∀ X ∈ D, ∀ Y ∈ D, (X ∩ Y).Nonempty) → D ⊆ E) :
    ∀ X ∈ F, X ∉ E → ∃ Y ∈ E, Disjoint X Y := by
  classical
  have extend (X : Finset α) (hx : X ∈ F) (hn : X.Nonempty)
      (hall : ∀ Y ∈ E, (X ∩ Y).Nonempty) : X ∈ E := by
    apply hinc (insert X E) (subset_insert ..) (insert_subset hx hEF) _ (mem_insert_self ..)
    intro Z hZ Y hY
    rcases mem_insert.mp hZ with rfl | hz
    · rcases mem_insert.mp hY with rfl | hy
      · simpa using hn
      · exact hall _ hy
    · rcases mem_insert.mp hY with rfl | hy
      · simpa [inter_comm] using hall _ hz
      · exact hint _ hz _ hy
  have hex : E.Nonempty := by
    by_contra hempty
    obtain ⟨X, hx, hn⟩ := hne
    exact hempty ⟨X, extend X hx hn (fun Y hy => (hempty ⟨Y, hy⟩).elim)⟩
  intro X hx hout
  by_cases hn : X.Nonempty
  · by_contra! hno
    exact hout (extend X hx hn (fun Y hy => not_disjoint_iff_nonempty_inter.mp (hno Y hy)))
  · obtain ⟨Y, hy⟩ := hex
    exact ⟨Y, hy, by simp [Finset.not_nonempty_iff_eq_empty.mp hn]⟩

-- The requested interface retains hne, already used in deriving hmax above.
set_option linter.unusedVariables false in
theorem nagel_316 (F : Finset (Finset α))
    (hU : ∀ X ∈ F, ∀ Y ∈ F, X ∪ Y ∈ F) (hne : ∃ X ∈ F, X.Nonempty)
    (E : Finset (Finset α)) (hEF : E ⊆ F)
    (hint : ∀ X ∈ E, ∀ Y ∈ E, (X ∩ Y).Nonempty)
    (hmax : ∀ X ∈ F, X ∉ E → ∃ Y ∈ E, Disjoint X Y) :
    F.card ≤ 2 * E.card := by
  have hbound := union_disjoint_partner (F \ E) E (by
    intro X hx
    exact hmax X (mem_sdiff.mp hx).1 (mem_sdiff.mp hx).2)
  have hsub : image₂ (· ∪ ·) (F \ E) E ⊆ E := by
    intro Z hZ
    obtain ⟨X, hx, Y, hy, rfl⟩ := mem_image₂.mp hZ
    by_contra hout
    obtain ⟨T, ht, hd⟩ := hmax _ (hU X (mem_sdiff.mp hx).1 Y (hEF hy)) hout
    exact (hint Y hy T ht).not_disjoint (hd.mono_left subset_union_right)
  have hout := hbound.trans (card_le_card hsub)
  have hsplit := card_sdiff_add_card_eq_card hEF
  omega

/-- The existential conclusion in Nagel's original question. -/
theorem nagel_316_exists (F : Finset (Finset α))
    (hU : ∀ X ∈ F, ∀ Y ∈ F, X ∪ Y ∈ F) (hne : ∃ X ∈ F, X.Nonempty) :
    ∃ E ⊆ F, (∀ X ∈ E, ∀ Y ∈ E, (X ∩ Y).Nonempty) ∧ F.card ≤ 2 * E.card := by
  classical
  let candidates := F.powerset.filter fun E => ∀ X ∈ E, ∀ Y ∈ E, (X ∩ Y).Nonempty
  have hm (E : Finset (Finset α)) : E ∈ candidates ↔
      E ⊆ F ∧ ∀ X ∈ E, ∀ Y ∈ E, (X ∩ Y).Nonempty := by simp [candidates]
  have he : ∅ ∈ candidates := (hm ∅).mpr (by simp)
  obtain ⟨E, hE, hcard⟩ := candidates.exists_max_image card ⟨∅, he⟩
  obtain ⟨hEF, hint⟩ := (hm E).mp hE
  apply Exists.intro E
  refine ⟨hEF, hint, nagel_316 F hU hne E hEF hint ?_⟩
  apply disjoint_partner_of_maximal_intersecting F E hne hEF hint
  intro D hed hdf hd
  exact (Finset.eq_of_subset_of_card_le hed (hcard D ((hm D).mpr ⟨hdf, hd⟩))).ge

#print axioms union_disjoint_partner
#print axioms disjoint_partner_of_maximal_intersecting
#print axioms nagel_316
#print axioms nagel_316_exists
