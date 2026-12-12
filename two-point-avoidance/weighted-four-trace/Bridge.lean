import Family
namespace Real4
open WP2 Control Research
variable (F : Family)
theorem many (xs : List Nat) (g : Nat → Nat) (h : ∀ a ∈ xs, 3 ≤ g a) :
    3*xs.length ≤ total xs g := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih =>
    have h₁ := h a (by simp)
    have h₂ := ih (fun j hj => h j (by simp [hj]))
    change 3*(xs.length+1) ≤ g a + total xs g
    omega
theorem common (u : UC F) (m : Nat) (bd : Bound F m)
    (shape : ∀ a ∈ F.keys, tr F a 0 = 1 ∧ single (tr F a) = 2) :
    3*(W F).length + 3 ≤ m := by
  have eq : ∀ a ∈ W F, ∀ i, (i=1 ∨ i=2 ∨ i=4 ∨ i=8) → tr F a i = tr F F.top i := by
    intro a ha
    have k := (key F).mp ha
    have le (i : Nat) : tr F a i ≤ tr F F.top i := by
      have hi := (localClosed F u k).bit i
      by_cases e : tr F a i = 1
      · have h := u a i F.top 0 ((atKey F k i).mpr e)
          ((atKey F F.present 0).mpr (shape F.top F.present).1)
        rw [F.greatest a k,Nat.or_zero] at h
        rw [(atKey F F.present i).mp h]; exact hi
      · omega
    have a1 := le 1
    have a2 := le 2
    have a4 := le 4
    have a8 := le 8
    have c := (shape a k).2
    have d := (shape F.top F.present).2
    unfold single at c d
    intro i hi
    rcases hi with rfl|rfl|rfl|rfl <;> omega
  have t := (shape F.top F.present).2
  unfold single at t
  have z := localClosed F u F.present
  have z1 := z.bit 1
  have z2 := z.bit 2
  have z4 := z.bit 4
  have z8 := z.bit 8
  have opt : tr F F.top 1 = 1 ∨ tr F F.top 2 = 1 ∨ tr F F.top 4 = 1 ∨ tr F F.top 8 = 1 := by omega
  unfold Bound score at bd
  rcases opt with h|h|h|h
  · have big := many (W F) (fun a => hit1 (tr F a)) (by
      intro a ha
      have k := (key F).mp ha
      exact high1 (localClosed F u k) (shape a k).2 ((eq a ha 1 (by decide)).trans h))
    omega
  · have big := many (W F) (fun a => hit2 (tr F a)) (by
      intro a ha
      have k := (key F).mp ha
      exact high2 (localClosed F u k) (shape a k).2 ((eq a ha 2 (by decide)).trans h))
    omega
  · have big := many (W F) (fun a => hit4 (tr F a)) (by
      intro a ha
      have k := (key F).mp ha
      exact high4 (localClosed F u k) (shape a k).2 ((eq a ha 4 (by decide)).trans h))
    omega
  · have big := many (W F) (fun a => hit8 (tr F a)) (by
      intro a ha
      have k := (key F).mp ha
      exact high8 (localClosed F u k) (shape a k).2 ((eq a ha 8 (by decide)).trans h))
    omega
def Realizes (x : Stats) : Prop :=
  ∃ F : Family, UC F ∧ x.N = N F ∧ x.b = b F ∧ x.k = 4 ∧ Bound F x.m
theorem direct (x : Stats) (r : Realizes x) (v : eligible x)
    (bad : 3*x.s ≥ 2*x.N) : stronger x := by
  obtain ⟨F,u,n,c,_,bd⟩ := r
  let d := decomp F x n c bd u
  have h := residueGap x d v (by omega)
  have ne : 3*x.b + padding x.N ≠ 2*x.N := by
    intro edge
    obtain ⟨e,_,_⟩ := tightAtBoundary x d v (by omega) edge
    have sh : ∀ a ∈ F.keys, tr F a 0 = 1 ∧ single (tr F a) = 2 := by
      intro a ha
      have ht := allTight d.rest e (profile F u a) (List.mem_map_of_mem ((key F).mpr ha))
      simp only [profile,dite_eq_left ha,prof] at ht
      exact ⟨ht.1,ht.2.1⟩
    have big := common F u x.m bd sh
    have len : d.rest.length = (W F).length := List.length_map _
    have count := upperDiv d.rest d.rest e (fun _ h => h)
    have ht := d.total
    have hb := d.bottomBound
    unfold eligible at v
    unfold padding at edge
    split at edge <;> try split at edge
    all_goals omega
  unfold stronger
  unfold padding at h ne ⊢
  split at h <;> try split at h
  all_goals simp_all only [ite_false,ite_eq_left] <;> omega

def part : Fragment (third Realizes) where
  region x := ¬ stronger x
  proof x h g := by
    apply Classical.byContradiction; intro hbad
    exact g (direct x h.1 h.2 (Nat.le_of_not_gt hbad))
theorem remaining : Goal (third Realizes) ↔ Goal (Next [part]) := residual _
theorem excludes (n : Nat) (b : Barrier (fun x => x.N = n ∧ weak x) stronger) :
    ¬ Realizes b.point :=
  mustExclude b Realizes (fun x h => direct x h.2 h.1.2.1 h.1.2.2.2.2)
#print axioms direct
#print axioms excludes
#print axioms remaining
end Real4
