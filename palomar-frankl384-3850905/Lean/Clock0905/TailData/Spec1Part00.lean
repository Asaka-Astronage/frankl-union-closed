module

public import Clock0905.TailData.Spec1Data

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem spec1Row0 : spectralRow spec1 0 = true := by decide +kernel
theorem spec1Row1 : spectralRow spec1 1 = true := by decide +kernel
theorem spec1Row2 : spectralRow spec1 2 = true := by decide +kernel
theorem spec1Row3 : spectralRow spec1 3 = true := by decide +kernel
theorem spec1Row4 : spectralRow spec1 4 = true := by decide +kernel
theorem spec1Row5 : spectralRow spec1 5 = true := by decide +kernel
theorem spec1Row6 : spectralRow spec1 6 = true := by decide +kernel
theorem spec1Row7 : spectralRow spec1 7 = true := by decide +kernel
theorem spec1Row8 : spectralRow spec1 8 = true := by decide +kernel
theorem spec1Row9 : spectralRow spec1 9 = true := by decide +kernel
theorem spec1Row10 : spectralRow spec1 10 = true := by decide +kernel
theorem spec1Row11 : spectralRow spec1 11 = true := by decide +kernel

end Frankl.Clock0905.Data
