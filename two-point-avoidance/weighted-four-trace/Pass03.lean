import Pass02
namespace WP2
theorem tightAtBoundary (x : Stats) (d : Decomposition x)
    (v : eligible x) (bad : ¬ 3*x.s < 2*x.N)
    (edge : 3*x.b + padding x.N = 2*x.N) :
    8 * mass d.rest = 5 * incidence d.rest ∧
    incidence d.rest + 12 = 4*x.m ∧ d.bottomSize = 2 := by
  have h := sumBound d.rest
  have h₁ := d.bottomBound
  have h₂ := d.total
  have h₃ := d.partners
  unfold eligible at v
  unfold padding at edge
  split at edge <;> try split at edge
  all_goals omega

#print axioms tightAtBoundary
end WP2
