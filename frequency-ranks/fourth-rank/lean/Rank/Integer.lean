import Mathlib

namespace NagelRank.IntCheck

def budget (t q d : ℕ) := d - (2^(t-1) + q)
def firstRows (t q : ℕ) := 8 + (2^t-1) + q
def otherBound (t q d s : ℕ) := (2^(3+q)*(t-1+budget t q d-s))/(1+s)
def singleBound (t q d s : ℕ) := min (t*s) (s + otherBound t q d s - (t-1))

set_option maxRecDepth 10000 in
private theorem smallTable : ∀ t : Fin 4, ∀ q d : Fin 31,
    1 ≤ t.val → 4 ≤ t.val+q.val → 2^(t.val-1)+q.val ≤ d.val →
    4*(firstRows t q + t.val*budget t q d) ≤ 13*d.val := by decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem largeTable : ∀ t : Fin 6, ∀ q d : Fin 31,
    4 ≤ t.val → 2^(t.val-1)+q.val ≤ d.val → ∀ s : Fin 31, s.val ≤ budget t q d →
    4*(firstRows t q + (t.val*budget t q d + singleBound t q d s)/2) ≤ 13*d.val := by
  decide +kernel

theorem small {t q d : ℕ} (ht : 1 ≤ t) (ht3 : t ≤ 3) (h4 : 4 ≤ t+q)
    (hd : 2^(t-1)+q ≤ d) (dcap : d ≤ 30) :
    4*(firstRows t q + t*budget t q d) ≤ 13*d := by
  have qd : q ≤ d := (Nat.le_add_left ..).trans hd
  exact smallTable ⟨t,by omega⟩ ⟨q,by omega⟩ ⟨d,by omega⟩ ht h4 hd

theorem large {t q d s : ℕ} (ht : 4 ≤ t) (ht5 : t ≤ 5) (hd : 2^(t-1)+q ≤ d)
    (dcap : d ≤ 30) (hs : s ≤ budget t q d) :
    4*(firstRows t q + (t*budget t q d + singleBound t q d s)/2) ≤ 13*d := by
  have qd : q ≤ d := (Nat.le_add_left ..).trans hd
  have sd : s ≤ d := hs.trans (Nat.sub_le ..)
  exact largeTable ⟨t,by omega⟩ ⟨q,by omega⟩ ⟨d,by omega⟩ ht hd ⟨s,by omega⟩ hs

end NagelRank.IntCheck
