module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage0 : batchTest batch21 0 batch21Tabs[0] = true := by decide +kernel
theorem batch21Stage1 : batchTest batch21 1 batch21Tabs[1] = true := by decide +kernel
theorem batch21Stage2 : batchTest batch21 2 batch21Tabs[2] = true := by decide +kernel
theorem batch21Stage3 : batchTest batch21 3 batch21Tabs[3] = true := by decide +kernel
theorem batch21Stage4 : batchTest batch21 4 batch21Tabs[4] = true := by decide +kernel
theorem batch21Stage5 : batchTest batch21 5 batch21Tabs[5] = true := by decide +kernel
theorem batch21Stage6 : batchTest batch21 6 batch21Tabs[6] = true := by decide +kernel
theorem batch21Stage7 : batchTest batch21 7 batch21Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
