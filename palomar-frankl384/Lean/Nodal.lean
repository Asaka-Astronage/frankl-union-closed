module

public import CurveRounding
public import MixLaw

@[expose] public section

namespace Frankl.History
open Finset Real GridRounding
noncomputable section
variable {α Ω : Type*} [Fintype α] [DecidableEq α] [Fintype Ω]
variable (p : Law Ω) (A : Ω → Finset α) (P : Finset α) (i : α)

def roundedCell (h : Finset α) := cell (rate p A P i h) (rate_bounds p A P i h)
def coins (h : Finset α) := (roundedCell p A P i h).law
def nodes := (state p A P).mix (coins p A P i)
theorem coins_unbiased (h : Finset α) : (coins p A P i h).mean x=rate p A P i h :=
  Cell.mean_x _

theorem nodes_mean (g : N → ℝ) :
    (nodes p A P i).mean g = p.mean (fun w => (coins p A P i (obs A P w)).mean g) := by
  rw [nodes,Law.mix_mean,state,Law.map_mean]; rfl

theorem nodes_x : (nodes p A P i).mean x = p.mean (Law.indicator ∘ bit A i) := by
  rw [nodes,Law.mix_mean]
  simp only [coins_unbiased]
  exact Law.tower ..

theorem nodes_bounds : (nodes p A P i).mean lower ≤ input p A P i ∧
    input p A P i ≤ (nodes p A P i).mean upper := by
  simp only [nodes,Law.mix_mean]
  exact ⟨Law.mean_mono _ (fun h => (roundedCell p A P i h).input_bounds.1),
    Law.mean_mono _ (fun h => (roundedCell p A P i h).input_bounds.2)⟩

theorem nodes_profile {k b : ℕ} (mem : k∈Certificate.Data.activeProfiles) (stage : b<4) :
    input p A P i ≤ (nodes p A P i).mean (D k b) := by
  rw [nodes,Law.mix_mean]
  exact Law.mean_mono _ fun h => (roundedCell p A P i h).upper_profile mem stage

theorem nodes_near : (nodes p A P i).mean upper ≤ (nodes p A P i).mean lower+1/1000 := by
  rw [← (nodes p A P i).mean_const (1/1000),← Law.mean_add]
  exact Law.mean_mono _ fun n => by linarith only [(bracket n).2.2]

/-- Conditional rates after fixing a shorter observation have the same conditional
mean as the earlier true rate. Neither observation contains an auxiliary rounding coin. -/
theorem rate_tower {S Q : Finset α} (sub : S⊆Q) (k : Finset α) :
    (fiberLaw p A S k).mean (fun w => rate p A Q i (obs A Q w)) = rate p A S i k := by
  have t := p.tower_refine (obs A Q) (trace S) (Law.indicator ∘ bit A i) k
  rw [trace_refine A sub] at t
  exact t

def fiberNodes (S : Finset α) (k : Finset α) :=
  (fiberLaw p A S k).mix (fun w => coins p A P i (obs A P w))

theorem fiber_node_mean (S : Finset α) (k : Finset α) (g : N → ℝ) :
    (fiberNodes p A P i S k).mean g =
      (fiberLaw p A S k).mean (fun w => (coins p A P i (obs A P w)).mean g) := Law.mix_mean ..

theorem fiber_node_x {S : Finset α} (sub : S⊆P) (k : Finset α) :
    (fiberNodes p A P i S k).mean x = rate p A S i k := by
  rw [fiber_node_mean]; simp only [coins_unbiased]; exact rate_tower p A i sub k

theorem node_mixture (S : Finset α) :
    (state p A S).mix (fiberNodes p A P i S)= nodes p A P i := by
  apply Law.eq_of_mean; intro g
  rw [Law.mix_mean,nodes_mean]
  simp only [fiber_node_mean]
  exact Law.tower ..

theorem input_nonneg : 0 ≤ input p A P i := (state p A P).mean_nonneg (fun h =>
  binEntropy_nonneg (rate_bounds p A P i h).1 (rate_bounds p A P i h).2)

theorem input_le_log_two : input p A P i ≤ log 2 := by
  rw [← (state p A P).mean_const (log 2)]
  exact Law.mean_mono _ (fun _ => binEntropy_le_log_two)

end
end Frankl.History
#print axioms Frankl.History.fiber_node_x
#print axioms Frankl.History.node_mixture
