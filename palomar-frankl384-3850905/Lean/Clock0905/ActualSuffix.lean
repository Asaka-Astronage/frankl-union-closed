module

public import Clock0905.Low0905
public import Clock0905.MiddleKernel

@[expose] public section

namespace Frankl.Clock0905
open Finset History Real Frankl.Order
noncomputable section
variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F]

theorem absent_of_failure (i : Coords n) (failure : ¬Frequent (770181/2000000) F i) :
    (1229819/2000000:ℝ) ≤ (FamilyLaw.p F).mean (Law.indicator ∘ bit (FamilyLaw.member F) i) := by
  have eq : Law.indicator ∘ bit (FamilyLaw.member F) i =
      fun a : ↥F => 1 - (if i ∈ (a:Finset (Coords n)) then (1:ℝ) else 0) := by
    funext a; by_cases h : i∈(a:Finset (Coords n)) <;>
      simp [Function.comp_def,Law.indicator,bit,absent,FamilyLaw.member,h]
  rw [eq,Law.mean_sub,Law.mean_const,FamilyLaw.occurrence]
  obtain ⟨w⟩ := (inferInstance : Nonempty ↥F)
  have pos : (0:ℝ) < F.card := by exact_mod_cast F.card_pos.mpr ⟨w.val,w.property⟩
  have bound : ((F.filter (fun a => i∈a)).card:ℝ) ≤ (770181/2000000:ℝ)*F.card := by
    simpa only [Rat.cast_natCast,Rat.cast_mul,Rat.cast_div,Rat.cast_ofNat] using
      (Rat.cast_le (K:=ℝ)).mpr (le_of_not_gt failure)
  linarith only [(div_le_iff₀ pos).mpr bound]

abbrev suffixInput := input (FamilyLaw.p F) (FamilyLaw.member F)
def suffixGain (T : Finset (Coords n)) (i : Coords n) := newLowGain (FamilyLaw.p F) (FamilyLaw.member F) T i coefOne

structure Groups where
  high : Finset (Coords n)
  middle : List (Coords n)
  low : List (Coords n)
  cover : finish (finish high middle) low = univ
  midPath : Reads (fun T i => 9/100 < suffixInput F T i ∧ suffixInput F T i ≤ 38/100) high middle
  lowPath : Reads (fun T i => suffixInput F T i ≤ 9/100) (finish high middle) low
  highBound : ∀ i∈high, ∀ P ⊆ high, i ∉ P → 38/100 < suffixInput F P i

theorem groups_exist : Nonempty (Groups F) := by
  obtain ⟨H,M,L,full,mid,lo,high⟩ := three_groups (suffixInput F) univ (9/100) (38/100)
    (fun sub i => input_antitone _ _ sub i)
  exact ⟨⟨H,M,L,full,mid,lo,high⟩⟩

theorem Groups.low_steps (G : Groups F) (failure : ∀ i, ¬Frequent (770181/2000000) F i) :
    Reads (fun T i => Advances (FamilyLaw.p F) (FamilyLaw.member F) 1 T i (suffixGain F T i))
      (finish G.high G.middle) G.low := by
  apply reads_mono G.lowPath
  intro T i _ _ fresh hw
  apply newLow_advances _ _ _ _ (t:=159764857/50000000) (r:=25451121/20000000)
    (by simpa using clockParamsOne) clockOne_eq (by norm_num [FranklClipped.cutoff]) fresh _ hw
  rw [FamilyLaw.stage_mean]; exact absent_of_failure F i (failure i)

end
end Frankl.Clock0905
