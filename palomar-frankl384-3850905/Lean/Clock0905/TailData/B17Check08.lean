module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage64 : batchTest batch17 64 batch17Tabs[64] = true := by decide +kernel
theorem batch17Stage65 : batchTest batch17 65 batch17Tabs[65] = true := by decide +kernel
theorem batch17Stage66 : batchTest batch17 66 batch17Tabs[66] = true := by decide +kernel
theorem batch17Stage67 : batchTest batch17 67 batch17Tabs[67] = true := by decide +kernel
theorem batch17Stage68 : batchTest batch17 68 batch17Tabs[68] = true := by decide +kernel
theorem batch17Stage69 : batchTest batch17 69 batch17Tabs[69] = true := by decide +kernel
theorem batch17Stage70 : batchTest batch17 70 batch17Tabs[70] = true := by decide +kernel
theorem batch17Stage71 : batchTest batch17 71 batch17Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
