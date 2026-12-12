import Sync
import Pass05
namespace WP2
theorem edgeImpossible (x : Stats) (d : Decomposition x) (link : Links x d)
    (v : eligible x) (bad : ¬ 3*x.s < 2*x.N) :
    3*x.b + padding x.N ≠ 2*x.N := by
  intro edge
  obtain ⟨eq, hp, _⟩ := tightAtBoundary x d v bad edge
  have ha := alignTop x d link eq
  have hm := upperDiv d.rest d.rest eq (fun _ h => h)
  have hl : d.rest.length = link.fs.length := by
    rw [← link.profile, List.length_map]
  have hpos := List.length_pos_of_mem link.member
  omega

#print axioms edgeImpossible
end WP2
