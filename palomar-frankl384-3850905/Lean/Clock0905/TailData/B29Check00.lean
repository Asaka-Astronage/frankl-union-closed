module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage0 : batchTest batch29 0 batch29Tabs[0] = true := by decide +kernel
theorem batch29Stage1 : batchTest batch29 1 batch29Tabs[1] = true := by decide +kernel
theorem batch29Stage2 : batchTest batch29 2 batch29Tabs[2] = true := by decide +kernel
theorem batch29Stage3 : batchTest batch29 3 batch29Tabs[3] = true := by decide +kernel
theorem batch29Stage4 : batchTest batch29 4 batch29Tabs[4] = true := by decide +kernel
theorem batch29Stage5 : batchTest batch29 5 batch29Tabs[5] = true := by decide +kernel
theorem batch29Stage6 : batchTest batch29 6 batch29Tabs[6] = true := by decide +kernel
theorem batch29Stage7 : batchTest batch29 7 batch29Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
