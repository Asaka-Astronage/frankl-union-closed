import Results
namespace WP2

-- Not a UC family. A model of the numerical relaxation only.
def tight : Profile := ⟨1,2,1,0,by decide,by decide,by decide,by decide,by decide⟩
theorem tightCounts (n : Nat) :
    mass (List.replicate n tight) = 5*n ∧
    incidence (List.replicate n tight) = 8*n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [List.replicate_succ]
    change 5 + mass (List.replicate n tight) = 5*(n+1) ∧
      8 + incidence (List.replicate n tight) = 8*(n+1)
    omega

-- The new bound is attained in the relaxation for EVERY N ≥ 9, in all residues.
-- Any stronger pointwise bound must exploit more structure.
theorem relaxationSharp (N : Nat) (hn : N ≥ 9) :
    ∃ x : Stats, x.N = N ∧ eligible x ∧ x.k = 4 ∧ Nonempty (Decomposition x) ∧
    3*x.s ≥ 2*x.N ∧ 3*x.b + padding x.N = 2*x.N := by
  let t := N / 3
  let r := N % 3
  let x : Stats := ⟨N,2*t-3-r,4,2*(t+r)+3,2*t+r⟩
  have counts := tightCounts (t+r)
  have eq : N=3*t+r := by unfold t r; omega
  have hr : r < 3 := by unfold r; omega
  have ht : t ≥ 3 := by omega
  refine ⟨x,rfl,?_,rfl,⟨⟨List.replicate (t+r) tight,2,by decide,?_,?_⟩⟩,?_,?_⟩
  · simp [eligible,x]; omega
  · simp [x]; omega
  · simp [x]; omega
  · simp [x]; omega
  · simp only [x, padding]
    unfold r at *
    split <;> try split
    all_goals omega
end WP2
