import Pass01
namespace WP2
theorem upperDiv (rest upper : List Profile)
    (eq : 8 * mass rest = 5 * incidence rest)
    (sub : ∀ f ∈ upper, f ∈ rest) :
    mass upper = 5 * upper.length := by
  induction upper with
  | nil => simp [mass]
  | cons f fs ih =>
    obtain ⟨he, ha, hb, hc⟩ := allTight rest eq f (sub f (by simp))
    have ht := ih (fun g hg => sub g (List.mem_cons_of_mem _ hg))
    change rows f + mass fs = 5 * (fs.length + 1)
    unfold rows
    omega

#print axioms upperDiv
end WP2
