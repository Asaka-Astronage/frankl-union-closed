module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage0 : batchTest batch28 0 batch28Tabs[0] = true := by decide +kernel
theorem batch28Stage1 : batchTest batch28 1 batch28Tabs[1] = true := by decide +kernel
theorem batch28Stage2 : batchTest batch28 2 batch28Tabs[2] = true := by decide +kernel
theorem batch28Stage3 : batchTest batch28 3 batch28Tabs[3] = true := by decide +kernel
theorem batch28Stage4 : batchTest batch28 4 batch28Tabs[4] = true := by decide +kernel
theorem batch28Stage5 : batchTest batch28 5 batch28Tabs[5] = true := by decide +kernel
theorem batch28Stage6 : batchTest batch28 6 batch28Tabs[6] = true := by decide +kernel
theorem batch28Stage7 : batchTest batch28 7 batch28Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
