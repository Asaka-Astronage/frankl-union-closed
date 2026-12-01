module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage0 : batchTest batch30 0 batch30Tabs[0] = true := by decide +kernel
theorem batch30Stage1 : batchTest batch30 1 batch30Tabs[1] = true := by decide +kernel
theorem batch30Stage2 : batchTest batch30 2 batch30Tabs[2] = true := by decide +kernel
theorem batch30Stage3 : batchTest batch30 3 batch30Tabs[3] = true := by decide +kernel
theorem batch30Stage4 : batchTest batch30 4 batch30Tabs[4] = true := by decide +kernel
theorem batch30Stage5 : batchTest batch30 5 batch30Tabs[5] = true := by decide +kernel
theorem batch30Stage6 : batchTest batch30 6 batch30Tabs[6] = true := by decide +kernel
theorem batch30Stage7 : batchTest batch30 7 batch30Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
