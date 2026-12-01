module

public import Clock0905.TailData.Spec2Data

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem spec2Row12 : spectralRow spec2 12 = true := by decide +kernel
theorem spec2Row13 : spectralRow spec2 13 = true := by decide +kernel
theorem spec2Row14 : spectralRow spec2 14 = true := by decide +kernel
theorem spec2Row15 : spectralRow spec2 15 = true := by decide +kernel
theorem spec2Row16 : spectralRow spec2 16 = true := by decide +kernel
theorem spec2Row17 : spectralRow spec2 17 = true := by decide +kernel
theorem spec2Row18 : spectralRow spec2 18 = true := by decide +kernel
theorem spec2Row19 : spectralRow spec2 19 = true := by decide +kernel
theorem spec2Row20 : spectralRow spec2 20 = true := by decide +kernel
theorem spec2Row21 : spectralRow spec2 21 = true := by decide +kernel
theorem spec2Row22 : spectralRow spec2 22 = true := by decide +kernel
theorem spec2Row23 : spectralRow spec2 23 = true := by decide +kernel

end Frankl.Clock0905.Data
