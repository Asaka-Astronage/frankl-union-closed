module

public import Clock0905.TailData.Spec2Data

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem spec2Row0 : spectralRow spec2 0 = true := by decide +kernel
theorem spec2Row1 : spectralRow spec2 1 = true := by decide +kernel
theorem spec2Row2 : spectralRow spec2 2 = true := by decide +kernel
theorem spec2Row3 : spectralRow spec2 3 = true := by decide +kernel
theorem spec2Row4 : spectralRow spec2 4 = true := by decide +kernel
theorem spec2Row5 : spectralRow spec2 5 = true := by decide +kernel
theorem spec2Row6 : spectralRow spec2 6 = true := by decide +kernel
theorem spec2Row7 : spectralRow spec2 7 = true := by decide +kernel
theorem spec2Row8 : spectralRow spec2 8 = true := by decide +kernel
theorem spec2Row9 : spectralRow spec2 9 = true := by decide +kernel
theorem spec2Row10 : spectralRow spec2 10 = true := by decide +kernel
theorem spec2Row11 : spectralRow spec2 11 = true := by decide +kernel

end Frankl.Clock0905.Data
