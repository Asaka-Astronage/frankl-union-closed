module

public import Clock0905.FamilyCharge
public import Clock0905.CapCell

@[expose] public section

namespace Clock0905Private.PhysicalCharge
end Clock0905Private.PhysicalCharge
open Clock0905Private.PhysicalCharge

namespace Frankl.Clock0905
open Finset History Real
noncomputable section
variable {α : Type*} [Fintype α]
variable (F : Finset (Finset α)) [Nonempty ↥F]

theorem _root_.Clock0905Private.PhysicalCharge.given_push {Ω T K : Type*} [Fintype Ω] [Fintype T] [Fintype K]
    [DecidableEq T] [DecidableEq K] (p : Law Ω) (f : Ω → T) (g : T → K) (a : T → ℝ)
    (h : K) : ((p.map f).given g h).mean a = (p.given (g ∘ f) h).mean (a ∘ f) := by
  by_cases z : (p.map (g ∘ f)).mass h = 0
  · simp only [Law.given, Law.map_comp, z, ↓reduceDIte, Law.map_mean]
  · apply mul_left_cancel₀ z
    rw [← p.map_comp f g, Law.mean_given, Law.map_comp, Law.mean_given, Law.map_mean]
    rfl

/-- Histories before the designated read in the ambient decoding order. -/
def capGain [DecidableEq α] (P : Finset α) (i : α) (B : ℝ) :=
  (state (FamilyLaw.p F) (FamilyLaw.member F) P).mean fun h =>
    phi B (rate (FamilyLaw.p F) (FamilyLaw.member F) P i h)

/-- The endpoint atom seen without the designated coordinate at the shared cut. -/
def endpointMass [DecidableEq α] (P : Finset α) (i : α) :=
  (state (FamilyLaw.p F) (FamilyLaw.member F) P).mean fun h =>
    if rate (FamilyLaw.p F) (FamilyLaw.member F) P i h = 1 then 1 else 0

variable [LinearOrder α]

theorem _root_.Clock0905Private.PhysicalCharge.actual_gain (R : Finset α) {i : α} (hi : i ∈ R) (B : ℝ) :
    let p := (FamilyLaw.p F).map (readTrace F R)
    (p.map (past i)).mean (fun h => phi B (posterior p i h)) =
      capGain F (R.filter (· < i)) i B := by
  let f := readTrace F R
  let u := FamilyLaw.p F
  have obsEq : past i ∘ f = obs (FamilyLaw.member F) (R.filter (· < i)) := by
    funext A; ext v; simp [past,f,readTrace,obs,trace,FamilyLaw.member,and_assoc]
  have bitEq : absentBit i ∘ f = Law.indicator ∘ bit (FamilyLaw.member F) i := by
    funext A; by_cases h : i ∈ A.val <;>
      simp [Function.comp_def,absentBit,f,readTrace,hi,h,Law.indicator,bit,absent,FamilyLaw.member]
  dsimp only
  unfold posterior capGain state rate Law.rate
  change ((u.map f).map (past i)).mean (fun h => phi B (((u.map f).given (past i) h).mean (absentBit i))) = _
  simp_rw [given_push, obsEq, bitEq]
  rw [Law.map_comp,obsEq]

theorem forced_endpoint (R : Finset α) {i : α} (hi : i ∈ R) :
    ((FamilyLaw.p F).map (readTrace F R)).mean (forcedBit i) ≤ endpointMass F (R.erase i) i := by
  let u := FamilyLaw.p F
  let A := FamilyLaw.member F
  let P := R.erase i
  rw [Law.map_mean,endpointMass,state,Law.map_mean]
  apply Law.mean_mono
  intro a
  by_cases forced : forcedBit i (readTrace F R a) = 1
  · have allAbsent := (forced_iff i (readTrace F R a)).mp forced
    have eq (b : ↥F) (hb : obs A P b = obs A P a) : i ∉ b.val := by
      have e : (readTrace F R b).val.erase i = (readTrace F R a).val.erase i := by
        simpa [obs,trace,readTrace,A,P,FamilyLaw.member,erase_inter,inter_erase] using hb
      have h := allAbsent (readTrace F R b).val (readTrace F R b).property e
      simpa [readTrace,hi] using h
    have pos : 0 < (u.map (obs A P)).mass (obs A P a) := by
      apply lt_of_lt_of_le _ (u.mass_le_map _ a)
      change 0 < 1/(Fintype.card ↥F : ℝ)
      positivity
    have one : rate u A P i (obs A P a) = 1 := by
      unfold rate Law.rate
      rw [← (u.given (obs A P) (obs A P a)).mean_const 1]
      apply u.mean_of_given_positive _ _ pos
      intro b hb; simp [Function.comp_def,Law.indicator,bit,absent,A,FamilyLaw.member,eq b hb]
    change forcedBit i (readTrace F R a) ≤ if rate u A P i (obs A P a) = 1 then 1 else 0
    simp [forced,one]
  · change forcedBit i (readTrace F R a) ≤ ite _ _ _
    have zero : forcedBit i (readTrace F R a) = 0 := by unfold forcedBit at *; split at * <;> simp_all
    rw [zero]; split <;> norm_num

/-- Ordered charge for one cut with both terms evaluated on the original family.
The residual is the exact difference of the full and observed entropies. -/
theorem physical_charge (closed : Closed F) (R : Finset α) (B : α → ℝ)
    (hB : ∀ i, B i ∈ Set.Ico (0:ℝ) 1) :
    ∑ i ∈ R, (capGain F (R.filter (· < i)) i (B i) -
      endpointMass F (R.erase i) i * log (1+B i)) ≤
    log F.card - (state (FamilyLaw.p F) (FamilyLaw.member F) R).entropy := by
  let u := FamilyLaw.p F
  let f := readTrace F R
  let p := u.map f
  have h := family_charge F closed R B hB
  have dis := u.entropy_disintegration f
  have eq : (state u (FamilyLaw.member F) R).entropy = p.entropy := by
    change (u.map (obs (FamilyLaw.member F) R)).entropy = _
    rw [show obs (FamilyLaw.member F) R = Subtype.val ∘ f from rfl, ← Law.map_comp,
      Law.map_entropy_injective _ _ Subtype.val_injective]
  have full : u.entropy = log F.card := by simp [u,FamilyLaw.p,Law.entropy_uniform]
  apply le_trans _ (le_trans h (le_of_eq _))
  · apply sum_le_sum
    intro i hi
    rw [actual_gain F R hi]
    apply sub_le_sub_left
    apply mul_le_mul_of_nonneg_right (forced_endpoint F R hi)
    exact log_nonneg (by linarith [(hB i).1])
  · change p.mean _ = _
    rw [eq]; linarith only [dis,full]

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.physical_charge
