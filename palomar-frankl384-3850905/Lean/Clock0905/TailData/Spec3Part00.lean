module

public import Clock0905.TailData.Spec3Data

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem spec3Row0 : spectralRow spec3 0 = true := by decide +kernel
theorem spec3Row1 : spectralRow spec3 1 = true := by decide +kernel
theorem spec3Row2 : spectralRow spec3 2 = true := by decide +kernel
theorem spec3Row3 : spectralRow spec3 3 = true := by decide +kernel
theorem spec3Row4 : spectralRow spec3 4 = true := by decide +kernel
theorem spec3Row5 : spectralRow spec3 5 = true := by decide +kernel
theorem spec3Row6 : spectralRow spec3 6 = true := by decide +kernel
theorem spec3Row7 : spectralRow spec3 7 = true := by decide +kernel
theorem spec3Row8 : spectralRow spec3 8 = true := by decide +kernel
theorem spec3Row9 : spectralRow spec3 9 = true := by decide +kernel
theorem spec3Row10 : spectralRow spec3 10 = true := by decide +kernel
theorem spec3Row11 : spectralRow spec3 11 = true := by decide +kernel

end Frankl.Clock0905.Data
