import Pass07
open Research
namespace WP2
def coherent (R : Stats → Prop) : Prop :=
  ∀ x, R x → eligible x → x.k = 4 →
    ∃ d : Decomposition x, Nonempty (Links x d)
def update (R : Stats → Prop) : Conditional (third R) (coherent R) where
  region x := x.k = 4 ∧ 2*x.N < 3*x.b + padding x.N + 3
  proof h x hx hr := by
    obtain ⟨d,⟨link⟩⟩ := h x hx.1 hx.2 hr.1
    apply Classical.byContradiction
    intro bad
    exact Nat.not_le.mpr hr.2 (strictGap x d link hx.2 bad)
def updated {R} (h : Inputs R) (h' : coherent R) :=
  record (book h) (.partialProof (discharge _ (update R) h'))
theorem exactRemaining {R} (h : Inputs R) (h' : coherent R) (x : Stats) :
    Pending (updated h h') x ↔ Pending (book h) x ∧
      (x.k = 4 → 3*x.b + padding x.N + 3 ≤ 2*x.N) := by
  simp [Pending,Covered,updated,record,discharge,update]
  grind
theorem equivalent {R} (h : Inputs R) (h' : coherent R) :
    Goal (third R) ↔ Goal (Next (updated h h')) := residual _
def edge (n : Nat) := (2*n-padding n)/3
def sample := (List.range 15).map fun j => (300+j,edge (300+j))
def survive5 := sample.filter fun a => a.2 % 5 == 0
def surviveNew := sample.filter fun a => 3*a.2 + padding a.1 + 3 ≤ 2*a.1
example : survive5 = [(302,195),(307,200),(312,205)] := by decide +kernel
example : surviveNew = [] := by decide +kernel
#eval sample
#eval survive5
#eval surviveNew
#print axioms exactRemaining
#print axioms update
#print axioms equivalent
end WP2
