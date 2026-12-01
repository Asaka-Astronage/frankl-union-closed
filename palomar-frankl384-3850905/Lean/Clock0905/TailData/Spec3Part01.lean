module

public import Clock0905.TailData.Spec3Data

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem spec3Row12 : spectralRow spec3 12 = true := by decide +kernel
theorem spec3Row13 : spectralRow spec3 13 = true := by decide +kernel
theorem spec3Row14 : spectralRow spec3 14 = true := by decide +kernel
theorem spec3Row15 : spectralRow spec3 15 = true := by decide +kernel
theorem spec3Row16 : spectralRow spec3 16 = true := by decide +kernel
theorem spec3Row17 : spectralRow spec3 17 = true := by decide +kernel
theorem spec3Row18 : spectralRow spec3 18 = true := by decide +kernel
theorem spec3Row19 : spectralRow spec3 19 = true := by decide +kernel
theorem spec3Row20 : spectralRow spec3 20 = true := by decide +kernel
theorem spec3Row21 : spectralRow spec3 21 = true := by decide +kernel
theorem spec3Row22 : spectralRow spec3 22 = true := by decide +kernel
theorem spec3Row23 : spectralRow spec3 23 = true := by decide +kernel

end Frankl.Clock0905.Data
