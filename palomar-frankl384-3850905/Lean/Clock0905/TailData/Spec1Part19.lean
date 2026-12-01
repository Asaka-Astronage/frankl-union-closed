module

public import Clock0905.TailData.Spec1Data

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem spec1Row228 : spectralRow spec1 228 = true := by decide +kernel
theorem spec1Row229 : spectralRow spec1 229 = true := by decide +kernel
theorem spec1Row230 : spectralRow spec1 230 = true := by decide +kernel
theorem spec1Row231 : spectralRow spec1 231 = true := by decide +kernel
theorem spec1Row232 : spectralRow spec1 232 = true := by decide +kernel

end Frankl.Clock0905.Data
