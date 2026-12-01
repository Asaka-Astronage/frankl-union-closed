module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage0 : batchTest batch16 0 batch16Tabs[0] = true := by decide +kernel
theorem batch16Stage1 : batchTest batch16 1 batch16Tabs[1] = true := by decide +kernel
theorem batch16Stage2 : batchTest batch16 2 batch16Tabs[2] = true := by decide +kernel
theorem batch16Stage3 : batchTest batch16 3 batch16Tabs[3] = true := by decide +kernel
theorem batch16Stage4 : batchTest batch16 4 batch16Tabs[4] = true := by decide +kernel
theorem batch16Stage5 : batchTest batch16 5 batch16Tabs[5] = true := by decide +kernel
theorem batch16Stage6 : batchTest batch16 6 batch16Tabs[6] = true := by decide +kernel
theorem batch16Stage7 : batchTest batch16 7 batch16Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
