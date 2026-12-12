import Target
namespace WP2

-- Counts by cardinality of a trace family on four coordinates. Top is mandatory.
-- Two singleton traces force their pair, three force three, four force six.
structure Profile where
  e : Nat
  a : Nat
  b : Nat
  c : Nat
  emptyBound : e ≤ 1
  singleBound : a ≤ 4
  two : a ≥ 2 → b ≥ 1
  three : a ≥ 3 → b ≥ 3
  four : a ≥ 4 → b ≥ 6

def rows (f : Profile) := f.e + f.a + f.b + f.c + 1
def hits (f : Profile) := f.a + 2*f.b + 3*f.c + 4

-- The local 2/5 average bound follows from the singleton pairs alone.
theorem localBound (f : Profile) : 8*rows f ≤ 5*hits f := by
  rcases f with ⟨e,a,b,c,he,ha,h2,h3,h4⟩
  simp [rows,hits]
  omega

-- If equality holds, this trace family has exactly the size profile found by enumeration.
theorem rigid (f : Profile) (h : 8*rows f = 5*hits f) :
    f.e=1 ∧ f.a=2 ∧ f.b=1 ∧ f.c=0 := by
  rcases f with ⟨e,a,b,c,he,ha,h2,h3,h4⟩
  simp [rows,hits] at *
  omega

def mass (fs : List Profile) := (fs.map rows).sum
def incidence (fs : List Profile) := (fs.map hits).sum

theorem sumBound (fs : List Profile) : 8*mass fs ≤ 5*incidence fs := by
  induction fs with
  | nil => simp [mass,incidence]
  | cons f fs ih =>
    have h := localBound f
    change 8*(rows f + mass fs) ≤ 5*(hits f + incidence fs)
    omega

-- Outside trace empty: U and possibly empty, no smaller nonempty trace.
-- Its weight is 3 since it avoids x. All other fibres are repeated 3 or 1 times.
structure Decomposition (x : Stats) where
  rest : List Profile
  bottomSize : Nat
  bottomBound : 1 ≤ bottomSize ∧ bottomSize ≤ 2
  total : mass rest + 3*bottomSize + 2*x.b = 3*x.N
  partners : incidence rest + 12 ≤ 4*x.m

theorem strengthen (x : Stats) (d : Decomposition x) :
    24*x.N + 12 ≤ 20*x.m + 16*x.b := by
  have h := sumBound d.rest
  have h1 := d.bottomBound
  have h2 := d.total
  have h3 := d.partners
  omega

-- Improvement in finite N. Old necessary inequality: 3b ≤ 2N.
theorem finiteGap (x : Stats) (d : Decomposition x) (v : eligible x)
    (fails : ¬ 3*x.s < 2*x.N) : 3*x.b + 9 ≤ 2*x.N := by
  have h := strengthen x d
  unfold eligible at v
  omega

-- Strongest residue correction from enforcing integral s,m at a fixed N.
def padding (N : Nat) := if N % 3 = 1 then 14 else if N % 3 = 2 then 19 else 9

theorem residueGap (x : Stats) (d : Decomposition x) (v : eligible x)
    (fails : ¬ 3*x.s < 2*x.N) : 3*x.b + padding x.N ≤ 2*x.N := by
  have h := strengthen x d
  unfold eligible at v
  unfold padding
  split <;> try split
  all_goals omega
end WP2
