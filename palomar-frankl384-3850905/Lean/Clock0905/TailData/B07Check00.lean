module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage0 : batchTest batch7 0 batch7Tabs[0] = true := by decide +kernel
theorem batch7Stage1 : batchTest batch7 1 batch7Tabs[1] = true := by decide +kernel
theorem batch7Stage2 : batchTest batch7 2 batch7Tabs[2] = true := by decide +kernel
theorem batch7Stage3 : batchTest batch7 3 batch7Tabs[3] = true := by decide +kernel
theorem batch7Stage4 : batchTest batch7 4 batch7Tabs[4] = true := by decide +kernel
theorem batch7Stage5 : batchTest batch7 5 batch7Tabs[5] = true := by decide +kernel
theorem batch7Stage6 : batchTest batch7 6 batch7Tabs[6] = true := by decide +kernel
theorem batch7Stage7 : batchTest batch7 7 batch7Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
