module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage0 : batchTest batch19 0 batch19Tabs[0] = true := by decide +kernel
theorem batch19Stage1 : batchTest batch19 1 batch19Tabs[1] = true := by decide +kernel
theorem batch19Stage2 : batchTest batch19 2 batch19Tabs[2] = true := by decide +kernel
theorem batch19Stage3 : batchTest batch19 3 batch19Tabs[3] = true := by decide +kernel
theorem batch19Stage4 : batchTest batch19 4 batch19Tabs[4] = true := by decide +kernel
theorem batch19Stage5 : batchTest batch19 5 batch19Tabs[5] = true := by decide +kernel
theorem batch19Stage6 : batchTest batch19 6 batch19Tabs[6] = true := by decide +kernel
theorem batch19Stage7 : batchTest batch19 7 batch19Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
