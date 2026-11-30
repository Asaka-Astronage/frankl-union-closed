module

public import ScalarCell

@[expose] public section

namespace Frankl.Scalar

def On (l r : ℚ) := ∀ x : ℝ, (l : ℝ) ≤ x → x ≤ (r : ℝ) → ScalarAt x

theorem join {l m r : ℚ} (a : On l m) (b : On m r) : On l r := by
  intro x hx hy
  rcases le_total x (m:ℝ) with h | h
  · exact a x hx h
  · exact b x h hy

def chain (l r : ℚ) : List ℚ → Bool
  | [] => cellOK l r
  | m :: rest => cellOK l m && chain m r rest

theorem chain_sound {l r : ℚ} (cuts : List ℚ) (valid : chain l r cuts = true) : On l r := by
  induction cuts generalizing l with
  | nil => exact fun _ hx hy => cell_sound valid hx hy
  | cons m tail ih =>
    obtain ⟨left,right⟩ := Bool.and_eq_true_iff.mp valid
    exact join (fun _ h₁ h₂ => cell_sound left h₁ h₂) (ih right)

end Frankl.Scalar
