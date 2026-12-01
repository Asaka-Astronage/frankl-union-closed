module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage0 : batchTest batch17 0 batch17Tabs[0] = true := by decide +kernel
theorem batch17Stage1 : batchTest batch17 1 batch17Tabs[1] = true := by decide +kernel
theorem batch17Stage2 : batchTest batch17 2 batch17Tabs[2] = true := by decide +kernel
theorem batch17Stage3 : batchTest batch17 3 batch17Tabs[3] = true := by decide +kernel
theorem batch17Stage4 : batchTest batch17 4 batch17Tabs[4] = true := by decide +kernel
theorem batch17Stage5 : batchTest batch17 5 batch17Tabs[5] = true := by decide +kernel
theorem batch17Stage6 : batchTest batch17 6 batch17Tabs[6] = true := by decide +kernel
theorem batch17Stage7 : batchTest batch17 7 batch17Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
