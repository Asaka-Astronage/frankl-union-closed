import Mathlib
import LogBounds

/-! Independent arithmetic check of the thirteen entropy certificates and the
transversal table for rank three. Logarithms are bracketed by the proved
fixed-point bounds in Frankl.LogBounds. The entropy reduction is in REPORT.md. -/

namespace NagelRank.ThirdTable
open Real Frankl

private structure Interval where
  lo : ℚ
  hi : ℚ
  deriving Repr

private def scale : ℕ := 10^12

private def forwardLog (a b : ℕ) : Interval :=
  let v := LogBounds.negLog scale 20 a b
  ⟨v.1 / (scale:ℚ), v.2 / (scale:ℚ)⟩

private theorem forwardLog_spec {a b : ℕ} (hab : a ≤ b) :
    ((forwardLog a b).lo : ℝ) ≤ log ((b:ℝ)/a) ∧
    log ((b:ℝ)/a) ≤ ((forwardLog a b).hi : ℝ) := by
  have z := LogBounds.negLog_spec scale 20 a b hab
  dsimp [forwardLog]
  push_cast
  constructor
  · apply (div_le_iff₀ (by norm_num [scale] : (0:ℝ) < scale)).2
    linarith only [z.1]
  · apply (le_div_iff₀ (by norm_num [scale] : (0:ℝ) < scale)).2
    linarith only [z.2]

/-- An enclosure of the positive quantity -log(a/b), for 0<a≤b. -/
private def entropyTerm (a b : ℕ) : Interval :=
  let z := forwardLog a b
  let p := (a:ℚ)/b
  ⟨p*z.lo, p*z.hi⟩

private def binaryBounds (p : ℚ) : Interval :=
  let n := p.num.natAbs
  let b := p.den
  let a := entropyTerm n b
  let c := entropyTerm (b-n) b
  ⟨a.lo+c.lo,a.hi+c.hi⟩

structure Certificate where
  first : ℕ
  last : Option ℕ
  percent : ℕ
  rate : ℕ
  weights : Array ℕ
  gramVectors : Array (Array Int)
  deriving Repr

