module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage0 : batchTest batch27 0 batch27Tabs[0] = true := by decide +kernel
theorem batch27Stage1 : batchTest batch27 1 batch27Tabs[1] = true := by decide +kernel
theorem batch27Stage2 : batchTest batch27 2 batch27Tabs[2] = true := by decide +kernel
theorem batch27Stage3 : batchTest batch27 3 batch27Tabs[3] = true := by decide +kernel
theorem batch27Stage4 : batchTest batch27 4 batch27Tabs[4] = true := by decide +kernel
theorem batch27Stage5 : batchTest batch27 5 batch27Tabs[5] = true := by decide +kernel
theorem batch27Stage6 : batchTest batch27 6 batch27Tabs[6] = true := by decide +kernel
theorem batch27Stage7 : batchTest batch27 7 batch27Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
