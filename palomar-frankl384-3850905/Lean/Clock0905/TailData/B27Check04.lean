module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage32 : batchTest batch27 32 batch27Tabs[32] = true := by decide +kernel
theorem batch27Stage33 : batchTest batch27 33 batch27Tabs[33] = true := by decide +kernel
theorem batch27Stage34 : batchTest batch27 34 batch27Tabs[34] = true := by decide +kernel
theorem batch27Stage35 : batchTest batch27 35 batch27Tabs[35] = true := by decide +kernel
theorem batch27Stage36 : batchTest batch27 36 batch27Tabs[36] = true := by decide +kernel
theorem batch27Stage37 : batchTest batch27 37 batch27Tabs[37] = true := by decide +kernel
theorem batch27Stage38 : batchTest batch27 38 batch27Tabs[38] = true := by decide +kernel
theorem batch27Stage39 : batchTest batch27 39 batch27Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
