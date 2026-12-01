module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage0 : batchTest batch24 0 batch24Tabs[0] = true := by decide +kernel
theorem batch24Stage1 : batchTest batch24 1 batch24Tabs[1] = true := by decide +kernel
theorem batch24Stage2 : batchTest batch24 2 batch24Tabs[2] = true := by decide +kernel
theorem batch24Stage3 : batchTest batch24 3 batch24Tabs[3] = true := by decide +kernel
theorem batch24Stage4 : batchTest batch24 4 batch24Tabs[4] = true := by decide +kernel
theorem batch24Stage5 : batchTest batch24 5 batch24Tabs[5] = true := by decide +kernel
theorem batch24Stage6 : batchTest batch24 6 batch24Tabs[6] = true := by decide +kernel
theorem batch24Stage7 : batchTest batch24 7 batch24Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
