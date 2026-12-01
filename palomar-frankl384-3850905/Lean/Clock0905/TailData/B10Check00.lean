module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage0 : batchTest batch10 0 batch10Tabs[0] = true := by decide +kernel
theorem batch10Stage1 : batchTest batch10 1 batch10Tabs[1] = true := by decide +kernel
theorem batch10Stage2 : batchTest batch10 2 batch10Tabs[2] = true := by decide +kernel
theorem batch10Stage3 : batchTest batch10 3 batch10Tabs[3] = true := by decide +kernel
theorem batch10Stage4 : batchTest batch10 4 batch10Tabs[4] = true := by decide +kernel
theorem batch10Stage5 : batchTest batch10 5 batch10Tabs[5] = true := by decide +kernel
theorem batch10Stage6 : batchTest batch10 6 batch10Tabs[6] = true := by decide +kernel
theorem batch10Stage7 : batchTest batch10 7 batch10Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
