module

public import Clock0905.TailData.Spec2Data

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem spec2Row228 : spectralRow spec2 228 = true := by decide +kernel
theorem spec2Row229 : spectralRow spec2 229 = true := by decide +kernel
theorem spec2Row230 : spectralRow spec2 230 = true := by decide +kernel
theorem spec2Row231 : spectralRow spec2 231 = true := by decide +kernel
theorem spec2Row232 : spectralRow spec2 232 = true := by decide +kernel

end Frankl.Clock0905.Data
