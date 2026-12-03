import Mathlib

/-! Two copies retain an unmarked position for every source bit. Overlaying
fixed masks commutes with taking a union; within-arm closure is a separate step. -/
namespace Overlay
variable {ι : Type*}

def encoded (x : Set ι) (m : Set (ι × Bool)) : Set (ι × Bool) :=
  {p | p.1 ∈ x ∨ p ∈ m}

def decoded (x : Set (ι × Bool)) : Set ι := {i | (i,false) ∈ x ∧ (i,true) ∈ x}

theorem recovers (x : Set ι) (m : Set (ι × Bool))
    (one : ∀ i, ¬((i,false) ∈ m ∧ (i,true) ∈ m)) :
    decoded (encoded x m) = x := by
  ext i
  change (i ∈ x ∨ (i,false) ∈ m) ∧ (i ∈ x ∨ (i,true) ∈ m) ↔ i ∈ x
  specialize one i
  tauto

theorem mask_injective (m : Set (ι × Bool))
    (one : ∀ i, ¬((i,false) ∈ m ∧ (i,true) ∈ m)) :
    Function.Injective (fun x : Set ι => encoded x m) := by
  intro x y e
  calc x = decoded (encoded x m) := (recovers x m one).symm
       _ = decoded (encoded y m) := congrArg decoded e
       _ = y := recovers y m one

theorem mixed (x y : Set ι) (m k : Set (ι × Bool)) :
    encoded x m ∪ encoded y k = encoded (x ∪ y) (m ∪ k) := by
  ext p
  simp only [Set.mem_union, encoded, Set.mem_ofPred_eq]
  tauto

def joins {α : Type*} (f g : Set (Set α)) : Set (Set α) :=
  {z | ∃ x ∈ f, ∃ y ∈ g, z = x ∪ y}

theorem image_mixed (f g : Set (Set ι)) (m k : Set (ι × Bool)) :
    joins ((fun x => encoded x m) '' f) ((fun y => encoded y k) '' g) =
      (fun z => encoded z (m ∪ k)) '' joins f g := by
  ext z
  constructor
  · rintro ⟨_,⟨x,hx,rfl⟩,_,⟨y,hy,rfl⟩,rfl⟩
    exact ⟨x ∪ y, ⟨x,hx,y,hy,rfl⟩, (mixed x y m k).symm⟩
  · rintro ⟨_,⟨x,hx,y,hy,rfl⟩,rfl⟩
    exact ⟨encoded x m, ⟨x,hx,rfl⟩, encoded y k, ⟨y,hy,rfl⟩, (mixed x y m k).symm⟩

theorem overlay_frequency (v target : ℚ) (hv : v < 1) :
    v + (1-v)*((target-v)/(1-v)) = target := by
  field_simp [show 1-v ≠ 0 by linarith]
  ring

/-- Per frame, 'a' and 'b' are the two variable-letter probabilities,
and 't' is the full-letter probability in the pooled list of codewords. -/
theorem pair_rate_barrier (a b t K : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (ht : 0 ≤ t) (hK : 0 ≤ K) (fair : 2*t+(a+b) ≤ 1) :
    (a+b)*(2-2*t-(a+b))-2*K*a*b ≥ (a+b)*(1-K/2) := by
  let h := a+b
  have hn : 0 ≤ h := by dsimp [h]; linarith
  have h1 : h ≤ 1 := by dsimp [h]; linarith
  have h2 : 0 ≤ h*(1-2*t-h) := mul_nonneg hn (by dsimp [h]; linarith)
  have h3 : 0 ≤ K*(a-b)^2 := mul_nonneg hK (sq_nonneg _)
  have h4 : 0 ≤ K*h*(1-h) := mul_nonneg (mul_nonneg hK hn) (by linarith)
  dsimp [h] at h2 h4
  nlinarith

end Overlay
