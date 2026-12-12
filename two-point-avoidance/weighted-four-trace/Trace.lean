import Pass03
import Policy
namespace Real4
open WP2
set_option maxHeartbeats 3000000
-- Natural number bit masks 0..15. Each cell is an indicator.
abbrev Trace := Nat → Nat
structure Closed (f : Trace) : Prop where
  bit : ∀ i, f i ≤ 1
  full : f 15 = 1
  union : ∀ i j, f i = 1 → f j = 1 → f (i ||| j) = 1
variable {f : Trace}

def single (f : Trace) := f 1 + f 2 + f 4 + f 8
def pair (f : Trace) := f 3 + f 5 + f 6 + f 9 + f 10 + f 12
def triple (f : Trace) := f 7 + f 11 + f 13 + f 14
def hit1 (f : Trace) := f 1 + f 3 + f 5 + f 7 + f 9 + f 11 + f 13 + f 15
def hit2 (f : Trace) := f 2 + f 3 + f 6 + f 7 + f 10 + f 11 + f 14 + f 15
def hit4 (f : Trace) := f 4 + f 5 + f 6 + f 7 + f 12 + f 13 + f 14 + f 15
def hit8 (f : Trace) := f 8 + f 9 + f 10 + f 11 + f 12 + f 13 + f 14 + f 15
theorem constraints (h : Closed f) :
  single f ≤ 4 ∧ (single f ≥ 2 → pair f ≥ 1) ∧ (single f ≥ 3 → pair f ≥ 3) ∧ (single f ≥ 4 → pair f ≥ 6) := by
  have b1 := h.bit 1
  have b2 := h.bit 2
  have b4 := h.bit 4
  have b8 := h.bit 8
  have u3 : f 1 = 1 → f 2 = 1 → f 3 = 1 := h.union 1 2
  have u5 : f 1 = 1 → f 4 = 1 → f 5 = 1 := h.union 1 4
  have u9 : f 1 = 1 → f 8 = 1 → f 9 = 1 := h.union 1 8
  have u6 : f 2 = 1 → f 4 = 1 → f 6 = 1 := h.union 2 4
  have u10 : f 2 = 1 → f 8 = 1 → f 10 = 1 := h.union 2 8
  have u12 : f 4 = 1 → f 8 = 1 → f 12 = 1 := h.union 4 8
  unfold single pair
  omega
def prof (f : Trace) (h : Closed f) : Profile :=
  ⟨f 0,single f,pair f,triple f,h.bit 0,(constraints h).1,(constraints h).2.1,
   (constraints h).2.2.1,(constraints h).2.2.2⟩
theorem countHits (h : Closed f) : hits (prof f h) = hit1 f + hit2 f + hit4 f + hit8 f := by
  simp only [hits,prof,single,pair,triple,hit1,hit2,hit4,hit8,h.full]
  omega

theorem high1 (h : Closed f) (a : single f = 2) (b : f 1 = 1) : 3 ≤ hit1 f := by
  have b1 := h.bit 1
  have b2 := h.bit 2
  have b4 := h.bit 4
  have b8 := h.bit 8
  have u3 : f 1 = 1 → f 2 = 1 → f 3 = 1 := h.union 1 2
  have u5 : f 1 = 1 → f 4 = 1 → f 5 = 1 := h.union 1 4
  have u9 : f 1 = 1 → f 8 = 1 → f 9 = 1 := h.union 1 8
  have u6 : f 2 = 1 → f 4 = 1 → f 6 = 1 := h.union 2 4
  have u10 : f 2 = 1 → f 8 = 1 → f 10 = 1 := h.union 2 8
  have u12 : f 4 = 1 → f 8 = 1 → f 12 = 1 := h.union 4 8
  have := h.full
  unfold single at a
  unfold hit1
  omega
theorem high2 (h : Closed f) (a : single f = 2) (b : f 2 = 1) : 3 ≤ hit2 f := by
  have b1 := h.bit 1
  have b2 := h.bit 2
  have b4 := h.bit 4
  have b8 := h.bit 8
  have u3 : f 1 = 1 → f 2 = 1 → f 3 = 1 := h.union 1 2
  have u5 : f 1 = 1 → f 4 = 1 → f 5 = 1 := h.union 1 4
  have u9 : f 1 = 1 → f 8 = 1 → f 9 = 1 := h.union 1 8
  have u6 : f 2 = 1 → f 4 = 1 → f 6 = 1 := h.union 2 4
  have u10 : f 2 = 1 → f 8 = 1 → f 10 = 1 := h.union 2 8
  have u12 : f 4 = 1 → f 8 = 1 → f 12 = 1 := h.union 4 8
  have := h.full
  unfold single at a
  unfold hit2
  omega
theorem high4 (h : Closed f) (a : single f = 2) (b : f 4 = 1) : 3 ≤ hit4 f := by
  have b1 := h.bit 1
  have b2 := h.bit 2
  have b4 := h.bit 4
  have b8 := h.bit 8
  have u3 : f 1 = 1 → f 2 = 1 → f 3 = 1 := h.union 1 2
  have u5 : f 1 = 1 → f 4 = 1 → f 5 = 1 := h.union 1 4
  have u9 : f 1 = 1 → f 8 = 1 → f 9 = 1 := h.union 1 8
  have u6 : f 2 = 1 → f 4 = 1 → f 6 = 1 := h.union 2 4
  have u10 : f 2 = 1 → f 8 = 1 → f 10 = 1 := h.union 2 8
  have u12 : f 4 = 1 → f 8 = 1 → f 12 = 1 := h.union 4 8
  have := h.full
  unfold single at a
  unfold hit4
  omega
theorem high8 (h : Closed f) (a : single f = 2) (b : f 8 = 1) : 3 ≤ hit8 f := by
  have b1 := h.bit 1
  have b2 := h.bit 2
  have b4 := h.bit 4
  have b8 := h.bit 8
  have u3 : f 1 = 1 → f 2 = 1 → f 3 = 1 := h.union 1 2
  have u5 : f 1 = 1 → f 4 = 1 → f 5 = 1 := h.union 1 4
  have u9 : f 1 = 1 → f 8 = 1 → f 9 = 1 := h.union 1 8
  have u6 : f 2 = 1 → f 4 = 1 → f 6 = 1 := h.union 2 4
  have u10 : f 2 = 1 → f 8 = 1 → f 10 = 1 := h.union 2 8
  have u12 : f 4 = 1 → f 8 = 1 → f 12 = 1 := h.union 4 8
  have := h.full
  unfold single at a
  unfold hit8
  omega
end Real4
