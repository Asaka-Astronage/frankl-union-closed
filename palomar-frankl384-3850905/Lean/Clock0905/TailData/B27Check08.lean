module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage64 : batchTest batch27 64 batch27Tabs[64] = true := by decide +kernel
theorem batch27Stage65 : batchTest batch27 65 batch27Tabs[65] = true := by decide +kernel
theorem batch27Stage66 : batchTest batch27 66 batch27Tabs[66] = true := by decide +kernel
theorem batch27Stage67 : batchTest batch27 67 batch27Tabs[67] = true := by decide +kernel
theorem batch27Stage68 : batchTest batch27 68 batch27Tabs[68] = true := by decide +kernel
theorem batch27Stage69 : batchTest batch27 69 batch27Tabs[69] = true := by decide +kernel
theorem batch27Stage70 : batchTest batch27 70 batch27Tabs[70] = true := by decide +kernel
theorem batch27Stage71 : batchTest batch27 71 batch27Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
