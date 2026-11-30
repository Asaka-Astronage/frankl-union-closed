module

public import FastLog

@[expose] public section

namespace Frankl.Grid
open Real

abbrev unit : ℕ := 100000000
abbrev fixedScale : ℕ := 2^150


/-- Both endpoints as exact rationals, with separate zero and one cases inside entropy. -/
def hBounds (q : ℚ) : ℚ × ℚ :=
  let b := FastLog.entropyNat q.num.natAbs q.den
  ((b.1:ℚ)/fixedScale, (b.2:ℚ)/fixedScale)

theorem hBounds_sound {q : ℚ} (hq : 0 ≤ q) (hq' : q ≤ 1) :
    ((hBounds q).1:ℝ) ≤ binEntropy q ∧ binEntropy q ≤ ((hBounds q).2:ℝ) := by
  have hn := Int.natAbs_of_nonneg (Rat.num_nonneg.mpr hq)
  have idq : (q.num.natAbs : ℚ) / q.den = q := by
    conv_rhs => rw [← Rat.num_div_den q, ← hn, Int.cast_natCast]
  have hd : (0:ℚ) < q.den := Nat.cast_pos.mpr q.den_pos
  have hnd : q.num.natAbs ≤ q.den := Nat.cast_le.mp (by
    simpa only [one_mul] using (div_le_iff₀ hd).mp (idq.trans_le hq'))
  have h := FastLog.entropyNat_spec q.num.natAbs q.den q.den_pos hnd
  have idr : (q.num.natAbs : ℝ) / q.den = (q:ℝ) := by
    simpa only [Rat.cast_div,Rat.cast_natCast] using congrArg (fun t : ℚ => (t:ℝ)) idq
  rw [idr] at h
  have s0 : (0:ℝ) < fixedScale := by norm_num [fixedScale]
  simp only [hBounds,Rat.cast_div,Rat.cast_natCast]
  exact ⟨(div_le_iff₀ s0).mpr (by simpa only [mul_comm] using h.1),
    (le_div_iff₀ s0).mpr (by simpa only [mul_comm] using h.2)⟩

def dotZ : List ℤ → List ℤ → ℤ
  | a :: xs, b :: ys => a*b + dotZ xs ys
  | _, _ => 0

def distZ (xs ys : List ℤ) : ℤ := dotZ xs xs + dotZ ys ys - 2*dotZ xs ys

/-- Columns are transposed into nodes. Missing coordinates of a feature vector are zeros. -/
structure Node where
  x : ℕ
  c : ℤ
  u : List ℤ
  v : List ℤ
  w : List ℤ
  f : ℕ

structure Kernel where
  nodes : List Node
  spread : ℚ
  rho : ℚ
  phase : Bool

def xQ (a : Node) : ℚ := a.x / (unit:ℚ)
def cQ (a : Node) : ℚ := a.c / (unit:ℚ)
def fQ (a : Node) : ℚ := a.f / (10^14 : ℚ)
def halfDist (v w : List ℤ) : ℚ := distZ v w / (2*(unit:ℚ)^2)

def rate (k : Kernel) (a b : Node) := xQ a * xQ b + k.spread * dotZ a.u b.u
def finiteValue (a b : Node) := cQ a + cQ b - halfDist a.v b.v
def pointValue (k : Kernel) (a b : Node) := if k.phase then fQ a*fQ b
  else finiteValue a b + halfDist a.w b.w
def spectralValue (k : Kernel) (a b : Node) := finiteValue a b + (1-k.rho)*halfDist a.w b.w

def nodeOK (k : Kernel) (a : Node) : Bool :=
  decide (a.x ≤ unit ∧ k.spread * dotZ a.u a.u ≤ k.rho*xQ a*(1-xQ a))

def pairOK (k : Kernel) (a b : Node) : Bool :=
  let q := rate k a b
  decide (0 ≤ q ∧ q ≤ xQ a ∧ q ≤ xQ b ∧ 0 ≤ 1-xQ a-xQ b+q ∧
    (pointValue k a b ≤ 0 ∨ pointValue k a b ≤ (hBounds q).1))

def triangular (k : Kernel) (a b : Node) : Bool :=
  if a.x ≤ b.x then pairOK k a b else true

def goodRow (k : Kernel) (a : Node) : Bool := nodeOK k a && k.nodes.all (triangular k a)

private lemma dotZ_symm (xs ys : List ℤ) : dotZ xs ys = dotZ ys xs := by
  induction xs generalizing ys with
  | nil => cases ys <;> rfl
  | cons x xs ih => cases ys with
    | nil => rfl
    | cons y ys => rw [dotZ,dotZ, ih ys, mul_comm x y]


def valid (k : Kernel) (grid : List ℕ) : Prop :=
  k.nodes.map Node.x = grid ∧ 0 ≤ k.spread ∧ 0 ≤ k.rho ∧ k.rho ≤ 1 ∧
  k.nodes.all (goodRow k) = true

theorem valid_node {k : Kernel} {xs : List ℕ} (hk : valid k xs) {a : Node} (ha : a ∈ k.nodes) :
    xQ a ≤ 1 ∧ k.spread * dotZ a.u a.u ≤ k.rho*xQ a*(1-xQ a) := by
  have hh := List.all_eq_true.mp hk.2.2.2.2 a ha
  obtain ⟨h,_⟩ := Bool.and_eq_true_iff.mp hh
  obtain ⟨xu,norm⟩ := of_decide_eq_true h
  refine ⟨(div_le_iff₀ (by norm_num [unit] : (0:ℚ) < unit)).mpr ?_,norm⟩
  rw [one_mul]; exact_mod_cast xu

theorem valid_pair {k : Kernel} {xs : List ℕ} (hk : valid k xs) {a b : Node}
    (ha : a ∈ k.nodes) (hb : b ∈ k.nodes) :
    let q := rate k a b
    0 ≤ q ∧ q ≤ xQ a ∧ q ≤ xQ b ∧ 0 ≤ 1-xQ a-xQ b+q ∧
      (pointValue k a b : ℝ) ≤ binEntropy q := by
  have ordered (a b : Node) (ha : a ∈ k.nodes) (hb : b ∈ k.nodes) (h : a.x ≤ b.x) :
      0 ≤ rate k a b ∧ rate k a b ≤ xQ a ∧ rate k a b ≤ xQ b ∧
      0 ≤ 1-xQ a-xQ b+rate k a b ∧ (pointValue k a b : ℝ) ≤ binEntropy (rate k a b) := by
    have hh := List.all_eq_true.mp hk.2.2.2.2 a ha
    have hp := List.all_eq_true.mp (Bool.and_eq_true_iff.mp hh).2 b hb
    rw [triangular,if_pos h] at hp
    obtain ⟨pos,qa,qb,last,ent⟩ := of_decide_eq_true hp
    have one := qa.trans (valid_node hk ha).1
    refine ⟨pos,qa,qb,last,?_⟩
    rcases ent with e | e
    · exact (show (pointValue k a b : ℝ) ≤ 0 by exact_mod_cast e).trans
        (binEntropy_nonneg (by exact_mod_cast pos) (by exact_mod_cast one))
    · exact ((Rat.cast_le (K:=ℝ)).mpr e).trans (hBounds_sound pos one).1
  rcases le_total a.x b.x with h | h
  · exact ordered a b ha hb h
  · have hr : rate k b a = rate k a b := by rw [rate,rate,dotZ_symm b.u, mul_comm (xQ b)]
    have hd (s t) : halfDist s t = halfDist t s := by
      unfold halfDist distZ; rw [dotZ_symm s t, add_comm (dotZ s s)]
    have hv : pointValue k b a = pointValue k a b := by
      simp only [pointValue,finiteValue,hd b.w a.w,hd b.v a.v,add_comm (cQ b),mul_comm (fQ b)]
    obtain ⟨pos,qb,qa,last,ent⟩ := ordered b a hb ha h
    rw [hr] at pos qb qa last ent
    rw [hv] at ent
    exact ⟨pos,qa,qb,by linarith only [last],ent⟩

end Frankl.Grid
#print axioms Frankl.Grid.valid_pair
