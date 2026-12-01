module

public import Clock0905.TailData.B22Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch22Stage0 : batchTest batch22 0 batch22Tabs[0] = true := by decide +kernel
theorem batch22Stage1 : batchTest batch22 1 batch22Tabs[1] = true := by decide +kernel
theorem batch22Stage2 : batchTest batch22 2 batch22Tabs[2] = true := by decide +kernel
theorem batch22Stage3 : batchTest batch22 3 batch22Tabs[3] = true := by decide +kernel
theorem batch22Stage4 : batchTest batch22 4 batch22Tabs[4] = true := by decide +kernel
theorem batch22Stage5 : batchTest batch22 5 batch22Tabs[5] = true := by decide +kernel
theorem batch22Stage6 : batchTest batch22 6 batch22Tabs[6] = true := by decide +kernel
theorem batch22Stage7 : batchTest batch22 7 batch22Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
