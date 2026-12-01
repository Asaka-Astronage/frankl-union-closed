module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage64 : batchTest batch7 64 batch7Tabs[64] = true := by decide +kernel
theorem batch7Stage65 : batchTest batch7 65 batch7Tabs[65] = true := by decide +kernel
theorem batch7Stage66 : batchTest batch7 66 batch7Tabs[66] = true := by decide +kernel
theorem batch7Stage67 : batchTest batch7 67 batch7Tabs[67] = true := by decide +kernel
theorem batch7Stage68 : batchTest batch7 68 batch7Tabs[68] = true := by decide +kernel
theorem batch7Stage69 : batchTest batch7 69 batch7Tabs[69] = true := by decide +kernel
theorem batch7Stage70 : batchTest batch7 70 batch7Tabs[70] = true := by decide +kernel
theorem batch7Stage71 : batchTest batch7 71 batch7Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
