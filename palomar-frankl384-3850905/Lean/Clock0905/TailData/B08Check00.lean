module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage0 : batchTest batch8 0 batch8Tabs[0] = true := by decide +kernel
theorem batch8Stage1 : batchTest batch8 1 batch8Tabs[1] = true := by decide +kernel
theorem batch8Stage2 : batchTest batch8 2 batch8Tabs[2] = true := by decide +kernel
theorem batch8Stage3 : batchTest batch8 3 batch8Tabs[3] = true := by decide +kernel
theorem batch8Stage4 : batchTest batch8 4 batch8Tabs[4] = true := by decide +kernel
theorem batch8Stage5 : batchTest batch8 5 batch8Tabs[5] = true := by decide +kernel
theorem batch8Stage6 : batchTest batch8 6 batch8Tabs[6] = true := by decide +kernel
theorem batch8Stage7 : batchTest batch8 7 batch8Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
