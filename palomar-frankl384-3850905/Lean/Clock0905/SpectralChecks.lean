module

public import Clock0905.SignChecks

@[expose] public section

namespace Frankl.Clock0905
set_option maxRecDepth 8000
structure SpectralBank where
  base : SignBank
  w : Vector (List ℤ) 233

def spectralRow (B : SpectralBank) (i : Fin 233) : Bool :=
  let a := B.base[i]
  let x := grid0905[i]
  decide (a.amp ≤ x ∧ a.amp+x ≤ 10^8 ∧ 100*a.amp*a.amp ≤ 53*x*(10^8-x) ∧
    a.features.length ≤ 32 ∧ B.w[i].length ≤ 32) &&
  (List.range (233-i.val)).all fun delta =>
    let j := i.val+delta
    let b := B.base.toArray[j]!
    let q := x*grid0905.toArray[j]!+a.amp*b.amp
    let g := 2*(10^8:ℤ)*(a.constant+b.constant)-Grid.distZ a.features b.features+
      Grid.distZ B.w[i] B.w.toArray[j]!
    decide (g ≤ 0) || entropyTest q (10^16) g (2*10^16)
end Frankl.Clock0905
