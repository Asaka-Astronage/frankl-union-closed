module

public import Clock0905.TailData.B06Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch6Stage0 : batchTest batch6 0 batch6Tabs[0] = true := by decide +kernel
theorem batch6Stage1 : batchTest batch6 1 batch6Tabs[1] = true := by decide +kernel
theorem batch6Stage2 : batchTest batch6 2 batch6Tabs[2] = true := by decide +kernel
theorem batch6Stage3 : batchTest batch6 3 batch6Tabs[3] = true := by decide +kernel
theorem batch6Stage4 : batchTest batch6 4 batch6Tabs[4] = true := by decide +kernel
theorem batch6Stage5 : batchTest batch6 5 batch6Tabs[5] = true := by decide +kernel
theorem batch6Stage6 : batchTest batch6 6 batch6Tabs[6] = true := by decide +kernel
theorem batch6Stage7 : batchTest batch6 7 batch6Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
