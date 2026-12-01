module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage0 : batchTest batch5 0 batch5Tabs[0] = true := by decide +kernel
theorem batch5Stage1 : batchTest batch5 1 batch5Tabs[1] = true := by decide +kernel
theorem batch5Stage2 : batchTest batch5 2 batch5Tabs[2] = true := by decide +kernel
theorem batch5Stage3 : batchTest batch5 3 batch5Tabs[3] = true := by decide +kernel
theorem batch5Stage4 : batchTest batch5 4 batch5Tabs[4] = true := by decide +kernel
theorem batch5Stage5 : batchTest batch5 5 batch5Tabs[5] = true := by decide +kernel
theorem batch5Stage6 : batchTest batch5 6 batch5Tabs[6] = true := by decide +kernel
theorem batch5Stage7 : batchTest batch5 7 batch5Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
