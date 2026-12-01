module

public import Clock0905.PhysicalCharge
public import Clock0905.Triangle

@[expose] public section

namespace Clock0905Private.AverageCharge
end Clock0905Private.AverageCharge
open Clock0905Private.AverageCharge

namespace Frankl.Clock0905
open Finset History Real
noncomputable section

variable {α : Type*} [Fintype α] [LinearOrder α]
variable (F : Finset (Finset α)) [Nonempty ↥F]

theorem _root_.Clock0905Private.AverageCharge.phi_jensen {T : Type*} [Fintype T] (p : Law T) (f : T → ℝ) {B : ℝ}
    (hB : B ∈ Set.Ico (0:ℝ) 1) : phi B (p.mean f) ≤ p.mean (phi B ∘ f) := by
  let b := capBias B (p.mean f)
  have eq (x : ℝ) : gainAt x b = (log (1+b)-log (1-b))*x+log (1-b) := by unfold gainAt; ring
  calc
    _ = p.mean (fun i => gainAt (f i) b) := by
      change gainAt (p.mean f) b = _
      simp only [eq,Law.mean_add,Law.mean_smul,Law.mean_const]
    _ ≤ _ := p.mean_mono fun i => gain_le_phi hB ⟨(cap_bounds hB _).1,min_le_left ..⟩

theorem capGain_mono {P Q : Finset α} (hPQ : P ⊆ Q) (i : α) {B : ℝ}
    (hB : B ∈ Set.Ico (0:ℝ) 1) : capGain F P i B ≤ capGain F Q i B := by
  let u := FamilyLaw.p F
  let A := FamilyLaw.member F
  let x := Law.indicator ∘ bit A i
  have obsEq : trace P ∘ obs A Q = obs A P := by
    funext a; simp [Function.comp_def,obs,trace,inter_assoc,inter_eq_right.mpr hPQ]
  unfold capGain state rate Law.rate
  rw [← obsEq, Law.map_mean (f := obs A Q)]
  rw [← u.tower (trace P ∘ obs A Q) ((fun h => phi B ((u.given (obs A Q) h).mean x)) ∘ obs A Q)]
  apply Law.mean_mono; intro h
  rw [← u.tower_refine (obs A Q) (trace P) x h]
  exact phi_jensen _ _ hB

/-- Arbitrary injective priority keys give the decoding order for this
projection. All probabilities refer to the initial uniform family. -/
theorem priority_charge {β : Type*} [LinearOrder β] (key : α → β) (inj : Function.Injective key)
    (closed : Closed F) (R : Finset α) (B : α → ℝ) (hB : ∀ i, B i ∈ Set.Ico (0:ℝ) 1) :
    ∑ i ∈ R, (capGain F (R.filter (fun v => key v < key i)) i (B i) -
      endpointMass F (R.erase i) i * log (1+B i)) ≤
      log F.card - (state (FamilyLaw.p F) (FamilyLaw.member F) R).entropy := by
  let dec := (inferInstance : LinearOrder α).toDecidableEq
  let base : LinearOrder α := LinearOrder.lift' key inj
  let ord : LinearOrder α := { base with
    toDecidableEq := dec
    compare := fun a b => @compareOfLessAndEq α a b base.toLT (base.toDecidableLT a b) dec
    compare_eq_compareOfLessAndEq := fun _ _ => rfl }
  have h := @physical_charge α _ F _ ord closed R B hB
  exact h

end
end Frankl.Clock0905
