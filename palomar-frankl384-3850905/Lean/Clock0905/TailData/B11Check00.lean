module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage0 : batchTest batch11 0 batch11Tabs[0] = true := by decide +kernel
theorem batch11Stage1 : batchTest batch11 1 batch11Tabs[1] = true := by decide +kernel
theorem batch11Stage2 : batchTest batch11 2 batch11Tabs[2] = true := by decide +kernel
theorem batch11Stage3 : batchTest batch11 3 batch11Tabs[3] = true := by decide +kernel
theorem batch11Stage4 : batchTest batch11 4 batch11Tabs[4] = true := by decide +kernel
theorem batch11Stage5 : batchTest batch11 5 batch11Tabs[5] = true := by decide +kernel
theorem batch11Stage6 : batchTest batch11 6 batch11Tabs[6] = true := by decide +kernel
theorem batch11Stage7 : batchTest batch11 7 batch11Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
