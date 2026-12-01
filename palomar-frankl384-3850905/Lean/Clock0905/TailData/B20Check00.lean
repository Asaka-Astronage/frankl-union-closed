module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage0 : batchTest batch20 0 batch20Tabs[0] = true := by decide +kernel
theorem batch20Stage1 : batchTest batch20 1 batch20Tabs[1] = true := by decide +kernel
theorem batch20Stage2 : batchTest batch20 2 batch20Tabs[2] = true := by decide +kernel
theorem batch20Stage3 : batchTest batch20 3 batch20Tabs[3] = true := by decide +kernel
theorem batch20Stage4 : batchTest batch20 4 batch20Tabs[4] = true := by decide +kernel
theorem batch20Stage5 : batchTest batch20 5 batch20Tabs[5] = true := by decide +kernel
theorem batch20Stage6 : batchTest batch20 6 batch20Tabs[6] = true := by decide +kernel
theorem batch20Stage7 : batchTest batch20 7 batch20Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
