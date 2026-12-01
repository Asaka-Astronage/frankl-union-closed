module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage0 : batchTest batch15 0 batch15Tabs[0] = true := by decide +kernel
theorem batch15Stage1 : batchTest batch15 1 batch15Tabs[1] = true := by decide +kernel
theorem batch15Stage2 : batchTest batch15 2 batch15Tabs[2] = true := by decide +kernel
theorem batch15Stage3 : batchTest batch15 3 batch15Tabs[3] = true := by decide +kernel
theorem batch15Stage4 : batchTest batch15 4 batch15Tabs[4] = true := by decide +kernel
theorem batch15Stage5 : batchTest batch15 5 batch15Tabs[5] = true := by decide +kernel
theorem batch15Stage6 : batchTest batch15 6 batch15Tabs[6] = true := by decide +kernel
theorem batch15Stage7 : batchTest batch15 7 batch15Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