private def unit : ℚ := 100000
private def certs : List Certificate := [
  ⟨60, some 60, 23, 113659, #[127408, 157037, 236640, 259225], #[#[28343, -6911, -1120], #[8134, 5900, 4144], #[-32021, -19138, 4864], #[-36394, 8875, 1438]]⟩,
  ⟨61, some 62, 24, 114356, #[126590, 156238, 236976, 261198], #[#[28073, -6796, -1134], #[7661, 5556, 3903], #[-32341, -19160, 4877], #[-36636, 8869, 1480]]⟩,
  ⟨63, some 64, 22, 113163, #[128353, 157944, 236723, 257675], #[#[28726, -7062, -1102], #[8636, 6264, 4400], #[-31535, -19129, 4849], #[-36050, 8862, 1383]]⟩,
  ⟨65, some 67, 22, 113255, #[128403, 157996, 236923, 257873], #[#[28784, -7079, -1100], #[8652, 6275, 4408], #[-31456, -19136, 4847], #[-36009, 8856, 1375]]⟩,
  ⟨68, some 71, 22, 113383, #[128472, 158067, 237200, 258149], #[#[28864, -7103, -1096], #[8674, 6291, 4419], #[-31346, -19145, 4844], #[-35951, 8847, 1365]]⟩,
  ⟨72, some 77, 22, 113538, #[128555, 158153, 237533, 258481], #[#[28960, -7132, -1092], #[8701, 6311, 4433], #[-31214, -19156, 4842], #[-35883, 8837, 1353]]⟩,
  ⟨78, some 86, 22, 113740, #[128663, 158267, 237967, 258915], #[#[29087, -7171, -1086], #[8737, 6336, 4451], #[-31041, -19170, 4838], #[-35792, 8824, 1336]]⟩,
  ⟨87, some 99, 20, 112724, #[130615, 160097, 238017, 255794], #[#[29802, -7464, -1046], #[9723, 7052, 4953], #[-30122, -19147, 4827], #[-35094, 8790, 1232]]⟩,
  ⟨100, some 121, 19, 112385, #[131720, 161127, 238366, 254611], #[#[30246, -7638, -1019], #[10239, 7426, 5216], #[-29539, -19141, 4827], #[-34658, 8753, 1168]]⟩,
  ⟨122, some 161, 17, 111491, #[133889, 163088, 238481, 251794], #[#[30966, -7914, -984], #[11229, 8144, 5720], #[-28603, -19100, 4837], #[-33856, 8653, 1076]]⟩,
  ⟨162, some 251, 14, 110047, #[137288, 166099, 237251, 247399], #[#[31920, -8095, -993], #[12658, 9180, 6448], #[-27810, -18916, 4878], #[-32659, 8283, 1016]]⟩,
  ⟨252, some 614, 10, 108067, #[142217, 170403, 234912, 241593], #[#[32954, -8193, -1092], #[14489, 10508, 7381], #[-27104, -18602, 4942], #[-30913, 7686, 1024]]⟩,
  ⟨615, none, 4, 104973, #[150609, 177145, 233203, 233206], #[#[33780, -8412, -1171], #[16882, 11800, 8423], #[-25428, -18382, 5026], #[-27832, 6931, 965]]⟩]

private def checkCover : ℕ → List Certificate → Bool
  | _, [] => false
  | n, c::cs =>
    n == c.first && match c.last with
    | none => cs.isEmpty
    | some m => decide (n ≤ m) && checkCover (m+1) cs

private def checkCert (c : Certificate) : Bool := Id.run do
  let r : ℚ := c.percent / 100
  let ell : ℚ := c.rate / unit
  let A := ell/(1+r)
  let u := 2*r/(1+r)
  let beta := (1-r)*4*(c.first+4)/(11*(c.first:ℚ))
  let gapTerm := ((binaryBounds (r*r)).hi-ell*(binaryBounds r).lo)/(1-r*r)
  if !(decide (0 < r ∧ r < 1 ∧ 0 < beta ∧ beta < 1 ∧ beta^2-3*beta+1 > 0
       ∧ 0 < ell ∧ ell*(binaryBounds beta).hi ≤ (binaryBounds (2*beta-beta^2)).lo)) then
    return false
  if A < 1 && c.last.isNone then return false
  let lower := if A < 1 then (A-1)*(forwardLog 1 (c.last.getD 0)).hi
                         else (A-1)*(forwardLog 1 c.first).lo
  if c.weights.size != 4 || c.gramVectors.size != 4 then return false
  for v in c.gramVectors do
    if v.size != 3 then return false
  let mut scores : Array ℚ := #[]
  let mut logWeights : Array ℚ := #[]
  for i in [0:4] do
    let w := c.weights[i]!
    if w < 100000 then return false
    let lw := (forwardLog 100000 w).lo
    logWeights := logWeights.push lw
    scores := scores.push (A*(forwardLog 1 (i+1)).hi + w/unit/(i+1:ℚ) - u*lw)
  for i in [0:4] do
    for j in [0:4] do
      let mut dot : ℤ := 0
      for s in [0:3] do
        let gi := c.gramVectors[i]!
        let gj := c.gramVectors[j]!
        dot := dot + (gi[s]!) * (gj[s]!)
      for k in [0:4] do
        if (i+1)*(j+1) ≤ 4*(k+1) then
          let bound := (scores[i]!+scores[j]!)/2-1-(1-u)*logWeights[k]! + dot/unit^2
          if !(decide (bound+gapTerm < lower)) then return false
  return true

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem entropyCertificatesChecked : checkCover 60 certs && certs.all checkCert := by
  decide +kernel

private def rowBound (t q d s : ℕ) :=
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
#print axioms NagelRank.ThirdTable.entropyCertificatesChecked
#print axioms NagelRank.ThirdTable.third_candidates
