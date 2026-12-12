import Bridge
namespace Real4
def demo : Family where
  keys := [1]
  unique := by decide
  positive := by simp
  bottomEmpty := false
  cell := fun _ _ => 1
  bit := by simp
  occupied := by intro a ha; exact ⟨0,by decide,rfl⟩
  top := 1
  present := by decide
  greatest := by simp
theorem closedDemo : UC demo := by
  have mask : ∀ i j : Fin 16, i.val ||| j.val < 16 := by decide
  intro a i b j h k
  simp [mem,demo] at h k ⊢
  split at h <;> split at k
  · subst_vars; decide
  · obtain ⟨rfl,hj⟩ := k
    subst_vars
    exact ⟨rfl,mask 15 ⟨j,hj⟩⟩
  · obtain ⟨rfl,hi⟩ := h
    subst_vars
    exact ⟨rfl,mask ⟨i,hi⟩ 15⟩
  · obtain ⟨rfl,hi⟩ := h
    obtain ⟨rfl,hj⟩ := k
    exact ⟨rfl,mask ⟨i,hi⟩ ⟨j,hj⟩⟩
theorem populated : ∃ x, Realizes x ∧ WP2.eligible x :=
  ⟨⟨17,16,4,11,7⟩,⟨demo,closedDemo,rfl,rfl,rfl,by unfold Bound; decide⟩,by unfold WP2.eligible; decide⟩
#print axioms populated
end Real4
