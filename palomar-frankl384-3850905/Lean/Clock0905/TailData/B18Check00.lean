module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage0 : batchTest batch18 0 batch18Tabs[0] = true := by decide +kernel
theorem batch18Stage1 : batchTest batch18 1 batch18Tabs[1] = true := by decide +kernel
theorem batch18Stage2 : batchTest batch18 2 batch18Tabs[2] = true := by decide +kernel
theorem batch18Stage3 : batchTest batch18 3 batch18Tabs[3] = true := by decide +kernel
theorem batch18Stage4 : batchTest batch18 4 batch18Tabs[4] = true := by decide +kernel
theorem batch18Stage5 : batchTest batch18 5 batch18Tabs[5] = true := by decide +kernel
theorem batch18Stage6 : batchTest batch18 6 batch18Tabs[6] = true := by decide +kernel
theorem batch18Stage7 : batchTest batch18 7 batch18Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
