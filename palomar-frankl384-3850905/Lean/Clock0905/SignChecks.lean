module

public import Clock0905.CapProof

@[expose] public section

namespace Frankl.Clock0905
open Finset History Real
set_option maxRecDepth 8000

/-- Transposed sign kernel. A missing feature coordinate is zero. -/
structure SignNode where
  amp : ℕ
  constant : ℤ
  features : List ℤ
  deriving Inhabited

abbrev SignBank := Vector SignNode 233

def signRow (B : SignBank) (i : Fin 233) : Bool :=
  let a := B[i]
  let x := grid0905[i]
  decide (a.amp ≤ x ∧ a.amp + x ≤ 10^8 ∧ a.features.length ≤ 32) &&
  (List.range (233-i.val)).all fun delta =>
    let k := i.val+delta
    let b := B.toArray[k]!
    let y := grid0905.toArray[k]!
    let q := x*y+a.amp*b.amp
    let g := 2*(10^8:ℤ)*(a.constant+b.constant)-Grid.distZ a.features b.features
    decide (g ≤ 0) || entropyTest q (10^16) g (2*10^16)

end Frankl.Clock0905
