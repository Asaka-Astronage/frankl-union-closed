module

public import Clock0905.TailData.Spec1Data

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem spec1Row12 : spectralRow spec1 12 = true := by decide +kernel
theorem spec1Row13 : spectralRow spec1 13 = true := by decide +kernel
theorem spec1Row14 : spectralRow spec1 14 = true := by decide +kernel
theorem spec1Row15 : spectralRow spec1 15 = true := by decide +kernel
theorem spec1Row16 : spectralRow spec1 16 = true := by decide +kernel
theorem spec1Row17 : spectralRow spec1 17 = true := by decide +kernel
theorem spec1Row18 : spectralRow spec1 18 = true := by decide +kernel
theorem spec1Row19 : spectralRow spec1 19 = true := by decide +kernel
theorem spec1Row20 : spectralRow spec1 20 = true := by decide +kernel
theorem spec1Row21 : spectralRow spec1 21 = true := by decide +kernel
theorem spec1Row22 : spectralRow spec1 22 = true := by decide +kernel
theorem spec1Row23 : spectralRow spec1 23 = true := by decide +kernel

end Frankl.Clock0905.Data
