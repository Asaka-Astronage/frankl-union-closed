module

public import Clock0905.TailData.Product00
public import Clock0905.TailData.Product01
public import Clock0905.TailData.Product02
public import Clock0905.TailData.Product03
public import Clock0905.TailData.Product04
public import Clock0905.TailData.Product05
public import Clock0905.TailData.Product06
public import Clock0905.TailData.Product07
public import Clock0905.TailData.Product08
public import Clock0905.TailData.Product09
public import Clock0905.TailData.Product10
public import Clock0905.TailData.Product11
public import Clock0905.TailData.Caps

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def productRow (i : Fin 233) : CapRecord := if i.val < 58 then (if i.val < 29 then (if i.val < 14 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then cap0 else (if i.val < 2 then cap1 else cap2)) else (if i.val < 5 then (if i.val < 4 then cap3 else cap4) else (if i.val < 6 then cap5 else cap6))) else (if i.val < 10 then (if i.val < 8 then cap7 else (if i.val < 9 then cap8 else cap9)) else (if i.val < 12 then (if i.val < 11 then cap10 else cap11) else (if i.val < 13 then cap12 else cap13)))) else (if i.val < 21 then (if i.val < 17 then (if i.val < 15 then cap14 else (if i.val < 16 then cap15 else cap16)) else (if i.val < 19 then (if i.val < 18 then cap17 else cap18) else (if i.val < 20 then cap19 else cap20))) else (if i.val < 25 then (if i.val < 23 then (if i.val < 22 then cap21 else cap22) else (if i.val < 24 then cap23 else cap24)) else (if i.val < 27 then (if i.val < 26 then cap25 else cap26) else (if i.val < 28 then cap27 else cap28))))) else (if i.val < 43 then (if i.val < 36 then (if i.val < 32 then (if i.val < 30 then cap29 else (if i.val < 31 then cap30 else cap31)) else (if i.val < 34 then (if i.val < 33 then cap32 else cap33) else (if i.val < 35 then cap34 else cap35))) else (if i.val < 39 then (if i.val < 37 then cap36 else (if i.val < 38 then cap37 else cap38)) else (if i.val < 41 then (if i.val < 40 then cap39 else cap40) else (if i.val < 42 then cap41 else cap42)))) else (if i.val < 50 then (if i.val < 46 then (if i.val < 44 then cap43 else (if i.val < 45 then cap44 else cap45)) else (if i.val < 48 then (if i.val < 47 then cap46 else cap47) else (if i.val < 49 then cap48 else cap49))) else (if i.val < 54 then (if i.val < 52 then (if i.val < 51 then cap50 else cap51) else (if i.val < 53 then cap52 else cap53)) else (if i.val < 56 then (if i.val < 55 then cap54 else cap55) else (if i.val < 57 then cap56 else cap57)))))) else capAt i
theorem productIndex : ∀ i : Fin 233, (productRow i).index=i := by decide +kernel
def productQ (i j : Fin 233) : ℚ := ((productRow i).table.get j.val:ℚ)/(2*10^10)
theorem productFloor (i j : Fin 233) : (productQ i j:ℝ) ≤ Real.binEntropy (gridX i*gridX j) := by
  have h := (productRow i).lower j
  rw [productIndex] at h
  unfold productQ; push_cast; linarith only [h]

end Frankl.Clock0905.Data
