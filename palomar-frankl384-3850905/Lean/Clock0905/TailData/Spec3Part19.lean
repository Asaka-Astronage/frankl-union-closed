module

public import Clock0905.TailData.Spec3Data

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem spec3Row228 : spectralRow spec3 228 = true := by decide +kernel
theorem spec3Row229 : spectralRow spec3 229 = true := by decide +kernel
theorem spec3Row230 : spectralRow spec3 230 = true := by decide +kernel
theorem spec3Row231 : spectralRow spec3 231 = true := by decide +kernel
theorem spec3Row232 : spectralRow spec3 232 = true := by decide +kernel

end Frankl.Clock0905.Data
