import Logic
namespace Control
inductive State (P : Prop) where
 | active | paused
 | delegated (Q : Prop) (r : Reduction P Q)
 | yes (proof : P)
 | no (refutation : ¬ P)
variable {P : Prop}
inductive Step : State P → State P → Prop where
 | timeout : Step .active .paused
 | resume : Step .paused .active
 | transfer {Q : Prop} (r : Reduction P Q) : Step .active (.delegated Q r)
 | returnProof {Q : Prop} (r : Reduction P Q) (q : Q) : Step (.delegated Q r) (.yes (r.back q))
 | returnNegative {Q : Prop} (r : Reduction P Q) (f : P → Q) (n : ¬ Q) :
     Step (.delegated Q r) (.no (n ∘ f))
 | retry {Q : Prop} (r : Reduction P Q) : Step (.delegated Q r) .active
 | prove (p : P) : Step .active (.yes p)
 | reject (n : ¬ P) : Step .active (.no n)
theorem onlyResume {s : State P} (h : Step .paused s) : s = .active := by cases h; rfl
theorem finalYes (p : P) (s : State P) : ¬ Step (.yes p) s := by intro h; cases h
theorem finalNo (n : ¬ P) (s : State P) : ¬ Step (.no n) s := by intro h; cases h
variable {α : Type} {M T : α → Prop}
inductive Route (M T : α → Prop) where
 | ready
 | stopped (b : Barrier M T)
def stop (b : Barrier M T) : Route M T := .stopped b
def retryWith (b : Barrier M T) (extra : α → Prop) (_ : ¬ extra b.point) :
    Route (fun a => M a ∧ extra a) T := .ready
def persists (b : Barrier M T) (extra : α → Prop) (h : extra b.point) :
    Barrier (fun a => M a ∧ extra a) T := ⟨_,⟨b.fits,h⟩,b.fails⟩
#print axioms onlyResume
#print axioms finalNo
end Control
