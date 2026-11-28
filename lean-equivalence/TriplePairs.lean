import Preparing
import RegularToHalf

namespace FranklCyclic
open Finset
universe u v
variable {A : Type v} {Y Z : Type u} [Fintype A] [DecidableEq A] [Fintype Y] [DecidableEq Y]
  [Fintype Z] [DecidableEq Z]

abbrev TraceRows (A Y : Type*) := Finset (Finset A × Finset Y)

def TraceClosed (F : TraceRows A Y) : Prop :=
  ∀ p ∈ F, ∀ q ∈ F, (p.1 ∪ q.1, p.2 ∪ q.2) ∈ F

def insideFreq (F : TraceRows A Y) (x : A) : ℕ :=
  (F.filter fun p => x ∈ p.1).card

def outsideFreq (F : TraceRows A Y) (y : Y) : ℕ :=
  (F.filter fun p => y ∈ p.2).card

def traceLifts (F : TraceRows A Y) (π : Z → Y) : TraceRows A Z :=
  F.image fun p => (p.1, liftRow π p.2)

theorem liftRow_injective_of_surj (π : Z → Y) (hs : Function.Surjective π) :
    Function.Injective (liftRow π) := by
  intro B C eq
  ext y
  obtain ⟨z,rfl⟩ := hs y
  have he : z ∈ liftRow π B ↔ z ∈ liftRow π C := by rw [eq]
  simpa [liftRow] using he

theorem traceLift_injective (π : Z → Y) (hs : Function.Surjective π) :
    Function.Injective (fun p : Finset A × Finset Y => (p.1, liftRow π p.2)) := by
  rintro ⟨a,b⟩ ⟨c,d⟩ he
  exact Prod.ext (Prod.mk.inj he).1 (liftRow_injective_of_surj π hs (Prod.mk.inj he).2)

theorem traceLifts_card (F : TraceRows A Y) (π : Z → Y) (hs : Function.Surjective π) :
    (traceLifts F π).card = F.card := by
  rw [traceLifts, card_image_of_injective _ (traceLift_injective π hs)]

theorem traceLifts_in (F : TraceRows A Y) (π : Z → Y) (hs : Function.Surjective π) (x : A) :
    insideFreq (traceLifts F π) x = insideFreq F x := by
  rw [insideFreq, traceLifts, filter_image, card_image_of_injective _ (traceLift_injective π hs)]
  rfl

theorem traceLifts_out (F : TraceRows A Y) (π : Z → Y) (hs : Function.Surjective π) (z : Z) :
    outsideFreq (traceLifts F π) z = outsideFreq F (π z) := by
  rw [outsideFreq, traceLifts, filter_image, card_image_of_injective _ (traceLift_injective π hs)]
  simp [outsideFreq, liftRow]

theorem traceLifts_closed (F : TraceRows A Y) (π : Z → Y) (hF : TraceClosed F) :
    TraceClosed (traceLifts F π) := by
  intro P hp Q hq
  obtain ⟨p,hp0,rfl⟩ := mem_image.mp hp
  obtain ⟨q,hq0,rfl⟩ := mem_image.mp hq
  refine mem_image.mpr ⟨_,hF p hp0 q hq0,?_⟩
  apply Prod.ext
  · rfl
  · ext z
    simp [liftRow]

theorem traceLift_ne_coatom (π : Z → Y) (z : Z) (ht : ∃ w, w ≠ z ∧ π w = π z) (B : Finset Y) :
    liftRow π B ≠ coatom z := by
  rintro he
  obtain ⟨w, hw, hp⟩ := ht
  have hm : w ∈ liftRow π B := he ▸ (show w ∈ coatom z by simp [coatom,hw])
  have hz : z ∈ liftRow π B := by simpa [liftRow,hp] using hm
  rw [he] at hz
  simp [coatom] at hz

theorem traceLifts_full (F : TraceRows A Y) (π : Z → Y) (x : Finset A) (hf : (x,univ) ∈ F) :
    (x,univ) ∈ traceLifts F π := mem_image.mpr ⟨_,hf, by simp [liftRow]⟩

theorem traceLifts_root (F : TraceRows A Y) (π : Z → Y) (x : Finset A) (hf : (x,∅) ∈ F) :
    (x,∅) ∈ traceLifts F π := mem_image.mpr ⟨_,hf, by simp [liftRow]⟩

theorem liftRow_card_ge (π : Z → Y) (hs : Function.Surjective π) (B : Finset Y) :
    B.card ≤ (liftRow π B).card := by
  have h : B ⊆ (liftRow π B).image π := by
    intro y hy
    obtain ⟨z,rfl⟩ := hs y
    exact mem_image.mpr ⟨z,by simpa [liftRow] using hy,rfl⟩
  exact (card_le_card h).trans card_image_le

def traceEncode (p : Finset A × Finset Y) : Finset (A ⊕ Y) := p.1.disjSum p.2

theorem traceEncode_injective : Function.Injective (traceEncode (A := A) (Y := Y)) := by
  rintro ⟨a,b⟩ ⟨c,d⟩ h
  simpa [traceEncode] using h

theorem traceEncode_closed (F : TraceRows A Y) (hF : TraceClosed F) : Closed (F.image traceEncode) := by
  intro P hp Q hq
  obtain ⟨p,hp0,rfl⟩ := mem_image.mp hp
  obtain ⟨q,hq0,rfl⟩ := mem_image.mp hq
  refine mem_image.mpr ⟨_,hF p hp0 q hq0,?_⟩
  ext v
  cases v <;> simp [traceEncode]

theorem traceEncode_freq_in (F : TraceRows A Y) (x : A) :
    freq (F.image traceEncode) (Sum.inl x) = insideFreq F x := by
  rw [freq, filter_image, card_image_of_injective _ traceEncode_injective]
  simp [insideFreq, traceEncode]

theorem traceEncode_freq_out (F : TraceRows A Y) (y : Y) :
    freq (F.image traceEncode) (Sum.inr y) = outsideFreq F y := by
  rw [freq, filter_image, card_image_of_injective _ traceEncode_injective]
  simp [outsideFreq, traceEncode]

theorem traceEncode_card (p : Finset A × Finset Y) : (traceEncode p).card = p.1.card+p.2.card := by
  simp [traceEncode]

theorem traceEncode_full : traceEncode ((univ : Finset A), (univ : Finset Y)) = univ := by
  ext v
  cases v <;> simp [traceEncode]

theorem traceEncode_coatom_in (x : A) : traceEncode (coatom x, (univ : Finset Y)) = coatom (Sum.inl x) := by
  ext v
  cases v <;> simp [traceEncode,coatom]

theorem traceEncode_coatom_out (y : Y) : traceEncode ((univ : Finset A), coatom y) = coatom (Sum.inr y) := by
  ext v
  cases v <;> simp [traceEncode,coatom]

end FranklCyclic
