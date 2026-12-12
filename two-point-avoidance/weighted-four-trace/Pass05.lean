import Sync
import Pass04
namespace WP2
theorem alignTop (x : Stats) (d : Decomposition x) (link : Links x d)
    (eq : 8 * mass d.rest = 5 * incidence d.rest) :
    3 * link.fs.length + 3 ≤ x.m := by
  have ht : ∀ a ∈ link.fs, tightShape a.f := by
    intro a ha
    apply allTight d.rest eq a.f
    rw [← link.profile]
    exact List.mem_map.mpr ⟨a, ha, rfl⟩
  apply link.partner link.top.u
  intro a ha
  refine ⟨ht a ha, ?_⟩
  have h := link.transfer a ha (ht a ha) (ht link.top link.member)
  have h₁ := a.lt
  have h₂ := link.top.lt
  omega

#print axioms alignTop
end WP2
