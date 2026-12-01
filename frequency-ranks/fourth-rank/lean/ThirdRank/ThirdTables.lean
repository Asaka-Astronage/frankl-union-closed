import ThirdRank.Data

/-! The integer table from the rank-k Extension/ThirdTables.lean. The row
bound is public so the transverse incidence argument can feed the table. -/

namespace NagelRank.ThirdTable
def rowBound (t q d s : ℕ) :=
  let B := d-(2^(t-1)+q)
  let X := min (t*s) (s + (2^(2+q)*(t-1+B-s))/(1+s) - (t-1))
  4 + 2^t - 1 + q + if t ≤ 2 then t*B else (t*B+X)/2

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
private theorem finiteTable : ∀ t : Fin 6, ∀ q d s : Fin 23,
    1 ≤ t.val → 3 ≤ t.val+q.val → 2^(t.val-1)+q.val ≤ d.val →
    s.val ≤ d.val-(2^(t.val-1)+q.val) →
    11*d.val ≤ 4*rowBound t q d s →
    t.val = 3 ∧ q.val = 0 ∧ ((d.val = 4 ∧ s.val = 0) ∨ (d.val = 5 ∧ s.val = 1)) := by
  decide +kernel

theorem third_candidates {t q d s : ℕ} (ht : 1 ≤ t) (hb : 3 ≤ t+q)
    (hd : 2^(t-1)+q ≤ d) (hc : d ≤ 22) (hs : s ≤ d-(2^(t-1)+q))
    (low : 11*d ≤ 4*rowBound t q d s) :
    t=3 ∧ q=0 ∧ ((d=4 ∧ s=0) ∨ (d=5 ∧ s=1)) := by
  have qd : q ≤ d := (Nat.le_add_left ..).trans hd
  have sd : s ≤ d := hs.trans (Nat.sub_le ..)
  have tc : t < 6 := by
    by_contra! big
    have h := Nat.pow_le_pow_right (by decide : 0 < 2) (show 5 ≤ t-1 by omega)
    omega
  exact finiteTable ⟨t,tc⟩ ⟨q,by omega⟩ ⟨d,by omega⟩ ⟨s,by omega⟩ ht hb hd hs low

end NagelRank.ThirdTable
