module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage0 : batchTest batch1 0 batch1Tabs[0] = true := by decide +kernel
theorem batch1Stage1 : batchTest batch1 1 batch1Tabs[1] = true := by decide +kernel
theorem batch1Stage2 : batchTest batch1 2 batch1Tabs[2] = true := by decide +kernel
theorem batch1Stage3 : batchTest batch1 3 batch1Tabs[3] = true := by decide +kernel
theorem batch1Stage4 : batchTest batch1 4 batch1Tabs[4] = true := by decide +kernel
theorem batch1Stage5 : batchTest batch1 5 batch1Tabs[5] = true := by decide +kernel
theorem batch1Stage6 : batchTest batch1 6 batch1Tabs[6] = true := by decide +kernel
theorem batch1Stage7 : batchTest batch1 7 batch1Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
