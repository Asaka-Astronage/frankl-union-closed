module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage0 : batchTest batch4 0 batch4Tabs[0] = true := by decide +kernel
theorem batch4Stage1 : batchTest batch4 1 batch4Tabs[1] = true := by decide +kernel
theorem batch4Stage2 : batchTest batch4 2 batch4Tabs[2] = true := by decide +kernel
theorem batch4Stage3 : batchTest batch4 3 batch4Tabs[3] = true := by decide +kernel
theorem batch4Stage4 : batchTest batch4 4 batch4Tabs[4] = true := by decide +kernel
theorem batch4Stage5 : batchTest batch4 5 batch4Tabs[5] = true := by decide +kernel
theorem batch4Stage6 : batchTest batch4 6 batch4Tabs[6] = true := by decide +kernel
theorem batch4Stage7 : batchTest batch4 7 batch4Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
