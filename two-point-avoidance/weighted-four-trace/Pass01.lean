import Sharp
namespace WP2
theorem allTight (fs : List Profile)
    (eq : 8 * mass fs = 5 * incidence fs) :
    ∀ f ∈ fs, f.e = 1 ∧ f.a = 2 ∧ f.b = 1 ∧ f.c = 0 := by
  induction fs with
  | nil => simp
  | cons f fs ih =>
    change 8 * (rows f + mass fs) = 5 * (hits f + incidence fs) at eq
    have hf := localBound f
    have hs := sumBound fs
    intro g hg
    rcases List.mem_cons.mp hg with rfl | hg
    · exact rigid _ (by omega)
    · exact ih (by omega) g hg

#print axioms allTight
end WP2
