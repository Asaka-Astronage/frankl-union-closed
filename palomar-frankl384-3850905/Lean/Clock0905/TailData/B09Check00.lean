module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage0 : batchTest batch9 0 batch9Tabs[0] = true := by decide +kernel
theorem batch9Stage1 : batchTest batch9 1 batch9Tabs[1] = true := by decide +kernel
theorem batch9Stage2 : batchTest batch9 2 batch9Tabs[2] = true := by decide +kernel
theorem batch9Stage3 : batchTest batch9 3 batch9Tabs[3] = true := by decide +kernel
theorem batch9Stage4 : batchTest batch9 4 batch9Tabs[4] = true := by decide +kernel
theorem batch9Stage5 : batchTest batch9 5 batch9Tabs[5] = true := by decide +kernel
theorem batch9Stage6 : batchTest batch9 6 batch9Tabs[6] = true := by decide +kernel
theorem batch9Stage7 : batchTest batch9 7 batch9Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
